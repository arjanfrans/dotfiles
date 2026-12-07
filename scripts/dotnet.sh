#!/usr/bin/env bash
set -euo pipefail

# Ubuntu's dotnet-sdk package only ships the 1xx feature band; projects pin newer ones (e.g. 10.0.4xx) in global.json.
installer="$(mktemp)"
curl -sSL https://dot.net/v1/dotnet-install.sh -o "$installer"
bash "$installer" --channel 10.0 --install-dir "$HOME/.dotnet"
rm -f "$installer"
