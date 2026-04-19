{ config, pkgs, ... }:

{
  imports =
    [ 
      /etc/nixos/hardware-configuration.nix
      ./nix/system.nix
    ];

  system.stateVersion = "26.05";
  services.flatpak.enable = true;
  services.xdg.portal.enable = true;
}
