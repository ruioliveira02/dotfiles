{
  description = "My NIX configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    lanzaboote = {
      url = "github:nix-community/lanzaboote/v1.2.0";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    plasma-manager = {
      url = "github:nix-community/plasma-manager";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };

    nur = {
      url = "github:nix-community/NUR";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixgl = {
      url = "github:nix-community/nixGL";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };


  outputs = { nixpkgs, home-manager, plasma-manager, nur, nixgl, lanzaboote, ... }:
    let
      system = "x86_64-linux";

      pkgs = import nixpkgs { inherit system; };

      mkHome = homeFile: homeColor:
        home-manager.lib.homeManagerConfiguration {
          pkgs = import nixpkgs {
            inherit system;
          };

      extraSpecialArgs = {
        inherit nixgl;
        inherit homeColor;
      };

          modules = [
            homeFile
          ];
        };
      
      mkHost = hostFile: homeFile: color: 
       nixpkgs.lib.nixosSystem {
         inherit system;



         modules = [
           lanzaboote.nixosModules.lanzaboote
           home-manager.nixosModules.home-manager
           hostFile

           {
nixpkgs.config.permittedInsecurePackages = [
    "firefox-esr-140-bin-unwrapped-140.17.0esr"
  ];
             nixpkgs.overlays = [
               nur.overlays.default
             ];
             home-manager = {
               useGlobalPkgs = true;
               useUserPackages = true;

               extraSpecialArgs = {
                 homeColor = color;
               };

               users.ruioliveira = {
                  imports = [
                    plasma-manager.homeModules.plasma-manager
                    homeFile
                  ];
               };
             };
           }
         ];
       };
    in
    {
      nixosConfigurations = {
        desktop = mkHost ./hosts/desktop ./homes/desktop.nix "#bd93f9";
        laptop  = mkHost ./hosts/laptop ./homes/laptop.nix "#8be9fd";
      }; 
      homeConfigurations = {
        cloud = mkHome ./homes/cloud.nix "#e38e39";
      };

      devShells.${system} = {
        latex = import ./shells/latex.nix { inherit pkgs; };
        haskell = import ./shells/haskell.nix { inherit pkgs; };
        competitive = import ./shells/competitive.nix { inherit pkgs; };
      };
    };
}
