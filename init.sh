#!/bin/bash

REPO_DIR="$HOME/repos/dotfiles"
REPO_URL="https://github.com/lfendy-llm/dotfiles.git"

# If we're not already in ~/repos/dotfiles, clone the repo
if [ "$(cd "$(dirname "$0")" && pwd)" != "$REPO_DIR" ]; then
  echo "Cloning dotfiles repository to $REPO_DIR..."
  mkdir -p "$REPO_DIR"
  git clone "$REPO_URL" "$REPO_DIR"
else
  echo "Already in $REPO_DIR, skipping clone."
fi

# Run each subdirectory init script from the repo
"$REPO_DIR/vim/init_vim.sh"
"$REPO_DIR/tmux/init_tmux.sh"
"$REPO_DIR/oh-my-zsh/init_zsh.sh"

echo "Done! All dotfiles initialized."
