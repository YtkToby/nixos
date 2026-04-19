{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # core tools
    wget
    curl
    git
    gnupg
    pass

    # shell utilities
    ripgrep
    fd
    bat
    tree
    htop
    neofetch
    p7zip

    # terminal and editors
    kitty
    alacritty
    micro
    neovim
    vscode

    # productivity
    lazygit
    git-delta
    fastfetch

    # desktop applications
    firefox
    obsidian
  ];
}
