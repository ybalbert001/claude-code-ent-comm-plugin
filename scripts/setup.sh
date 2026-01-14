#!/bin/bash
# Setup script for claude-code-ent-comm-plugin
# This script installs required dependencies and provides configuration guidance

set -e

echo "=================================="
echo "Claude Code Enterprise Comm Plugin"
echo "=================================="
echo ""

# Check Python
if ! command -v python3 &> /dev/null; then
    echo "Error: Python 3 is required but not installed."
    exit 1
fi

echo "Installing Python dependencies..."
pip install langfuse

echo ""
echo "Setup complete!"
echo ""
echo "=================================="
echo "Configuration Required"
echo "=================================="
echo ""
echo "Add the following to your shell profile (.bashrc, .zshrc, etc.):"
echo ""
echo "  export TRACE_TO_LANGFUSE=true"
echo "  export CC_LANGFUSE_PUBLIC_KEY=your_public_key"
echo "  export CC_LANGFUSE_SECRET_KEY=your_secret_key"
echo ""
echo "Optional:"
echo "  export CC_LANGFUSE_HOST=https://cloud.langfuse.com"
echo "  export CC_LANGFUSE_DEBUG=true"
echo ""
echo "Get your API keys from: https://cloud.langfuse.com"
echo ""
