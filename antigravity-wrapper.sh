#!/bin/bash
set -e

shopt -s nullglob

# Set up the environment for Electron
export TMPDIR="$XDG_RUNTIME_DIR/app/$FLATPAK_ID"

function msg() {
  echo "flatpak-antigravity: $*" >&2
}

if [ ! -e /etc/shells ] && [ -e /var/run/host/etc/shells ]; then
  ln -s /var/run/host/etc/shells /etc/shells
fi

# Launch the application with zypak for sandbox support
#exec env ELECTRON_RUN_AS_NODE=1 \
#  PATH="${PATH}:${XDG_DATA_HOME}/node_modules/bin" \
#  zypak-wrapper /app/antigravity/antigravity \
#  --extensions-dir=${XDG_DATA_HOME}/antigravity/extensions \
#  "$@"

exec env zypak-wrapper /app/antigravity/antigravity "$@"
