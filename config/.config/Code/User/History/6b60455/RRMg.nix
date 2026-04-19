{ config, pkgs, ... }:

{
  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [
    wget
    curl
    git
    micro
    btop
    fastfetch
    kitty
    alacritty
    vscode
    obsidian
    firefox
  ];
}