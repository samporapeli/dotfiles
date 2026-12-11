#!/bin/bash
set -eu

# The installer puts Kilo and its parser files in ~/.kilo/bin.
install_kilo() {
  curl -fsSL https://kilo.ai/cli/install | bash -s -- --no-modify-path
}

export -f install_kilo
su -c 'bash -o pipefail -c install_kilo' cla
