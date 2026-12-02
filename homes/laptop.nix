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

  programs.starship.settings = {
    hostname.style = "bold fg:#8be9fd";
    character.success_symbol = "[❯](bold fg:#8be9fd)";
  };

  targets.genericLinux.nixGL = {
    packages = nixgl.packages;
    defaultWrapper = "mesa";
  };
}
