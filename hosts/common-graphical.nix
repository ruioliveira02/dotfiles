{ pkgs, ... }:

{
  home.packages = with pkgs; [
    mattermost-desktop
    maple-mono.NF-unhinted
  ];
}
