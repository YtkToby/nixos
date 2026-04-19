{ config, pkgs, ... }:
let
  hostname = "nixos";
  userName = "timo";
in
{
  imports = [ /etc/nixos/hardware-configuration.nix ];

  networking.hostName = hostname;
  time.timeZone = "UTC";
  i18n.defaultLocale = "en_US.UTF-8";

  users.users = {
    "${userName}" = {
      isNormalUser = true;
      extraGroups = [ "wheel" "networkmanager" ];
      shell = pkgs.zsh;
    };
  };

  environment.systemPackages = with pkgs; [ vim git ];
  services.openssh.enable = true;

  boot.loader.grub.enable = true;
  boot.loader.grub.version = 2;
  boot.loader.grub.device = "/dev/sda";
}
