{ pkgs, ... }:
let
  tokyoNight = pkgs.fetchFromGitHub {
    owner = "folke";
    repo = "tokyonight.nvim";
    rev = "d8e9ca64c0b8e574051f14bf1486ecd12b81de89";
    sha256 = "1bahh4y0vrpdj0nq3cr9nh2jcfpr3jphka8nbkqk0pjaqn52zpja";
  };
  tokyoNightTmuxTheme = builtins.replaceStrings [ "" "" "" "" ] [ "" "" "" "" ] (
    builtins.readFile "${tokyoNight}/extras/tmux/tokyonight_night.tmux"
  );
in
{
  programs.tmux = {
    enable = true;
    extraConfig = ''
      ${builtins.readFile ./tmux.conf}

      ${tokyoNightTmuxTheme}

      set -g status-right "#{prefix_highlight}"
      setw -g window-status-separator "|"

      run-shell ${pkgs.tmuxPlugins.prefix-highlight.rtp}
    '';
  };
}
