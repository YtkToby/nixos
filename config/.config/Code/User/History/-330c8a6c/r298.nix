
{ config, pkgs, ... }:
{
  imports = [
    ./nixos/hardware.nix
    ./nixos/system.nix
    ./nixos/locales.nix
    ./nixos/packages.nix
    ./nixos/services.nix
  ];
}
