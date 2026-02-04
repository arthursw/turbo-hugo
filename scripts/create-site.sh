#!/bin/bash
# =============================================================================
# Turbo-Hugo Create Site Script (Linux/macOS)
# =============================================================================
# This script creates a new Hugo site with a theme, initializes git,
# and creates a proper .gitignore file.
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

# Check if directory already exists
if [ -d "$SITENAME" ]; then
    echo -e "${RED}Error: Directory '$SITENAME' already exists.${NC}"
    exit 1
fi

echo "🚀 Turbo-Hugo: Creating site '$SITENAME' with theme '$THEME'..."
echo ""

# 1. Create new Hugo site
echo -e "${YELLOW}→${NC} Creating Hugo site..."
pixi run hugo new site "$SITENAME"
cd "$SITENAME"
echo -e "${GREEN}✓${NC} Site created"
echo ""

# 2. Create theme
echo -e "${YELLOW}→${NC} Creating theme '$THEME'..."
pixi run hugo new theme "$THEME"
echo "theme = '$THEME'" >> hugo.toml
echo -e "${GREEN}✓${NC} Theme created and configured"
echo ""

# 3. Initialize git
echo -e "${YELLOW}→${NC} Initializing git repository..."
pixi run git init
echo -e "${GREEN}✓${NC} Git repository initialized"
echo ""

# 4. Create .gitignore
echo -e "${YELLOW}→${NC} Creating .gitignore..."
cat > .gitignore << 'EOF'
# Hugo build output
public/
resources/
.hugo_build.lock

# OS files
.DS_Store
Thumbs.db

# Editor files
.vscode/
.idea/
*.swp
*.swo
*~
EOF
echo -e "${GREEN}✓${NC} .gitignore created"
echo ""

# 5. Initial commit
echo -e "${YELLOW}→${NC} Creating initial commit..."
pixi run git add .
pixi run git commit -m "Initial commit"
echo -e "${GREEN}✓${NC} Initial commit created"
echo ""

# Success message
echo -e "${GREEN}🎉 Site '$SITENAME' created successfully!${NC}"
echo ""
echo -e "${BLUE}Next steps:${NC}"
echo "  1. ${YELLOW}cd $SITENAME${NC} to enter your site directory"
echo "  2. Start editing your content!"
echo ""
echo -e "${BLUE}To preview your site locally:${NC}"
echo "  ${YELLOW}pixi run hugo server -D${NC}"
echo ""
echo -e "${BLUE}To deploy to CloudFlare:${NC}"
echo "  1. Push this repository to GitHub"
echo "  2. Connect your GitHub repo to CloudFlare Pages"
echo ""
echo "💡 Tip: Use GitHub Desktop or VS Code to push your repo to GitHub"
