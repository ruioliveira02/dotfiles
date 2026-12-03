{ ... }:

{
  news.display = "silent";

  imports = [ 
    ../packages/nvim.nix
    ../packages/zsh.nix
    ../packages/tmux.nix
    ../packages/ai.nix
    ../packages/git.nix
    ../packages/htop.nix
  ];
}
