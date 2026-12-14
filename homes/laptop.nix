{ nixgl, ... }:

{
  imports = [
    ./common.nix
    ./common-graphical.nix
    ../packages/kde
  ];

  home.stateVersion = "26.11";
  home.username = "ruioliveira";
  home.homeDirectory = "/home/ruioliveira";
}

