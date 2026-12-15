{
  pkgs ? import <nixpkgs> {
    config.allowUnfree = true;
  },
}:

let
  nono-init = pkgs.writeShellScriptBin "nono-init" ''
    set -e
    nono pull nolabs-ai/antigravity
    nono pull nolabs-ai/codex
  '';

  nagy = pkgs.writeShellScriptBin "nagy" ''
    exec nono run \
      --profile nolabs-ai/antigravity \
      --allow-cwd \
      --read /nix/store \
      -- agy "$@"
  '';

  ncodex = pkgs.writeShellScriptBin "ncodex" ''
    exec nono run \
      --profile nolabs-ai/codex \
      --allow-cwd \
      --read /nix/store \
      -- codex \
      --no-daemon \
      --sandbox danger-full-access \
      --ask-for-approval on-request \
      "$@"
  '';

in
pkgs.mkShell {
  packages = with pkgs; [
    antigravity-cli
    bubblewrap
    cargo
    codex
    clippy
    curl
    deadnix
    delta
    gcc
    gnumake
    fish
    git
    keychain
    nixfmt
    nono
    openspec
    pass
    perl
    pkg-config
    ripgrep
    rustc
    rust-analyzer
    rustfmt
    sqlite
    statix
    topcoat-cli
    tmux
    wget

    # Sandboxed agent commands
    nagy
    ncodex
    nono-init

    # Emacs and its extensions
    ((emacsPackagesFor emacs-nox).emacsWithPackages (epkgs: [
      epkgs.magit
      epkgs.eat
      epkgs.markdown-mode
      epkgs.nix-mode
      (epkgs.treesit-grammars.with-grammars (grammars: [
        grammars.tree-sitter-rust
      ]))
    ]))
  ];
}
