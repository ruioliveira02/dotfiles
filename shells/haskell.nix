
{ pkgs }:

pkgs.mkShell {
  packages = with pkgs; [
     ghc
      cabal-install
      haskell-language-server
      stack
      haskellPackages.hlint
      haskellPackages.fourmolu
  ];
}
