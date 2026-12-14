{ ... }:

{
  imports = [
    ./common.nix
  ];

  home.stateVersion = "26.11";
  home.username = "gsd";
  home.homeDirectory = "/home/gsd";

  targets.genericLinux.enable = true;
}
