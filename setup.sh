#!/usr/bin/env bash
set -e

dir="$(cd "$(dirname "$0")" && pwd)"

mv "$dir/.git" "$HOME/.dotfiles"
git --git-dir="$HOME/.dotfiles" --work-tree="$HOME" config core.worktree "$HOME"
git --git-dir="$HOME/.dotfiles" --work-tree="$HOME" config status.showUntrackedFiles no
git --git-dir="$HOME/.dotfiles" --work-tree="$HOME" checkout -f
rm -rf "$dir"

echo "Dotfiles installed. Restart your shell."
