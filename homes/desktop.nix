
{
  home.username = "ruioliveira";
  home.homeDirectory = "/home/ruioliveira";

  home.stateVersion = "26.11";

  imports = [
    ./common.nix
    ./common-graphical.nix
    ../packages/kde
  ];
}

