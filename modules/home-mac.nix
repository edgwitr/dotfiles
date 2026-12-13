{ config, lib, ... }:
let
  dotfiles = "${config.home.homeDirectory}/.local/dotfiles";
  reaper = "Library/Application Support/REAPER";
  link = config.lib.file.mkOutOfStoreSymlink;
in {
  home.file = {
    "Library/Application Support/com.mitchellh.ghostty/config".text = ''
      font-family = MonaspiceNe Nerd Font Mono
    '';

    "${reaper}/Scripts/dotfiles".source = link "${dotfiles}/reaper/Scripts";
    "${reaper}/Effects/dotfiles".source = link "${dotfiles}/reaper/petit-fours/Effects";
    "${reaper}/reaper-kb.ini".source = link "${dotfiles}/reaper/reaper-kb.ini";
    "${reaper}/reaper-mouse.ini".source = link "${dotfiles}/reaper/reaper-mouse.ini";
    "${reaper}/reaper.ini".source = link "${dotfiles}/reaper/reaper.ini";
  };

  # Seed the ignored, machine-specific file once, before replacing the original.
  home.activation.initReaperIni = lib.hm.dag.entryBetween [ "linkGeneration" ] [ "writeBoundary" ] ''
    (
      dest="${dotfiles}/reaper/reaper.ini"
      if [[ ! -e "$dest" && ! -L "$dest" ]]; then
        src="$HOME/${reaper}/reaper.ini"
        if [[ ! -f "$src" ]]; then src="${dotfiles}/reaper/reaper.ini.example"; fi
        umask 077
        run cp -n "$src" "$dest"
      fi
    )
  '';

  xdg.configFile."karabiner".source = link "${dotfiles}/karabiner";
}
