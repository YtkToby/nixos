let
  globals = import ./globals.nix;
in
{ config, pkgs, ... }:
let
  globals = import ./globals.nix;
in
{
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = globals.hostName;
  networking.networkmanager.enable = true;

  time.timeZone = "Europe/Samara";

  users.users.${globals.userName} = {
    isNormalUser = true;
    description = globals.userName;
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [];
  };

  system.stateVersion = "25.11";
}
