{ nixgl, ... }:

{
  imports = [
    ./common.nix
    ./common-graphical.nix
  ];

  home.stateVersion = "26.05";
  home.username = "ruioliveira";
  home.homeDirectory = "/home/ruioliveira";

  targets.genericLinux.enable = true;

  targets.genericLinux.nixGL = {
    packages = nixgl.packages;
    defaultWrapper = "mesa";
  };
}
