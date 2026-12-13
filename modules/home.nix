{ config, lib, pkgs, myname, stateVersion, ... }:
let
  darwin = pkgs.stdenv.hostPlatform.isDarwin;
in {
  home = {
    inherit stateVersion;
    username = myname;
    homeDirectory = (if darwin then "/Users/" else "/home/") + myname;
    packages = with pkgs; [ ghq fzf ];
    # Prefer managed commands over standalone installers and Homebrew.
    sessionPath = [
      "${config.home.profileDirectory}/bin"
      "$HOME/.local/bin"
    ] ++ lib.optional darwin "/opt/homebrew/bin";
    sessionVariables.NININI = "tera";
  };

  programs = {
    home-manager.enable = true;
    uv.enable = true;
    git.enable = true;
    gh = {
      enable = true;
      settings = {
        git_protocol = "ssh";
        editor = "nvim";
      };
    };
    zsh = {
      enable = true;
      dotDir = "${config.xdg.configHome}/zsh";
      defaultKeymap = "emacs";
      autosuggestion.enable = true;
      syntaxHighlighting.enable = true;
      initContent = ''
        source ${../zsh/abbr.zsh}
        source ${../zsh/prompt.zsh}
      '';
    };
  };

  xdg.configFile = {
    "git/config".text = lib.mkBefore (builtins.readFile ../git/config);
    "git/ignore".source = ../git/ignore;
  };
}
