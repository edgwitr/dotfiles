{ pkgs, myname, ... }:
{
  nixpkgs.config.allowUnfree = true;
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  time.timeZone = "Asia/Tokyo";
  networking.hostName = "Nocturnal";
  fonts.packages = with pkgs; [
    nerd-fonts.monaspace
    nerd-fonts.caskaydia-cove
  ];
  system = {
    primaryUser = myname;
    stateVersion = 6;
    defaults = {
      NSGlobalDomain = {
        AppleInterfaceStyle = "Dark";
        NSAutomaticCapitalizationEnabled = false;
        NSAutomaticPeriodSubstitutionEnabled = false;
        NSAutomaticQuoteSubstitutionEnabled = false;
        NSAutomaticSpellingCorrectionEnabled = false;
        NSTextShowsControlCharacters = true;
      };
      finder = {
        AppleShowAllFiles = true;
        AppleShowAllExtensions = true;
        FXRemoveOldTrashItems = true;
        NewWindowTarget = "Home";
        ShowPathbar = true;
      };
      dock = {
        autohide = true;
        orientation = "bottom";
        mineffect = "scale";
      };
    };
  };
  homebrew = {
    enable = true;
    onActivation = {
      autoUpdate = true;
    };
    casks = [
      "visual-studio-code"
      "elecom-mouse-util"
      "karabiner-elements"
      "discord"
      "firefox"
      "reaper"
      "google-chrome"
      "chatgpt"
      "steam"
      "ghostty"
    ];
  };
}
