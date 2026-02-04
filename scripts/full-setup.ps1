# =============================================================================
# Turbo-Hugo Full Setup Script (Windows)
# =============================================================================
# This script installs all tools (pixi, git, hugo) AND creates your Hugo site.
# Run this in PowerShell in the folder where you want to work on your Hugo site.
# =============================================================================

$ErrorActionPreference = "Stop"

# Get parameters
param(
    [Parameter(Mandatory=$true)]
    [string]$SiteName,
    
    [Parameter(Mandatory=$true)]
    [string]$Theme
)

# Get script directory
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path

Write-Host "🚀 Turbo-Hugo: Full Setup Starting..." -ForegroundColor Cyan
Write-Host ""
Write-Host "This will:" -ForegroundColor White
Write-Host "  1. Install Pixi (package manager)"
Write-Host "  2. Install Git and Hugo"
Write-Host "  3. Create your site '$SiteName' with theme '$Theme'"
Write-Host ""

# Step 1: Install tools
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Blue
Write-Host "  STEP 1: Installing Tools" -ForegroundColor Blue
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Blue
& "$scriptDir\install-tools.ps1"

Write-Host ""

# Step 2: Create site
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Blue
Write-Host "  STEP 2: Creating Site" -ForegroundColor Blue
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Blue
& "$scriptDir\create-site.ps1" -SiteName $SiteName -Theme $Theme

Write-Host ""
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Green
Write-Host "  🎉 FULL SETUP COMPLETE!" -ForegroundColor Green
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Green
Write-Host ""
Write-Host "Your site is ready at: ".NoNewline; Write-Host ".\$SiteName" -ForegroundColor Yellow
Write-Host ""
Write-Host "Quick commands:" -ForegroundColor Cyan
Write-Host "  cd $SiteName".PadRight(25) -ForegroundColor Yellow -NoNewline; Write-Host "# Enter your site folder"
Write-Host "  pixi run hugo server -D".PadRight(25) -ForegroundColor Yellow -NoNewline; Write-Host "# Preview locally"
Write-Host ""
Write-Host "Next: Push to GitHub and deploy to CloudFlare Pages" -ForegroundColor Cyan
