{ pkgs, ... }:

{
  imports = [
    ../software/kitty.nix
  ];

  home.packages = with pkgs; [
    mattermost-desktop
    maple-mono.NF-unhinted
  ];
}
