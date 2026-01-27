#!/bin/bash
set -e

INSTALL_DIR="${INSTALL_DIR:-$HOME/.local/bin}"

# Check for claude CLI
if ! command -v claude &>/dev/null; then
  echo "Error: claude CLI not found."
  echo ""
  echo "Install Claude Code first:"
  echo "  npm install -g @anthropic-ai/claude-code"
  echo ""
  echo "More info: https://docs.anthropic.com/en/docs/claude-code"
  exit 1
fi

# Ensure install dir exists and is on PATH
mkdir -p "$INSTALL_DIR"
if [[ ":$PATH:" != *":$INSTALL_DIR:"* ]]; then
  echo "Warning: $INSTALL_DIR is not in your PATH."
  echo "Add this to your shell profile:"
  echo "  export PATH=\"$INSTALL_DIR:\$PATH\""
  echo ""
fi

# Install
cp trans "$INSTALL_DIR/trans"
chmod +x "$INSTALL_DIR/trans"

echo "Installed trans to $INSTALL_DIR/trans"
echo ""
echo "Set default language (optional):"
echo "  export TRANS_DEFAULT_LANG=french"
echo ""
echo "Run 'trans -h' to get started."
