{ pkgs, ... }:

{
  imports = [
    ../packages/kitty.nix
    ../packages/ssh.nix
    ../packages/autenticacao_gov.nix
    ../packages/firefox.nix
    ../packages/fonts.nix
  ];


  home.packages = with pkgs; [
    maple-mono.NF-unhinted

    # Communication
    mattermost-desktop
    thunderbird
    slack
    (discord.override {
      commandLineArgs = [
        "--force-device-scale-factor=1"
      ];
    })

    # Productivity / Generic
    libreoffice-qt
    gimp
    vlc

    # Academia
    zotero
    obsidian

    home-manager

    spotify
  ];
}
