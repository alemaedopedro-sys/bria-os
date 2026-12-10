#!/usr/bin/env bash
# Roda durante a compilação da imagem (na nuvem), não no seu PC.
set -euo pipefail

chmod +x /usr/bin/brisa-*

# Nome que aparece em "Sobre o sistema" e no menu de boot
if [ -f /usr/lib/os-release ]; then
  sed -i 's/^PRETTY_NAME=.*/PRETTY_NAME="Brisa OS"/' /usr/lib/os-release
fi
