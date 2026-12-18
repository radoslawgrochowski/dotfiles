{ pkgs, ... }:
let
  tokyoNight = pkgs.fetchFromGitHub {
    owner = "folke";
    repo = "tokyonight.nvim";
    rev = "590951094a8f0b422b17c45788500fd719de86aa";
    sha256 = "0hvm38ydsrmlzxbnwghzc1ij5q8lhvr7ggh17fzmz8f3hwj4njfw";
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
