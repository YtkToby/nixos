{ config, pkgs, ... }:

{
  imports =
    [ 
      /etc/nixos/hardware-configuration.nix
      ./nix/system.nix
    ];
	services.flatpak.enable = true;
}
