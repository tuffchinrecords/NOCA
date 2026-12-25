#!/bin/sh
# Thin wrapper around NVIDIA NOCA's official installer.
# Pinned release: v0.0.2. Pass a tag as the first argument to override it,
# or "latest" to install the newest release.
set -eu

NOCA_TAG="${1:-v0.0.2}"

if [ "$NOCA_TAG" = "latest" ]; then
  URL="https://github.com/NVIDIA/NOCA/releases/latest/download/install.sh"
  VERSION_FLAG=""
else
  URL="https://github.com/NVIDIA/NOCA/releases/download/${NOCA_TAG}/install.sh"
  VERSION_FLAG="NOCA_INSTALL_VERSION=${NOCA_TAG}"
fi

if [ -n "$VERSION_FLAG" ]; then
  curl -fsSL "$URL" | env "$VERSION_FLAG" sh
else
  curl -fsSL "$URL" | sh
fi

echo
echo "NOCA installed. Add it to your PATH:"
echo "  export PATH=\"\$HOME/.local/bin:\$PATH\""
echo "Then check:"
echo "  noca version"
