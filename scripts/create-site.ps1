# =============================================================================
# Turbo-Hugo Create Site Script (Windows)
# =============================================================================
# This script creates a new Hugo site with a theme, initializes git,
# and creates a proper .gitignore file.
# =============================================================================

$ErrorActionPreference = "Stop"

# Get parameters
param(
    [Parameter(Mandatory=$true)]
    [string]$SiteName,
    
    [Parameter(Mandatory=$true)]
    [string]$Theme
)

# Check if directory already exists
if (Test-Path $SiteName) {
    Write-Host "Error: Directory '$SiteName' already exists." -ForegroundColor Red
    exit 1
}

Write-Host "🚀 Turbo-Hugo: Creating site '$SiteName' with theme '$Theme'..." -ForegroundColor Cyan
Write-Host ""

# 1. Create new Hugo site
Write-Host "→ Creating Hugo site..." -ForegroundColor Yellow
pixi run hugo new site $SiteName
Set-Location $SiteName
Write-Host "✓ Site created" -ForegroundColor Green
Write-Host ""

# 2. Create theme
Write-Host "→ Creating theme '$Theme'..." -ForegroundColor Yellow
pixi run hugo new theme $Theme
Add-Content -Path "hugo.toml" -Value "theme = '$Theme'"
Write-Host "✓ Theme created and configured" -ForegroundColor Green
Write-Host ""

# 3. Initialize git
Write-Host "→ Initializing git repository..." -ForegroundColor Yellow
pixi run git init
Write-Host "✓ Git repository initialized" -ForegroundColor Green
Write-Host ""

# 4. Create .gitignore
Write-Host "→ Creating .gitignore..." -ForegroundColor Yellow
$gitignoreContent = @"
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
"@
Set-Content -Path ".gitignore" -Value $gitignoreContent
Write-Host "✓ .gitignore created" -ForegroundColor Green
Write-Host ""

# 5. Initial commit
Write-Host "→ Creating initial commit..." -ForegroundColor Yellow
pixi run git add .
pixi run git commit -m "Initial commit"
Write-Host "✓ Initial commit created" -ForegroundColor Green
Write-Host ""

# Success message
Write-Host "🎉 Site '$SiteName' created successfully!" -ForegroundColor Green
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Cyan
Write-Host "  cd $SiteName" -ForegroundColor Yellow -NoNewline; Write-Host " to enter your site directory"
Write-Host ""
Write-Host "To preview your site locally:" -ForegroundColor Cyan
Write-Host "  pixi run hugo server -D" -ForegroundColor Yellow
Write-Host ""
Write-Host "To deploy to CloudFlare:" -ForegroundColor Cyan
Write-Host "  1. Push this repository to GitHub"
Write-Host "  2. Connect your GitHub repo to CloudFlare Pages"
Write-Host ""
Write-Host "💡 Tip: Use GitHub Desktop or VS Code to push your repo to GitHub"
