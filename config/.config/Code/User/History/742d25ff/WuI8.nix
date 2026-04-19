{ config, pkgs, ... }:

{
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
