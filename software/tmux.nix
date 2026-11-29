{ pkgs, hostColor, ... }:

{
  programs.tmux = {
    enable = true;

    # General settings
    mouse = true;
    baseIndex = 1;
    escapeTime = 0;
    historyLimit = 50000;
    clock24 = true;
    terminal = "tmux-256color";

    # Plugins
    plugins = with pkgs.tmuxPlugins; [
      yank
    ];

    extraConfig = ''
      # Start windows and panes at 1
      set -g renumber-windows on

      # Better splits
      bind | split-window -h -c "#{pane_current_path}"
      bind - split-window -v -c "#{pane_current_path}"

      # Reload configuration
      bind r source-file ~/.config/tmux/tmux.conf \; display "Config reloaded!"

      # Start new windows in current directory
      bind c new-window -c "#{pane_current_path}"

      # Status bar
      set -g status-position bottom
      set -g status-interval 5
      set -g status-left-length 40
      set -g status-right-length 80

      set -g status-style "bg=default,fg=white"
      set -g status-left "#[bold,fg=${hostColor}] #H #[default] "
      set -g status-right "#[fg=cyan] %H:%M #[default]"

      # Window appearance
      set -g window-status-current-style "bold,fg=${hostColor}"
      set -g window-status-style "fg=brightblack"
      set -g window-status-format " #I:#W "
      set -g window-status-current-format " #I:#W "

      # Pane borders
      set -g pane-border-style "fg=brightblack"
      set -g pane-active-border-style "fg=${hostColor}"

      # Focus events
      set -g focus-events on
    '';
  };
}
