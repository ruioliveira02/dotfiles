{ pkgs }:

pkgs.mkShell {
  packages = with pkgs; [
    (texlive.combine {
      inherit (texlive)
        scheme-medium
        latexmk
        collection-fontsrecommended
        collection-langportuguese
        biber
        biblatex
        xelatex
        lualatex
        pdflatex
        ;
    })
        pandoc
        gnumake
        chktex
        vale
        ghostscript
        poppler-utils
  ];

  shellHook = ''
  echo "LaTeX development environment"
  '';
}
