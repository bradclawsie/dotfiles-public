#!/usr/bin/env fish
# Run as the normal libvirtd-group user, not root.
function main
    set -l iso /var/lib/libvirt/boot/nixos-minimal.iso
    set -l name dev
    set -l ram 8192
    if test (count $argv) -ge 1
        set iso $argv[1]
    end
    if test (count $argv) -ge 2
        set name $argv[2]
    end
    if test (count $argv) -ge 3
        set ram $argv[3]
    end
    set -l uri qemu:///system
    test -r "$iso"; or return 1
    virsh -c $uri net-info default; or return 1
    if virsh -c $uri dominfo "$name" >/dev/null 2>&1
        echo "Domain already exists: $name" >&2
        return 1
    end
    set -l mnt (mktemp -d); or return 1
    sudo mount -o loop,ro "$iso" "$mnt"; or begin
        rmdir "$mnt"
        return 1
    end
    set -l cfg "$mnt/isolinux/isolinux.cfg"
    set -l kernel (awk '$1=="LABEL" {active=($2=="boot-serial")} active && $1=="LINUX" {print $2; exit}' "$cfg" | sed -E 's@/+@/@g; s@^/@@')
    set -l initrd (awk '$1=="LABEL" {active=($2=="boot-serial")} active && $1=="INITRD" {print $2; exit}' "$cfg" | sed -E 's@/+@/@g; s@^/@@')
    set -l args (awk '$1=="LABEL" {active=($2=="boot-serial")} active && $1=="APPEND" {sub(/^[[:space:]]*APPEND[[:space:]]+/, ""); print; exit}' "$cfg")
    set -l valid 0
    if test (count $kernel) -eq 1; and test (count $initrd) -eq 1; and test (count $args) -eq 1
        if test -f "$mnt/$kernel"; and test -f "$mnt/$initrd"; and string match -q '*console=ttyS0*' "$args"; and string match -q '*init=/nix/store/*' "$args"
            set valid 1
        end
    end
    sudo umount "$mnt"; or return 1
    rmdir "$mnt"
    if test $valid -ne 1
        echo 'No usable boot-serial entry found; inspect the ISO manually.' >&2
        return 1
    end
    virt-install --connect $uri \
        --name "$name" --memory "$ram" --vcpus 4 \
        --cpu host-passthrough \
        --disk size=150,format=qcow2,bus=virtio \
        --os-variant generic --network network=default,model=virtio \
        --graphics none --console pty,target_type=serial \
        --location "$iso,kernel=$kernel,initrd=$initrd" \
        --extra-args "$args"
end
main $argv
