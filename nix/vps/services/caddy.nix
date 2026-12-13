{ lib, pkgs, ... }:

{
  services.caddy = {
    enable = true;

    extraConfig = ''
      (security) {
        header {
          Content-Security-Policy "default-src 'none'; style-src 'self'; img-src 'self'; font-src 'self'; base-uri 'none'; frame-ancestors 'none'; form-action 'none'"
          X-Content-Type-Options "nosniff"
          X-Frame-Options "DENY"
          Referrer-Policy "no-referrer"
          Permissions-Policy "camera=(), microphone=(), geolocation=()"
          Strict-Transport-Security "max-age=31536000"
        }
      }

      (access_log) {
        log {
          output stderr
          format json
        }
      }

      b7j0c.org {
        import security
        import access_log

        root * /usr/local/www

        file_server {
          hide .git .env
        }
      }

      grokloc.com {
        import security
        import access_log

        root * /usr/local/www-grokloc

        file_server {
          hide .git .env
        }
      }

      batonpass.systems {
        import security
        import access_log

        root * /usr/local/www-batonpass

        file_server {
          hide .git .env
        }
      }

      git.b7j0c.org {
        import access_log

        encode zstd gzip

        @unsupported not method GET HEAD

        @assets path /cgit.css /cgit.png /cgit.js /favicon.ico

        route {
          respond @unsupported "Method Not Allowed" 405

          handle /robots.txt {
            header Content-Type "text/plain; charset=utf-8"
            respond "User-agent: OAI-SearchBot
      Allow: /

      User-agent: ChatGPT-User
      Allow: /

      User-agent: GPTBot
      Disallow: /

      User-agent: *
      Allow: /" 200
          }

          handle @assets {
            root * ${pkgs.cgit}/cgit
            file_server
          }

          handle {
            reverse_proxy unix//run/fcgiwrap-cgit.sock {
              transport fastcgi {
                env SCRIPT_FILENAME ${pkgs.cgit}/cgit/cgit.cgi
                env SCRIPT_NAME /
                env PATH_INFO {http.request.uri.path}
                env CGIT_CONFIG /etc/cgitrc
              }
            }
          }
        }
      }
    '';
  };

  systemd.services.caddy.serviceConfig = {
    # Logging
    StandardOutput = "journal";
    StandardError = "journal";

    # Privilege restrictions
    NoNewPrivileges = true;

    CapabilityBoundingSet = lib.mkForce [
      "CAP_NET_BIND_SERVICE"
    ];

    AmbientCapabilities = lib.mkForce [
      ""
      "CAP_NET_BIND_SERVICE"
    ];

    # Filesystem protection
    ProtectHome = true;
    ProtectSystem = "full";

    # Kernel protection
    ProtectKernelTunables = true;
    ProtectKernelModules = true;
    ProtectKernelLogs = true;
    ProtectControlGroups = true;

    # Additional isolation
    PrivateTmp = true;
    PrivateDevices = true;
    RestrictSUIDSGID = true;
  };

  systemd.tmpfiles.rules = [
    "d /usr/local/www 0755 root root -"
    "d /usr/local/www-grokloc 0755 root root -"
    "d /usr/local/www-batonpass 0755 root root -"
  ];
}
