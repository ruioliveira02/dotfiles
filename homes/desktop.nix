
{ pkgs, homeColor, ... }:

{
  home.username = "ruioliveira";
  home.homeDirectory = "/home/ruioliveira";

  home.stateVersion = "26.05";

  imports = [
    ./common.nix
    ./common-graphical.nix
    ../packages/kde
  ];
}

