{ pkgs, ... }:

{
  news.display = "silent";

  imports = [ 
    ../software/nvim.nix
  ];


}
