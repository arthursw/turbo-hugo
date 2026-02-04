# Quickstart Guide

Get your Hugo site deployed in minutes! This guide uses the provided scripts for the fastest setup.

## Prerequisites

Before starting, you'll need:

1. **A GitHub account** - [Sign up here](https://github.com/join)
2. **A CloudFlare account** - [Sign up here](https://dash.cloudflare.com/sign-up)

## Quick Start (One Command)

### Linux / macOS

Open Terminal and run:

```bash
curl -fsSL https://raw.githubusercontent.com/yourusername/turbo-hugo/main/scripts/full-setup.sh | bash -s -- -s mysite -t ananke
```

### Windows

Open PowerShell and run:

```powershell
irm -useb https://raw.githubusercontent.com/yourusername/turbo-hugo/main/scripts/full-setup.ps1 | iex
```

> **Note:** The above commands are examples. You'll download the scripts from this repo and run them locally.

---

## Step-by-Step (Recommended for Beginners)

### Step 1: Download the Scripts

Download the `scripts` folder from this repository to your computer.

### Step 2: Run the Full Setup

#### On Linux or macOS:

```bash
cd scripts
./full-setup.sh -s myblog -t ananke
```

#### On Windows (PowerShell):

```powershell
cd scripts
.\full-setup.ps1 -SiteName myblog -Theme ananke
```

**What this does:**
- ✅ Installs Pixi (a package manager)
- ✅ Installs Git and Hugo
- ✅ Creates your site folder
- ✅ Sets up a theme
- ✅ Initializes a Git repository

### Step 3: Push to GitHub

Choose **ONE** of these methods:

#### Option A: GitHub Desktop (Easiest)

1. Open GitHub Desktop
2. Click **File → Add Local Repository**
3. Select your site folder (e.g., `myblog`)
4. Click **Publish repository**
5. Make sure "Keep this code private" is unchecked (unless you want it private)
6. Click **Publish Repository**

#### Option B: VS Code (Web or Desktop)

1. Open your site folder in VS Code
2. Click the Source Control icon (branch icon) in the left sidebar
3. Click **Publish to GitHub**
4. Follow the prompts to authenticate and publish

#### Option C: Command Line

```bash
cd myblog
git remote add origin https://github.com/YOUR_USERNAME/myblog.git
git branch -M main
git push -u origin main
```

### Step 4: Deploy to CloudFlare Pages

1. Go to [CloudFlare Dashboard](https://dash.cloudflare.com/?to=/:account/workers-and-pages)
2. Click **Create application**
3. Scroll down and click **"Get started"** under "Looking to deploy Pages?"
4. Click **Connect to Git**
5. Select **GitHub** and authorize CloudFlare
6. Select your repository (e.g., `myblog`)
7. Click **Begin setup**

**Configure your build:**
- **Project name:** (leave as is or customize)
- **Production branch:** `main`
- **Framework preset:** Select **Hugo**
- Leave other settings as default

8. Click **Save and Deploy**

🎉 Your site will be live in a few minutes! CloudFlare will give you a URL like `myblog.pages.dev`.

---

## Optional: Add a Custom Domain

1. In CloudFlare Pages, go to your site
2. Click **Custom domains**
3. Click **Set up a custom domain**
4. Enter your domain (e.g., `example.com`)
5. Follow the DNS instructions provided

---

## Next Steps

- **Preview locally:** `pixi run hugo server -D` then open http://localhost:1313
- **Add content:** Edit files in the `content/` folder
- **Customize theme:** Edit `hugo.toml` and files in `themes/yourtheme/`

---

## Troubleshooting

| Problem | Solution |
|---------|----------|
| "pixi command not found" | Restart your terminal/PowerShell and try again |
| "Permission denied" on scripts | Run `chmod +x *.sh` before running |
| CloudFlare build fails | Check that Framework preset is set to "Hugo" |
| Site shows 404 | Make sure you have content in your `content/` folder |

---

## Need More Help?

See the [Manual Guide](./manual-guide.md) for detailed explanations of each step.
