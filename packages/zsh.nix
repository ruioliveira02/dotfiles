{ config, homeColor, ... }:

{
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    history = {
      size = 50000;
      save = 50000;
      path = "${config.xdg.dataHome}/zsh/history";
      ignoreDups = true;
      ignoreSpace = true;
      share = true;
      extended = true;
    };

    shellAliases = {

    };

    initContent = ''
      # Shell behavior
      setopt AUTO_CD
      setopt AUTO_PUSHD
      setopt PUSHD_IGNORE_DUPS
      setopt INTERACTIVE_COMMENTS

      # Completion styling
      zstyle ':completion:*' menu select
      zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'

      # Editor
      export EDITOR=nvim
      export VISUAL=nvim

      # Keybindings
      bindkey -e

      eval "$(direnv hook zsh)"
    '';
  };

  home.shell = {
    enableZshIntegration = true;
  };

  programs = {
    zoxide = {
      enable = true;
      enableZshIntegration = true;
    };

    fzf = {
      enable = true;
      enableZshIntegration = true;
    };

    starship = {
      enable = true;
      enableZshIntegration = true;
      
      settings = {
        hostname = {
          ssh_only = false;
          trim_at = "";
          format = "[$hostname]($style) ";
          style = "bold fg:${homeColor}";
        };

        directory = {
          style = "bold cyan";
          truncation_length = 3;
        };

        character = {
          success_symbol = "[❯](bold fg:${homeColor})";
          error_symbol = "[✖](bold red)";
        };

        git_branch = {
          style = "bold purple";
        };

        nix_shell = {
          format = "via ❄️ [$name](bold green) ";
        };
        command_timeout = 10000;
      };
    };

    eza.enable = true;
    bat.enable = true;
    direnv.enable = true;
    direnv.nix-direnv.enable = true;
  };
}
