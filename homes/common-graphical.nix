{ pkgs, ... }:

{
  imports = [
    ../packages/kitty.nix
    ../packages/ssh.nix
    ../packages/wm/wm.nix
  ];

  home.packages = with pkgs; [
    mattermost-desktop
    maple-mono.NF-unhinted
    thunderbird
  ];
}
