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
  };

  home.packages = with pkgs; [
    kdePackages.kcalc
    kdePackages.kwalletmanager
    kdePackages.ksshaskpass
  ];
}
