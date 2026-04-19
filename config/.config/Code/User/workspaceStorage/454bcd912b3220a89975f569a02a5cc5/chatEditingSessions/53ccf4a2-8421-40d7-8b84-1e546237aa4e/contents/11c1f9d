{ config, pkgs, ... }:

{
  imports = [
    /etc/nixos/hardware-configuration.nix
    ./modules/system.nix
    ./modules/packages.nix
    ./modules/desktop.nix
    ./modules/services.nix
  ];

  system.stateVersion = "25.11";
}
}