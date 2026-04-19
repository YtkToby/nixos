{
  description = "Default NixOS flake using nixos-unstable";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils, ... }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs {
          inherit system;
          config = { allowUnfree = true; };
        };
      in {
        nixosConfigurations = {
          nixos = nixpkgs.lib.nixosSystem {
            inherit system;
            modules = [
              {
                imports = [ /etc/nixos/hardware-configuration.nix ];

                boot.loader.grub.enable = true;
                boot.loader.grub.version = 2;
                boot.loader.grub.device = "/dev/sda";

                networking.hostName = "nixos";
                time.timeZone = "UTC";
                i18n.defaultLocale = "en_US.UTF-8";

                environment.systemPackages = with pkgs; [ vim git ];
                services.openssh.enable = true;
              }
            ];
          };
        };
      }
    );
}
