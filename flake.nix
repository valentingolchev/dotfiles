{
  description = "Dotfiles with home-manager for package management";

  nixConfig = {
    extra-substituters = [
      "https://nix-community.cachix.org"
      "https://cache.nixos.org"
    ];
    extra-trusted-public-keys = [
      "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
      "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
    ];
  };

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    neovim-nightly = {
      url = "github:nix-community/neovim-nightly-overlay";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { nixpkgs, home-manager, neovim-nightly, ... }:
    let
      # Detect current system (requires --impure flag)
      system = builtins.currentSystem;

      # Import nixpkgs with config
      pkgs = import nixpkgs {
        inherit system;
        config = {
          allowUnfree = true;
        };
        overlays = [ neovim-nightly.overlays.default ];
      };

      # Get current username (requires --impure flag)
      username = builtins.getEnv "USER";

      # Profiles — switch with: home-manager switch --impure --flake .#<profile>
      mkHome = profile: home-manager.lib.homeManagerConfiguration {
        inherit pkgs;
        extraSpecialArgs = { inherit username; inherit profile; };
        modules = [ ./home.nix ];
      };
    in
    {
      homeConfigurations = {
        default = mkHome "personal";
        personal = mkHome "personal";
        work = mkHome "work";
      };

      # Packages output for nix build
      packages.${system} = {
        default = pkgs.hello;
        home-manager = home-manager.packages.${system}.default;
      };

      # Dev shells for development
      devShells.${system}.default = pkgs.mkShell {
        name = "dotfiles-dev";
        packages = with pkgs; [
          nixpkgs-fmt
          statix
          deadnix
          shellcheck
        ];
      };
    };
}
