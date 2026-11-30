{ pkgs, ... }:

{
  imports = [
    ../software/kitty.nix
    ../software/ssh.nix
  ];

  home.packages = with pkgs; [
    mattermost-desktop
    maple-mono.NF-unhinted
  ];
}
