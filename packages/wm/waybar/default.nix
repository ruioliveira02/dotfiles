{ pkgs, ... }:

let
  config = pkgs.writeText "config.jsonc"
    (builtins.readFile ./config.jsonc);

  style = pkgs.writeText "style.css"
    (builtins.readFile ./style.css);

  configPackage = pkgs.runCommand "waybar-config" {} ''
    mkdir -p $out/share/waybar
    ln -s ${config} $out/share/waybar/config.jsonc
    ln -s ${style} $out/share/waybar/style.css
  '';

in
{
  package = pkgs.waybar;
  config = configPackage;
}

