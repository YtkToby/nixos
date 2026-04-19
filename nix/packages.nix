{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [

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
    nvtopPackages.nvidia
    cava
    fastfetch
    mc

    # Terminal applications
    yazi
    micro
    vim
    nano

    # System / Nix tools
    nh
    xwayland-satellite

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

  services = {

    ollama = {
      enable = true;
    };

    openssh.enable = true;

    flatpak.enable = true;
  };
}
