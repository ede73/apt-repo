# ede73/apt-repo

Shared Debian / Ubuntu / Raspberry Pi (`arm64` + `amd64`) APT repository hosted on GitHub Pages at **`https://ede73.github.io/apt-repo/`**.

## Add repository (no `curl | sudo sh`)

```sh
sudo add-apt-repository -y 'deb [trusted=yes] https://ede73.github.io/apt-repo stable main'
# Or on minimal Debian / Raspberry Pi OS without add-apt-repository:
# echo 'deb [trusted=yes] https://ede73.github.io/apt-repo stable main' | sudo tee /etc/apt/sources.list.d/ede73.list

sudo apt update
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
