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
    alacritty
    vscode
    obsidian
    firefox
    cava
    tree
    cbonsai
    steam
  ];
}