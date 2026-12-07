#!/bin/bash
# Install the graphics snap under test plus the dummy consumer, and connect them.
# Usage: tests/setup.sh path/to/gaming-graphics-core24_*.snap
set -euo pipefail
[ -f "${1:-}" ] || {
  echo "usage: $0 path/to/gaming-graphics-core24_*.snap" >&2
  exit 1
}
snap list core24 >/dev/null 2>&1 || sudo snap install core24
sudo snap install --dangerous "$1"
cd "$(dirname "$0")"

chmod 755 consumer/bin/*
mkdir -p consumer/graphics
snap pack consumer /tmp
sudo snap install --dangerous /tmp/gaming-graphics-tester_*.snap

# --dangerous installs don't auto-connect.
sudo snap connect gaming-graphics-tester:gaming-graphics-core24 gaming-graphics-core24:gaming-graphics-core24
for plug in opengl x11 wayland home steam-support; do
  sudo snap connect "gaming-graphics-tester:$plug"
done
