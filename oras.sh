#!/usr/bin/env bash
set -euo pipefail
trap "echo 'error: Script failed: see failed command above'" ERR
DIR=$(cd "$(dirname "$0")" && pwd)
source "$DIR/.lib.sh"

# https://oras.land/docs/installation/#linux
# https://github.com/oras-project/oras/releases
ver="1.4.0"

start "ORAS $ver"

# install
curl -sL "https://github.com/oras-project/oras/releases/download/v${ver}/oras_${ver}_linux_amd64.tar.gz" -o /tmp/oras.tar.gz
cd /tmp
mkdir -p "$HOME/.local/bin"
tar -zxf oras.tar.gz oras
sudo mv oras "$HOME/.local/bin"
rm oras.tar.gz

end 'oras' 'version'
