#!/data/data/com.termux/files/usr/bin/bash
set -e

REPO_DIR="$HOME/voudou-builder"

cd "$REPO_DIR"
git status
echo
read -p "Commit message: " msg
git add .
git commit -m "$msg"
git push
