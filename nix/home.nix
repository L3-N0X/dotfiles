{
  config,
  lib,
  pkgs,
  dotfilesDir,
  host,
  ...
}:
let
  # Symlink into the git checkout (not the store) so edits are live and
  # committable, exactly like stow does on the desktop.
  link = path: config.lib.file.mkOutOfStoreSymlink "${dotfilesDir}/${path}";

  theme =
    if host ? theme then
      host.theme
    else
      {
        seed = "#3f6836";
        type = "scheme-tonal-spot";
      };
in
{
  home.stateVersion = "25.11";
  programs.home-manager.enable = true;

  # Non-NixOS host: sets LOCALE_ARCHIVE, XDG_DATA_DIRS, TERMINFO_DIRS, ...
  targets.genericLinux.enable = true;
  # Headless: no need to wire Nix GL/Vulkan into the host drivers.
  targets.genericLinux.gpu.enable = false;

  home.packages = import ./packages.nix pkgs ++ (host.packages or (_: [ ])) pkgs;

  # Same files stow links on the desktop.
  home.file = {
    ".zshrc".source = link "zsh/.zshrc";
    ".p10k.zsh".source = link "zsh/.p10k.zsh";
    ".tmux.conf".source = link "tmux/.tmux.conf";
    ".gitconfig".source = link "git/.gitconfig";
  };

  xdg.configFile = {
    "nvim".source = link "nvim/.config/nvim";
    "helix".source = link "helix/.config/helix";
    "matugen".source = link "matugen/.config/matugen";
    "zellij/config.kdl".source = link "zellij/.config/zellij/config.kdl";
    "zellij/plugins".source = link "zellij/.config/zellij/plugins";
    "gh/config.yml".source = link "gh/.config/gh/config.yml";

    # Stand-in for /usr/share/cachyos-zsh-config/cachyos-config.zsh, sourced
    # by .zshrc when that file doesn't exist. Mirrors it minus the pacman bits,
    # plus the plugins the desktop loads through zinit.
    "zsh/nix-base.zsh".text = ''
      typeset -g DOTFILES_NIX_ZSH=1

      # Login shells started outside a nix-aware profile still need PATH etc.
      for _f in /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh \
                $HOME/.nix-profile/etc/profile.d/nix.sh; do
        [[ -r $_f ]] && { source $_f; break; }
      done
      unset _f
      source ${config.home.profileDirectory}/etc/profile.d/hm-session-vars.sh

      fpath=(${pkgs.zsh-completions}/share/zsh/site-functions $fpath)

      export ZSH=${pkgs.oh-my-zsh}/share/oh-my-zsh
      ZSH_CACHE_DIR=''${XDG_CACHE_HOME:-$HOME/.cache}/oh-my-zsh
      mkdir -p $ZSH_CACHE_DIR/completions
      DISABLE_AUTO_UPDATE="true"
      DISABLE_MAGIC_FUNCTIONS="true"
      ENABLE_CORRECTION="true"
      COMPLETION_WAITING_DOTS="true"
      [[ -z "''${plugins[*]}" ]] && plugins=(git fzf extract)
      source $ZSH/oh-my-zsh.sh

      export HISTCONTROL=ignoreboth
      export HISTORY_IGNORE="(\&|[bf]g|c|clear|history|exit|q|pwd|* --help)"
      export LESS_TERMCAP_md="$(tput bold 2> /dev/null; tput setaf 2 2> /dev/null)"
      export LESS_TERMCAP_me="$(tput sgr0 2> /dev/null)"

      alias make="make -j`nproc`"
      alias c="clear"
      alias please="sudo"
      alias tb="nc termbin.com 9999"
      alias jctl="journalctl -p 3 -xb"

      source ${pkgs.zsh-powerlevel10k}/share/zsh/themes/powerlevel10k/powerlevel10k.zsh-theme
      source ${pkgs.zsh-fzf-tab}/share/fzf-tab/fzf-tab.plugin.zsh
      source ${pkgs.zsh-autosuggestions}/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
      source ${pkgs.zsh-fast-syntax-highlighting}/share/zsh/plugins/fast-syntax-highlighting/fast-syntax-highlighting.plugin.zsh
      source ${pkgs.zsh-history-substring-search}/share/zsh/plugins/zsh-history-substring-search/zsh-history-substring-search.zsh
    '';
  };

  # Headless hosts have no wallpaper, so derive the palette from a seed color
  # (see nix/hosts.nix). Writes into the linked dirs, outputs are gitignored.
  home.activation.matugen = lib.mkIf (theme != null) (
    lib.hm.dag.entryAfter [ "linkGeneration" ] ''
      run ${lib.getExe pkgs.matugen} color hex ${lib.escapeShellArg theme.seed} \
        --type ${theme.type or "scheme-tonal-spot"} \
        --config ${config.xdg.configHome}/matugen/headless.toml --quiet \
        || warnEcho "matugen failed, keeping the previous/default colors"
    ''
  );
}
