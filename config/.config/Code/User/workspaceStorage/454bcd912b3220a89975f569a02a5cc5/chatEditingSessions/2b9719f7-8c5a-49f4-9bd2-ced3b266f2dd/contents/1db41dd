
{ config, pkgs, ... }:
let
  hostName = "nixos";
  userName = "timo";
in
{
  imports = [
    ./nixos/hardware.nix
    ./nixos/system.nix
    ./nixos/locales.nix
    ./nixos/packages.nix
    ./nixos/users.nix
    ./nixos/services.nix
  ];
}
