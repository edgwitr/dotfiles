{ pkgs, ... }:
{
  boot = {
    loader = {
      systemd-boot = {
        enable = true;
      };
      efi = {
        canTouchEfiVariables = true;
      };
    };
  };
  console.useXkbConfig = true;
  networking.networkmanager.enable = true;
  i18n = {
    defaultLocale = "en_US.UTF-8";
    inputMethod = {
      type = "fcitx5";
      fcitx5 = {
        waylandFrontend = true;
        addons = with pkgs; [ fcitx5-mozc ];
      };
    };
  };
  fonts = {
    packages = with pkgs; [
      noto-fonts
      noto-fonts-cjk-sans
      noto-fonts-color-emoji
      nerd-fonts.monaspace
      nerd-fonts.caskaydia-cove
    ];
  };
  # Enable RealTimeKit
  security.rtkit.enable = true;
  # Enable sound with pipewire.
  services.pulseaudio.enable = false;
  hardware.bluetooth.enable = true;
  services = {
    # Configure desktop environment
    displayManager.ly.enable = true;

    xserver = {
      windowManager = {
        xmonad = {
          enable = true;
          enableContribAndExtras = true;
        };
      };
      # Configure keymap in X11
      xkb = {
        layout = "jp";
        variant = "";
        options = "ctrl:swapcaps";
      };
    };
    libinput.enable = true;
    # Enable CUPS to print documents.
    printing.enable = true;
    pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
    };
  };
  programs = {
    hyprland.enable = true;
  };
  virtualisation.docker.enable = true;
}
