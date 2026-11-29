{
  description = "My NIX configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixgl = {
      url = "github:nix-community/nixGL";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { nixpkgs, home-manager, nixgl, ... }:
    let
      system = "x86_64-linux";

      mkHost = hostFile: hostColor:
        home-manager.lib.homeManagerConfiguration {
          pkgs = import nixpkgs {
            inherit system;
          };

      extraSpecialArgs = {
        inherit nixgl;
        inherit hostColor;
      };

          modules = [
            hostFile
          ];
        };
    in
    {
      homeConfigurations = {
        laptop = mkHost ./hosts/laptop.nix "#8be9fd";
      };
    };
}
