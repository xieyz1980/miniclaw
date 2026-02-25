#!/bin/bash
set -e

echo "🚀 MiniClaw Installer"
echo "Ultra-lightweight OpenClaw for edge devices"
echo ""

# Detect architecture
ARCH=$(uname -m)
case $ARCH in
    x86_64) ARCH="x86_64" ;;
    aarch64|arm64) ARCH="aarch64" ;;
    armv7l) ARCH="armv7" ;;
    *) echo "❌ Unsupported architecture: $ARCH"; exit 1 ;;
esac

echo "Detected architecture: $ARCH"

# Create installation directory
INSTALL_DIR="$HOME/.miniclaw"
mkdir -p "$INSTALL_DIR/bin"

# Download pre-built binary
echo "Downloading MiniClaw binary..."
BINARY_URL="https://github.com/45018045/miniclaw/releases/latest/download/miniclaw-$ARCH-unknown-linux-gnu.tar.gz"
if command -v curl >/dev/null; then
    curl -fsSL "$BINARY_URL" -o "/tmp/miniclaw.tar.gz"
elif command -v wget >/dev/null; then
    wget -q "$BINARY_URL" -O "/tmp/miniclaw.tar.gz"
else
    echo "❌ Neither curl nor wget found. Please install one."
    exit 1
fi

# Extract binary
tar -xzf "/tmp/miniclaw.tar.gz" -C "/tmp"
cp "/tmp/miniclaw" "$INSTALL_DIR/bin/"
chmod +x "$INSTALL_DIR/bin/miniclaw"
rm -rf "/tmp/miniclaw.tar.gz" "/tmp/miniclaw"

# Add to PATH
if [[ ":$PATH:" != *":$INSTALL_DIR/bin:"* ]]; then
    echo 'export PATH="$HOME/.miniclaw/bin:$PATH"' >> "$HOME/.bashrc"
    echo 'export PATH="$HOME/.miniclaw/bin:$PATH"' >> "$HOME/.zshrc" 2>/dev/null || true
    export PATH="$INSTALL_DIR/bin:$PATH"
fi

echo ""
echo "✅ MiniClaw installed successfully!"
echo "Run 'miniclaw --help' to get started"
echo ""
echo "💡 Pro tip: MiniClaw automatically detects your device type and optimizes memory usage!"