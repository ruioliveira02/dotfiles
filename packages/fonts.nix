{ pkgs, ... }:

{
  fonts.fontconfig.enable = true;

  home.packages = with pkgs; [
    # Aptos - INESC TEC Slide template 
    (pkgs.stdenvNoCC.mkDerivation {
      pname = "aptos-fonts";
      version = "4.40";

      src = pkgs.fetchurl {
        url = "https://download.microsoft.com/download/8/6/0/860a94fa-7feb-44ef-ac79-c072d9113d69/Microsoft%20Aptos%20Fonts.zip";

        hash = "sha256-ZSj9Eg5xmp+YXpQhTspoh9FlO4hFaRankqYwsC6VsCU=";
      };

      nativeBuildInputs = [ pkgs.unzip ];

      dontUnpack = true;

      installPhase = ''
        mkdir -p $out/share/fonts/truetype/aptos

        unzip -j $src '*.ttf' \
          -d $out/share/fonts/truetype/aptos
      '';
    })

    inter
    roboto
    ubuntu-classic
    noto-fonts
    noto-fonts-cjk-sans
    noto-fonts-cjk-serif
    noto-fonts-color-emoji

    libertinus
    source-serif
  ];
}
