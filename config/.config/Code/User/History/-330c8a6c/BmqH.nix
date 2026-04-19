{ config, pkgs, ... }:

{
  imports = [
    /etc/nixos/hardware-configuration.nix
    ./modules/boot.nix
    ./modules/networking.nix
    ./modules/locale.nix
    ./modules/nix.nix
    ./modules/users.nix
    ./modules/packages.nix
    ./modules/desktop.nix
    ./modules/services.nix
  ];

  system.stateVersion = "25.11";
}
}