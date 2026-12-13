{ pkgs, ... }:
{
  home.packages = [
    pkgs.xclip
    pkgs.thunar
  ];
  programs = {
    wofi.enable = true;
    alacritty.enable = true;
    firefox.enable = true;
    firefox.configPath = ".mozilla/firefox";
    vscode.enable = true;
  };
}
