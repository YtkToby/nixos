{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
{ pkgs, ... }:

    # CLI tools
    wget
    curl
    git
    stow
    tree

    # Enhanced CLI / TUI
    lsd
    htop
    btop
    cava
    fastfetch

    # Terminal applications
    yazi
    micro
    vim
    nano

    # System / Nix tools
    nh

    # AI / local models
    ollama

    # Terminal emulator
    alacritty

    # GUI applications
    vscode
    firefox
    blender
    obsidian
    discord

    # Entertainment / misc
    steam
    qbittorrent
    cbonsai
    cmatrix

    # Fonts
    nerd-fonts.hack
  ];
}
