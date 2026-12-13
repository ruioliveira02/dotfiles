{ ... }:

{
  imports = [
    ./common.nix
  ];

  home.stateVersion = "26.05";
  home.username = "gsd";
  home.homeDirectory = "/home/gsd";

  targets.genericLinux.enable = true;
}
