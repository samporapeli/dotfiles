#!/bin/bash
set -eu

# The installer puts kiro-cli in ~/.local/bin, which the image adds to PATH.
install_kiro() {
  curl -fsSL https://cli.kiro.dev/install | bash -s -- --no-modify-path
}

export -f install_kiro
su -c 'bash -o pipefail -c install_kiro' cla
