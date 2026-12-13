{ myname, stateVersion, ... }:
{
  time.timeZone = "Asia/Tokyo";
  networking.hostName = "Astrolabe";
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  security.sudo = {
    enable = true;
    wheelNeedsPassword = true;
  };
  services.openssh.enable = true;
  system.stateVersion = stateVersion;
  users.users."${myname}" = {
    isNormalUser = true;
    extraGroups = [ "networkmanager" "wheel" ];
  };
  programs.nix-ld.enable = true;
  nixpkgs.config.allowUnfree = true;
}
