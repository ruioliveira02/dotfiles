{ config, pkgs, ... }:

{
  programs.kitty = {
    enable = true;
    package = config.lib.nixGL.wrap pkgs.kitty;
    font = {
      name = "Maple Mono NF";
      size = 12;
    };

    settings = {
      confirm_os_window_close = 0;
      enable_audio_bell = false;
      background_opacity = "0.95";
      window_padding_width = 8;
      cursor_shape = "beam";
      scrollback_lines = 10000;
      term = "xterm-256color";
    };

    extraConfig = ''
      include ${pkgs.fetchurl {
        url = "https://raw.githubusercontent.com/folke/tokyonight.nvim/main/extras/kitty/tokyonight_night.conf";
        hash = "sha256-6SCF+zOcqb6RbjvEf6aBOEPGAHsVXU+by5+1r1Ra3Fw=";
      }}
    '';
  };
}
