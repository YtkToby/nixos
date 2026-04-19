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
    yazi
    htop
    btop
    cava
    cbonsai
    cmatrix
    fastfetch
    micro
    vim
    nano
    vscode
    alacritty
    firefox
    blender
    obsidian
    steam
    discord
    qbittorrent
    nerd-fonts.hack
  ];
}
