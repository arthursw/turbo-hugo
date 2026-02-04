#!/bin/bash
# =============================================================================
# Turbo-Hugo Install Tools Script (Linux/macOS)
# =============================================================================
# This script installs pixi, then uses pixi to install git and hugo.
# Run this in the folder where you want to work on your Hugo site.
# =============================================================================

set -e

echo "🚀 Turbo-Hugo: Installing tools..."
echo ""

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Function to check if command exists
command_exists() {
    command -v "$1" >/dev/null 2>&1
}

# 1. Install pixi if not already installed
if command_exists pixi; then
    echo -e "${GREEN}✓${NC} Pixi is already installed ($(pixi --version))"
else
    echo -e "${YELLOW}→${NC} Installing Pixi..."
    curl -fsSL https://pixi.sh/install.sh | sh
    
    # Source pixi for current session
    if [ -f "$HOME/.bashrc" ]; then
        source "$HOME/.bashrc"
    fi
    if [ -f "$HOME/.zshrc" ]; then
        source "$HOME/.zshrc"
    fi
    
    # Add to PATH for this session
    export PATH="$HOME/.pixi/bin:$PATH"
    
    if command_exists pixi; then
        echo -e "${GREEN}✓${NC} Pixi installed successfully ($(pixi --version))"
    else
        echo -e "${RED}✗${NC} Failed to install pixi. Please restart your terminal and try again."
        exit 1
    fi
fi

echo ""

# 2. Install git via pixi
if command_exists git; then
    echo -e "${GREEN}✓${NC} Git is already installed ($(git --version))"
else
    echo -e "${YELLOW}→${NC} Installing Git via Pixi..."
    pixi global install git
    
    if command_exists git; then
        echo -e "${GREEN}✓${NC} Git installed successfully"
    else
        echo -e "${RED}✗${NC} Failed to install git"
        exit 1
    fi
fi

echo ""

# 3. Install hugo via pixi
if pixi global list | grep -q "hugo"; then
    echo -e "${GREEN}✓${NC} Hugo is already installed"
else
    echo -e "${YELLOW}→${NC} Installing Hugo via Pixi..."
    pixi global install hugo
    
    if pixi global list | grep -q "hugo"; then
        echo -e "${GREEN}✓${NC} Hugo installed successfully"
    else
        echo -e "${RED}✗${NC} Failed to install hugo"
        exit 1
    fi
fi

echo ""
echo -e "${GREEN}🎉 All tools installed successfully!${NC}"
echo ""
echo "Next steps:"
echo "  1. Run ./create-site.sh to create your Hugo site"
echo "  2. Or run ./full-setup.sh to do everything at once"
