{ config, pkgs, ... }:
{
  nixpkgs.config.allowUnfree = true;

  nix.gc = {
    automatic = true;
    dates = "daily";
    options = "--delete-generations 5";
    persistent = true;
  };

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
