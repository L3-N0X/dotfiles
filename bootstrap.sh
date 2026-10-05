#!/usr/bin/env bash
# One-shot setup of the shell environment on any Linux host (tested on Ubuntu).
#
#   curl -fsSL https://raw.githubusercontent.com/L3-N0X/dotfiles/nix-portable/bootstrap.sh | bash
#   # or, from a checkout:
#   ~/dotfiles/bootstrap.sh
#
# Installs Nix (if missing), applies the home-manager config from flake.nix,
# and makes zsh the login shell. Safe to re-run; re-running is also how you
# update after `git pull`.
set -euo pipefail

DOTFILES_DIR="${DOTFILES_DIR:-$HOME/dotfiles}"
DOTFILES_REPO="${DOTFILES_REPO:-https://github.com/L3-N0X/dotfiles.git}"
DOTFILES_BRANCH="${DOTFILES_BRANCH:-nix-portable}"
export DOTFILES_DIR

say() { printf '\033[1;34m==>\033[0m %s\n' "$*"; }
die() { printf '\033[1;31m!!\033[0m %s\n' "$*" >&2; exit 1; }

sudo_() { if [[ $EUID -eq 0 ]]; then "$@"; else sudo "$@"; fi; }

# --- prerequisites ------------------------------------------------------------
missing=()
for cmd in curl git xz; do command -v "$cmd" >/dev/null || missing+=("$cmd"); done
if ((${#missing[@]})); then
	command -v apt-get >/dev/null || die "Please install: ${missing[*]}"
	say "Installing ${missing[*]} via apt"
	pkgs=("${missing[@]/xz/xz-utils}")
	sudo_ apt-get update -qq && sudo_ apt-get install -y -qq "${pkgs[@]}"
fi

# --- nix ----------------------------------------------------------------------
load_nix() {
	for f in /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh "$HOME/.nix-profile/etc/profile.d/nix.sh"; do
		# shellcheck disable=SC1090
		[[ -r $f ]] && { set +u; source "$f"; set -u; return 0; }
	done
	return 1
}

if ! command -v nix >/dev/null && ! load_nix; then
	# Multi-user (daemon) install needs systemd; containers/WSL1 fall back to single-user.
	if [[ -d /run/systemd/system ]]; then mode=--daemon; else mode=--no-daemon; fi
	say "Installing Nix ($mode)"
	sh <(curl -fsSL https://nixos.org/nix/install) "$mode" --yes
	load_nix || die "Nix installed but its profile script was not found"
fi

mkdir -p "$HOME/.config/nix"
grep -qs 'experimental-features' "$HOME/.config/nix/nix.conf" ||
	echo 'experimental-features = nix-command flakes' >>"$HOME/.config/nix/nix.conf"

# --- repo ---------------------------------------------------------------------
if [[ ! -d $DOTFILES_DIR/.git ]]; then
	say "Cloning $DOTFILES_REPO ($DOTFILES_BRANCH) to $DOTFILES_DIR"
	git clone --branch "$DOTFILES_BRANCH" "$DOTFILES_REPO" "$DOTFILES_DIR"
fi

# --- home-manager -------------------------------------------------------------
say "Applying home-manager config"
# -b backup: pre-existing files (e.g. Ubuntu's default ~/.zshrc) are renamed, not clobbered.
nix run "$DOTFILES_DIR#home-manager" -- switch --impure -b backup --flake "$DOTFILES_DIR#default"

# --- login shell --------------------------------------------------------------
zsh_path="$HOME/.nix-profile/bin/zsh"
[[ -x $zsh_path ]] || zsh_path="$HOME/.local/state/nix/profiles/home-manager/home-path/bin/zsh"
if [[ ${SHELL:-} != "$zsh_path" && -x $zsh_path ]]; then
	if sudo_ true 2>/dev/null; then
		say "Setting login shell to $zsh_path"
		grep -qxF "$zsh_path" /etc/shells || echo "$zsh_path" | sudo_ tee -a /etc/shells >/dev/null
		sudo_ chsh -s "$zsh_path" "$(id -un)"
	else
		say "No sudo: run 'chsh -s $zsh_path' yourself (after adding it to /etc/shells)"
	fi
fi

say "Done. Start a new shell (or: exec $zsh_path)"
