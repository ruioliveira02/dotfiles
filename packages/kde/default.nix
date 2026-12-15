{ pkgs, ...}:

{
  programs.plasma = {
    enable = true;

    workspace = {
      clickItemTo = "select";
      theme = "breeze-dark";
      colorScheme = "BreezeDark";
      lookAndFeel = "org.kde.breezedark.desktop";
      wallpaper = "${./wallpapers/wallpaper.jpg}";
    };

    panels = [
      {
        location = "bottom";
        height = 44;

        widgets = [
          {
            kickoff = {
              icon = "nix-snowflake-white";
              sortAlphabetically = true;
            };
          }
          "org.kde.plasma.pager"
          "org.kde.plasma.icontasks"
          "org.kde.plasma.systemtray"
          "org.kde.plasma.digitalclock"
        ];
      }
    ];

    configFile = {
      "kwinrc"."Desktops"."Number" = {
        value = 3;
      };
    };

    shortcuts = {
      "kitty.desktop" = {
        "_launch" = "Meta+Return";
      };
    };
  };

  home.packages = with pkgs; [
    kdePackages.kcalc
    kdePackages.kwalletmanager
    kdePackages.ksshaskpass
    kdePackages.plasma-workspace
    kdePackages.breeze
    kdePackages.plasma-integration
    kdePackages.kde-cli-tools
    kdePackages.kio-extras
    kdePackages.kio
    kdePackages.kio-fuse
    kdePackages.kaccounts-integration
    kdePackages.kaccounts-providers
    kdePackages.kio-gdrive
    kdePackages.bluedevil
  ];

  home.file.".face.icon".source = ./pictures/me.jpg;
}
