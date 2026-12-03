# ede73/apt-repo

GPG-signed Debian / Ubuntu / Raspberry Pi (`arm64` + `amd64`) APT repository hosted on GitHub Pages at **`https://ede73.github.io/apt-repo/`**.

## Add GPG-signed repository

```sh
sudo curl -fsSL https://ede73.github.io/apt-repo/ede73-archive-keyring.gpg \
  -o /usr/share/keyrings/ede73-archive-keyring.gpg

echo 'deb [signed-by=/usr/share/keyrings/ede73-archive-keyring.gpg] https://ede73.github.io/apt-repo stable main' \
  | sudo tee /etc/apt/sources.list.d/ede73.list

sudo apt update
```

## Install Diagrammer

```sh
# CLI only (100% static Rust musl binary)
sudo apt install diagrammer-cli

# Standalone offline WASM web app (`diagrammer-web` opens in your browser — no server)
sudo apt install diagrammer-web

# Both CLI + Web
sudo apt install diagrammer
```
