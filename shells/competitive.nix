{ pkgs }:

pkgs.mkShell {
  packages = with pkgs; [
    gcc
    clang
    clang-tools
    gdb
    gnumake
    valgrind
  ];
}
