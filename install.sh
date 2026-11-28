#!/usr/bin/env bash
set -euo pipefail

project_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
unit_name=rog-delta-audio.service
unit_dir="${XDG_CONFIG_HOME:-$HOME/.config}/systemd/user"

mkdir -p -- "$unit_dir"
install -m 0644 -- "$project_dir/$unit_name" "$unit_dir/$unit_name"
systemctl --user daemon-reload
systemctl --user enable "$unit_name"
