{ pkgs, ... }:
{
  home.packages = [ pkgs.vim ];
  home.file.".vimrc".source = ../vim/vimrc;

  programs.neovim = {
    enable = true;
    withNodeJs = false;
    withPython3 = false;
    withRuby = false;
    plugins = [ pkgs.vimPlugins.tokyonight-nvim ];
    initLua = builtins.readFile ../nvim/init.lua;
  };
}
