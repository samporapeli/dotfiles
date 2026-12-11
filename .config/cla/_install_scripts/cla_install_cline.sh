#!/bin/bash
set -eu

# The npm entry point goes in ~/.local/bin and runtime data goes in ~/.cline.
install_cline() {
  npm install --global --prefix "$HOME/.local" cline
}

export -f install_cline
su -c 'bash -c install_cline' cla
