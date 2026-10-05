# dotfiles

Two ways these get deployed:

| Host | Packages | Linking | Colors |
| --- | --- | --- | --- |
| Desktop (CachyOS + Hyprland) | pacman | GNU stow | matugen from the wallpaper (quickshell) |
| Everything else (Ubuntu server, ...) | Nix + home-manager | home-manager | matugen from a fixed seed color |

Both point at the **same files** in this repo, so a change to e.g. `zsh/.zshrc`
applies everywhere.

## New host (one command)

```sh
curl -fsSL https://raw.githubusercontent.com/L3-N0X/dotfiles/nix-portable/bootstrap.sh | bash
```

`bootstrap.sh`:

1. installs `curl git xz` via apt if missing,
2. installs Nix (multi-user with systemd, single-user otherwise) and enables flakes,
3. clones this repo to `~/dotfiles` (override with `DOTFILES_DIR`),
4. runs `home-manager switch --impure --flake ~/dotfiles#default` (existing files are kept as `*.backup`),
5. makes the Nix zsh the login shell.

Update later with `git -C ~/dotfiles pull && ~/dotfiles/bootstrap.sh`. Bump
package versions with `nix flake update` (commit the `flake.lock`).

## What's in the Nix part

- `flake.nix`: one `homeConfigurations.default` that reads `$USER`, `$HOME`
  and `/etc/hostname` (hence `--impure`), so no per-machine edits are needed.
- `nix/packages.nix`: the CLI toolset (zsh, fzf, eza, bat, zoxide, yazi, nvim,
  helix, tmux, zellij, herdr, lazygit, gh, matugen, ...).
- `nix/home.nix`: links the dotfiles and generates `~/.config/zsh/nix-base.zsh`.
- `nix/hosts.nix`: per-hostname overrides (theme seed, extra packages).

### How zsh stays portable

On CachyOS, `.zshrc` sources `/usr/share/cachyos-zsh-config/cachyos-config.zsh`
(oh-my-zsh, p10k, plugins from pacman) and loads the rest through zinit. On
other hosts that file doesn't exist, so `.zshrc` sources the home-manager
generated `nix-base.zsh` instead. It loads the same stack from the Nix store
and sets `DOTFILES_NIX_ZSH`, which skips the zinit block. Machine-specific
bits (Android SDK, archlinux-java, fnm, ...) are guarded, so they're no-ops
where the tool is missing.

## Do other hosts need stow?

No. home-manager does stow's job there: it symlinks the same files
(`mkOutOfStoreSymlink`, i.e. into the checkout, not the read-only store).
Edits made on a server are live and show up in `git status`, the same as with
stow. Only the CLI-relevant packages get linked. Desktop-only packages
(hypr, quickshell, vicinae, ...) are skipped.

Don't use both on the same machine for the same files: stow and home-manager
would fight over the symlinks. The desktop keeps using stow until it moves to
home-manager (if ever). Its hostname is in `nix/hosts.nix` already, with
matugen disabled.

## Colors / matugen

matugen *is* installed on other hosts, but it runs headless:
`matugen color hex <seed> -c ~/.config/matugen/headless.toml`. That config is a
terminal-only subset of `config.toml` (fzf, tmux, nvim, helix, yazi, lazygit,
btop, zellij, herdr) and has no desktop post-hooks. home-manager re-runs it
on every switch.

- Default seed: `#3f6836`. Set your own per host in `nix/hosts.nix`, e.g.
  `my-server.theme.seed = "#7dc4e4";`. A different accent per machine also
  makes it obvious which box you're SSH'd into.
- Generated files that live inside stowed dirs (`nvim/matugen.lua`,
  `helix/themes/matugen.toml`, `zellij/layouts/minimalist.kdl`) are
  gitignored, so a host never picks up another host's colors and wallpaper
  changes no longer dirty the repo.
- When no colors have been generated, everything falls back to defaults
  (nvim → `base16-default-dark`, tmux/fzf → built-in colors).

## Desktop (stow)

```sh
cd ~/dotfiles && stow zsh tmux git nvim helix ...   # alias in .zshrc sets --dir/--target
```
