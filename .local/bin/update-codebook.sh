#!/bin/bash
set -euo pipefail
echo "Updating Codebook..."
curl -fsSL "https://github.com/blopker/codebook/releases/latest/download/codebook-lsp-$(uname -m)-unknown-linux-musl.tar.gz" \
  | tar -xz -C ~/.local/bin codebook-lsp
chmod a+x ~/.local/bin/codebook-lsp
echo "Codebook updated successfully!"
