#!/bin/bash
# install-karpathy.sh
# Installs Andrej Karpathy's CLAUDE.md automatically
# Usage: ./install-karpathy.sh [project_path] [--force]

set -e

PROJECT_PATH="${1:-.}"
FORCE=false
REPO_URL="https://raw.githubusercontent.com/forrestchang/andrej-karpathy-skills/main/CLAUDE.md"

# Parse optional flags
for arg in "$@"; do
    if [[ "$arg" == "--force" || "$arg" == "-f" ]]; then
        FORCE=true
    fi
done

CLAUDE_FILE="$PROJECT_PATH/CLAUDE.md"

echo "=========================================="
echo "Karpathy Principles Installation"
echo "=========================================="
echo ""

# Check if file already exists
if [[ -f "$CLAUDE_FILE" ]] && [[ "$FORCE" != "true" ]]; then
    echo "[INFO] CLAUDE.md already exists at $CLAUDE_FILE"
    read -p "Replace? (y/n): " response
    if [[ "$response" != "y" && "$response" != "yes" && "$response" != "Y" && "$response" != "YES" ]]; then
        echo "[CANCELLED] Keeping existing CLAUDE.md"
        exit 0
    fi
fi

# Download the file
echo "[DOWNLOADING] Fetching from GitHub..."
if ! curl -sS -L "$REPO_URL" -o "$CLAUDE_FILE"; then
    echo "[ERROR] Download failed"
    exit 1
fi

# Verify the file was created and is not empty
if [[ ! -f "$CLAUDE_FILE" ]]; then
    echo "[ERROR] File was not created"
    exit 1
fi

# Get file size (handle macOS and Linux)
if [[ "$OSTYPE" == "darwin"* ]]; then
    # macOS
    size=$(stat -f%z "$CLAUDE_FILE" 2>/dev/null || stat -c%s "$CLAUDE_FILE" 2>/dev/null)
else
    # Linux
    size=$(stat -c%s "$CLAUDE_FILE" 2>/dev/null || stat -f%z "$CLAUDE_FILE" 2>/dev/null)
fi

# Check if file is empty
if [[ $size -eq 0 ]]; then
    echo "[ERROR] Downloaded file is empty"
    rm -f "$CLAUDE_FILE"
    exit 1
fi

# Count lines
lines=$(wc -l < "$CLAUDE_FILE" | tr -d ' ')

echo "[OK] Downloaded successfully"
echo ""
echo "[OK] Installation successful!"
echo "File: $CLAUDE_FILE"
echo "Size: $size bytes"
echo "Lines: $lines"
echo ""
echo "Next: Add this to your project's Claude Code config"
