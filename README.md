# ede73/apt-repo

Shared Debian / Ubuntu / Raspberry Pi (`arm64` + `amd64`) APT repository hosted on GitHub Pages at **`https://ede73.github.io/apt-repo/`**.

## One-time setup

```sh
curl -fsSL https://ede73.github.io/apt-repo/setup.sh | sudo sh
```

## Install Diagrammer

```sh
# CLI only (pure native Rust binary)
sudo apt install diagrammer-cli

# Standalone offline WASM web app (`diagrammer-web` opens in your browser — no server)
sudo apt install diagrammer-web

# Both CLI + Web
sudo apt install diagrammer
```
