{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    wget
    curl
    git
    stow
    lsd
    nh
    ollama

    tree
    htop
    btop
    cava
    cbonsai
    fastfetch

    micro
    vim
    nano
    
    vscode

    # kitty
    alacritty

    firefox
    # chomium

    blender
    
    obsidian

    steam
    discord

    qbittorrent
  ];
}
