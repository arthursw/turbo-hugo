#!/bin/bash
# =============================================================================
# Turbo-Hugo Full Setup Script (Linux/macOS)
# =============================================================================
# This script installs all tools (pixi, git, hugo) AND creates your Hugo site.
# Run this in the folder where you want to work on your Hugo site.
# =============================================================================

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Default values
SITENAME=""
THEME=""

# Function to display usage
usage() {
    echo "Usage: $0 -s <sitename> -t <theme>"
    echo ""
    echo "Options:"
    echo "  -s    Site name (required)"
    echo "  -t    Theme name (required)"
    echo ""
    echo "Example:"
    echo "  $0 -s myblog -t ananke"
    exit 1
}

# Parse arguments
while getopts "s:t:h" opt; do
    case $opt in
        s) SITENAME="$OPTARG" ;;
        t) THEME="$OPTARG" ;;
        h) usage ;;
        *) usage ;;
    esac
done

# Validate arguments
if [ -z "$SITENAME" ] || [ -z "$THEME" ]; then
    echo -e "${RED}Error: Both site name and theme are required.${NC}"
    usage
fi

# Get script directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "🚀 Turbo-Hugo: Full Setup Starting..."
echo ""
echo "This will:"
echo "  1. Install Pixi (package manager)"
echo "  2. Install Git and Hugo"
echo "  3. Create your site '$SITENAME' with theme '$THEME'"
echo ""

# Step 1: Install tools
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${BLUE}  STEP 1: Installing Tools${NC}"
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
bash "$SCRIPT_DIR/install-tools.sh"

echo ""

# Step 2: Create site
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${BLUE}  STEP 2: Creating Site${NC}"
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
bash "$SCRIPT_DIR/create-site.sh" -s "$SITENAME" -t "$THEME"

echo ""
echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${GREEN}  🎉 FULL SETUP COMPLETE!${NC}"
echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""
echo -e "${BLUE}Your site is ready at:${NC} ./$SITENAME"
echo ""
echo -e "${BLUE}Quick commands:${NC}"
echo "  ${YELLOW}cd $SITENAME${NC}              # Enter your site folder"
echo "  ${YELLOW}pixi run hugo server -D${NC}   # Preview locally"
echo ""
echo -e "${BLUE}Next: Push to GitHub and deploy to CloudFlare Pages${NC}"
