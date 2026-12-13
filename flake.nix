{
  description = "total config";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    nixos.url = "github:NixOS/nixpkgs/nixos-unstable";
    nixos-wsl = {
      url = "github:nix-community/NixOS-WSL";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-darwin = {
      url = "github:LnL7/nix-darwin";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    certs = {
      url = "git+ssh://git@github.com/edgwitr/certs";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs:
  let
    myname = "edgwitr";
    stateVersion = "25.11";
    linux = "x86_64-linux";
    mac = "aarch64-darwin";

    mkSystem = modules: inputs.nixos.lib.nixosSystem {
      system = linux;
      specialArgs = { inherit myname stateVersion; };
      modules = [ ./modules/nixos.nix ] ++ modules;
    };
    wslModules = [ inputs.nixos-wsl.nixosModules.wsl ./modules/wsl.nix ];

    mkHome = system: modules: inputs.home-manager.lib.homeManagerConfiguration {
      pkgs = import inputs.nixpkgs {
        inherit system;
        config.allowUnfree = true;
      };
      extraSpecialArgs = { inherit myname stateVersion; };
      modules = [ ./modules/home.nix ./modules/editors.nix ] ++ modules;
    };
  in {
    nixosConfigurations = {
      lenovo = mkSystem [ ./modules/hardware.nix ./modules/desktop.nix ];
      wsl = mkSystem wslModules;
      wsldkr = mkSystem (wslModules ++ [ inputs.certs.nixosModules.dkrc ]);
    };

    darwinConfigurations.mini = inputs.nix-darwin.lib.darwinSystem {
      system = mac;
      specialArgs = { inherit myname; };
      modules = [ ./modules/darwin.nix ];
    };

    homeConfigurations = {
      mac = mkHome mac [ ./modules/home-mac.nix ];
      lnx = mkHome linux [ ./modules/home-linux.nix ];
      wsl = mkHome linux [];
    };
  };
}
