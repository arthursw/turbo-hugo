# =============================================================================
# Turbo-Hugo Install Tools Script (Windows)
# =============================================================================
# This script installs pixi, then uses pixi to install git and hugo.
# Run this in PowerShell in the folder where you want to work on your Hugo site.
# =============================================================================

$ErrorActionPreference = "Stop"

Write-Host "🚀 Turbo-Hugo: Installing tools..." -ForegroundColor Cyan
Write-Host ""

# Helper function to check if command exists
function Test-CommandExists {
    param([string]$Command)
    return [bool](Get-Command -Name $Command -ErrorAction SilentlyContinue)
}

# 1. Install pixi if not already installed
if (Test-CommandExists "pixi") {
    Write-Host "✓ Pixi is already installed ($(pixi --version))" -ForegroundColor Green
} else {
    Write-Host "→ Installing Pixi..." -ForegroundColor Yellow
    powershell -ExecutionPolicy Bypass -c "irm -useb https://pixi.sh/install.ps1 | iex"
    
    # Refresh PATH for current session
    $env:Path = [System.Environment]::GetEnvironmentVariable("Path", "User") + ";" + [System.Environment]::GetEnvironmentVariable("Path", "Machine")
    
    if (Test-CommandExists "pixi") {
        Write-Host "✓ Pixi installed successfully ($(pixi --version))" -ForegroundColor Green
    } else {
        Write-Host "✗ Failed to install pixi. Please restart PowerShell and try again." -ForegroundColor Red
        exit 1
    }
}

Write-Host ""

# 2. Install git via pixi
if (Test-CommandExists "git") {
    Write-Host "✓ Git is already installed ($(git --version))" -ForegroundColor Green
} else {
    Write-Host "→ Installing Git via Pixi..." -ForegroundColor Yellow
    pixi global install git
    
    if (Test-CommandExists "git") {
        Write-Host "✓ Git installed successfully" -ForegroundColor Green
    } else {
        Write-Host "✗ Failed to install git" -ForegroundColor Red
        exit 1
    }
}

Write-Host ""

# 3. Install hugo via pixi
$hugoInstalled = pixi global list 2>$null | Select-String "hugo"
if ($hugoInstalled) {
    Write-Host "✓ Hugo is already installed" -ForegroundColor Green
} else {
    Write-Host "→ Installing Hugo via Pixi..." -ForegroundColor Yellow
    pixi global install hugo
    
    $hugoInstalled = pixi global list 2>$null | Select-String "hugo"
    if ($hugoInstalled) {
        Write-Host "✓ Hugo installed successfully" -ForegroundColor Green
    } else {
        Write-Host "✗ Failed to install hugo" -ForegroundColor Red
        exit 1
    }
}

Write-Host ""
Write-Host "🎉 All tools installed successfully!" -ForegroundColor Green
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Cyan
Write-Host "  1. Run .\create-site.ps1 to create your Hugo site"
Write-Host "  2. Or run .\full-setup.ps1 to do everything at once"
