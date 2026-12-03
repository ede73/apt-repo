#!/usr/bin/env sh
set -eu

REPO_URL="https://ede73.github.io/apt-repo"
LIST_FILE="/etc/apt/sources.list.d/ede73.list"
KEYRING="/usr/share/keyrings/ede73-archive-keyring.gpg"

if [ "$(id -u)" -ne 0 ]; then
  echo "Please run with sudo: curl -fsSL $REPO_URL/setup.sh | sudo sh" >&2
  exit 1
fi

if curl -fsSL "$REPO_URL/ede73-archive-keyring.gpg" -o "$KEYRING" 2>/dev/null && [ -s "$KEYRING" ]; then
  echo "deb [signed-by=$KEYRING] $REPO_URL stable main" > "$LIST_FILE"
else
  rm -f "$KEYRING"
  echo "deb [trusted=yes] $REPO_URL stable main" > "$LIST_FILE"
fi

apt-get update -o Dir::Etc::sourcelist="sources.list.d/ede73.list" -o Dir::Etc::sourceparts="-" -o APT::Get::List-Cleanup="0"

echo ""
echo "ede73 APT repository configured!"
echo "Install Diagrammer with:"
echo "  sudo apt install diagrammer-cli   # CLI only"
echo "  sudo apt install diagrammer-web   # Offline WASM web app"
echo "  sudo apt install diagrammer       # Both CLI + Web"
