# CLI packages for every host. Desktop-only stuff (hyprland, quickshell, ...)
# stays on pacman.
pkgs: with pkgs; [
  # shell
  zsh
  fzf
  fd
  ripgrep
  bat
  eza
  zoxide
  yazi
  tealdeer
  jq
  btop

  # git
  git
  gh
  lazygit

  # editors (+ what LazyVim / mason / treesitter need to build things)
  neovim
  helix
  tree-sitter
  gcc
  gnumake
  unzip
  curl
  wget
  nodejs
  fnm

  # multiplexers
  tmux
  zellij
  herdr

  # theming + terminfo so kitty/alacritty sessions over ssh render correctly
  matugen
  kitty.terminfo
  alacritty.terminfo
]
