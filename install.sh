#!/usr/bin/env bash
# LSUDOKO_nvim installer: backs up any existing Neovim config, clones this one, installs plugins.
# Usage: bash <(curl -fsSL https://raw.githubusercontent.com/LSUDOKO/LSUDOKO_nvim/main/install.sh)
set -euo pipefail

REPO="https://github.com/LSUDOKO/LSUDOKO_nvim.git"
CONFIG="${XDG_CONFIG_HOME:-$HOME/.config}/nvim"
STAMP="$(date +%Y%m%d-%H%M%S)"

command -v nvim >/dev/null || { echo "Neovim is not installed (need 0.11+)." >&2; exit 1; }
command -v git  >/dev/null || { echo "git is not installed." >&2; exit 1; }

# Back up existing config and plugin data, never delete them
for dir in "$CONFIG" "${XDG_DATA_HOME:-$HOME/.local/share}/nvim" \
           "${XDG_STATE_HOME:-$HOME/.local/state}/nvim" "${XDG_CACHE_HOME:-$HOME/.cache}/nvim"; do
	if [ -e "$dir" ]; then
		mv "$dir" "$dir.bak-$STAMP"
		echo "Backed up $dir -> $dir.bak-$STAMP"
	fi
done

git clone --depth 1 "$REPO" "$CONFIG"

echo "Installing plugins (pinned to lazy-lock.json)..."
nvim --headless "+Lazy! restore" +qa

for tool in rg fd bat pokemon-colorscripts; do
	command -v "$tool" >/dev/null || echo "Optional: install '$tool' for the full experience (see README)."
done

echo "Done. Start nvim, then run :MasonToolsInstall to get the language servers."
