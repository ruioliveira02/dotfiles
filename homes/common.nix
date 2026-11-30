{ ... }:

{
  news.display = "silent";

  imports = [ 
    ../packages/nvim.nix
    ../packages/zsh.nix
    ../packages/tmux.nix
  ];


}
