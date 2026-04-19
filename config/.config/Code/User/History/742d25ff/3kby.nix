{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # core tools
    wget
    curl
    git

    # shell utilities
    tree
    htop
    btop
    cava
    cbonsai
    neofetch

    # terminal and editors
    kitty
    alacritty
    micro
    vim
    nano
    vscode

    # desktop applications
    firefox
    obsidian
  ];
}
