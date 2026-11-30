{ pkgs, ... }:

{
  home.packages = with pkgs; [
    niri
    waybar
    swaybg
    fuzzel
    mako
    pavucontrol
    wl-clipboard
    grim
    slurp
    brightnessctl
    playerctl
  ];

  # Niri
  xdg.configFile."niri/config.kdl".source = ./niri/config.kdl;

  # Waybar
  xdg.configFile."waybar/config.jsonc".source = ./waybar/config.jsonc;
  xdg.configFile."waybar/style.css".source = ./waybar/style.css;
  xdg.configFile."waybar/scripts".source = ./waybar/scripts;

  # Wallpaper
  xdg.configFile."wallpapers/wallpaper.jpg".source =
    ./wallpapers/wallpaper.jpg;
}
