# Manual Guide

A comprehensive guide to understanding every step of deploying a Hugo site. No prior knowledge required!

---

## Table of Contents

1. [What is a Static Website?](#what-is-a-static-website)
2. [Understanding the Tools](#understanding-the-tools)
3. [Account Setup](#account-setup)
4. [Installing Tools Manually](#installing-tools-manually)
5. [Creating a Hugo Site Manually](#creating-a-hugo-site-manually)
6. [Understanding Git](#understanding-git)
7. [Git Workflows](#git-workflows)
8. [Deploying to CloudFlare Pages](#deploying-to-cloudflare-pages)
9. [Adding a Custom Domain](#adding-a-custom-domain)

---

## What is a Static Website?

### Static vs Dynamic Websites

**Static Websites:**
- Pre-built HTML files served directly to visitors
- Fast, secure, and simple
- No server-side processing needed
- Perfect for: blogs, portfolios, documentation, landing pages

**Dynamic Websites:**
- Generated on-the-fly when someone visits
- Require a server running code (PHP, Python, Node.js)
- Can interact with databases
- Examples: Facebook, Twitter, online banking

### Why Hugo?

[Hugo](https://gohugo.io/) is a **static site generator**. You write content in Markdown, and Hugo converts it to HTML. It's:
- ⚡ **Blazing fast** - builds sites in milliseconds
- 🎨 **Theme-based** - hundreds of pre-made designs
- 📝 **Markdown-powered** - simple text formatting
- 🔧 **Highly customizable** - full control over output

---

## Understanding the Tools

### Pixi

[Pixi](https://pixi.sh/) is a package manager - think of it as an "app store" for command-line tools. It:
- Installs software without admin privileges
- Keeps tools isolated and organized
- Works the same on Windows, macOS, and Linux

### Git

[Git](https://git-scm.com/) is a **version control system**. It:
- Tracks every change you make to files
- Lets you undo mistakes
- Collaborate with others
- Sync files between your computer and GitHub

### Hugo

[Hugo](https://gohugo.io/) is the static site generator that:
- Converts your content to HTML
- Applies themes
- Builds the final website

---

## Account Setup

### Creating a GitHub Account

1. Go to [github.com/join](https://github.com/join)
2. Enter your email and create a password
3. Choose a username (this will be in your site URL)
4. Verify your account
5. Select the free plan

GitHub stores your website code and tracks all changes.

### Creating a CloudFlare Account

1. Go to [dash.cloudflare.com/sign-up](https://dash.cloudflare.com/sign-up)
2. Enter your email and create a password
3. Verify your email address

CloudFlare hosts your website and makes it available on the internet.

---

## Installing Tools Manually

### Option 1: Using Pixi (Recommended)

Pixi handles everything automatically. See the [Quickstart Guide](./quickstart.md) for the one-liner commands.

### Option 2: Manual Installation

#### Linux (Ubuntu/Debian)

```bash
# Install Git
sudo apt update
sudo apt install git

# Install Hugo
sudo apt install hugo
```

#### macOS

```bash
# Using Homebrew (install from brew.sh if needed)
brew install git
brew install hugo
```

#### Windows

1. **Git:** Download from [git-scm.com](https://git-scm.com/download/win)
2. **Hugo:** Download from [gohugo.io](https://gohugo.io/installation/windows/)

---

## Creating a Hugo Site Manually

If you prefer not to use the scripts, here's what they do:

### 1. Create the Site

```bash
hugo new site myblog
cd myblog
```

This creates a folder structure:
```
myblog/
├── archetypes/      # Templates for new content
├── assets/          # Source files (SCSS, JS)
├── content/         # Your website content
├── data/            # Data files (JSON, etc.)
├── layouts/         # HTML templates
├── static/          # Static files (images, CSS)
└── hugo.toml        # Site configuration
```

### 2. Add a Theme

```bash
hugo new theme mytheme
```

Then activate it in `hugo.toml`:
```toml
theme = 'mytheme'
```

### 3. Create Content

```bash
hugo new content posts/hello.md
```

### 4. Preview Locally

```bash
hugo server -D
```

Open http://localhost:1313 in your browser.

---

## Understanding Git

### What is Version Control?

Imagine writing a document and wanting to:
- See what you changed yesterday
- Undo a mistake from last week
- Work with others without overwriting each other

Git makes this possible.

### Key Git Concepts

| Concept | Explanation |
|---------|-------------|
| **Repository (Repo)** | A folder tracked by Git |
| **Commit** | A snapshot of your files at a point in time |
| **Branch** | A parallel version of your files |
| **Remote** | A copy of your repo on another computer (like GitHub) |
| **Push** | Upload your commits to a remote |
| **Pull** | Download changes from a remote |
| **Clone** | Download a complete copy of a remote repo |

### The .gitignore File

This file tells Git what NOT to track. For Hugo:

```gitignore
# Hugo build output (CloudFlare builds this)
public/
resources/
.hugo_build.lock

# OS files
.DS_Store
Thumbs.db

# Editor files
.vscode/
.idea/
```

We ignore `public/` because it contains the built site - CloudFlare will build this for us.

---

## Git Workflows

### Workflow A: GitHub Desktop

GitHub Desktop provides a visual interface for Git.

#### Initial Setup

1. Download [GitHub Desktop](https://desktop.github.com/)
2. Sign in with your GitHub account
3. Configure your name and email (Settings → Git)

#### Daily Workflow

1. **Make changes** to your files
2. **Open GitHub Desktop** - it shows your changes
3. **Write a summary** of what you changed
4. **Click "Commit to main"** - saves changes locally
5. **Click "Push origin"** - uploads to GitHub

#### Publishing to GitHub

1. File → Add Local Repository
2. Select your site folder
3. Click "Publish repository"
4. Choose public or private
5. Click "Publish Repository"

### Workflow B: VS Code

VS Code has built-in Git support.

#### Initial Setup

1. Open your site folder in VS Code
2. Install the GitHub extension (if not built-in)
3. Sign in to GitHub when prompted

#### Daily Workflow

1. **Make changes** to your files
2. **Click the branch icon** in the left sidebar (Source Control)
3. **See your changes** listed
4. **Hover over "Changes"** and click **+** to stage
5. **Type a message** in the box at the top
6. **Click the checkmark** (Commit)
7. **Click "..." → "Push"** to upload

#### Publishing to GitHub

1. Click the branch icon (Source Control)
2. Click "Publish to GitHub"
3. Follow the authentication prompts
4. Choose public or private
5. Click "Publish"

### Workflow C: Command Line

For those who prefer typing commands.

#### Initial Setup

```bash
# Tell Git who you are
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"
```

#### Daily Workflow

```bash
# See what changed
git status

# Add files to staging
git add filename.md       # Add specific file
git add .                 # Add all changes

# Commit changes
git commit -m "Description of changes"

# Push to GitHub
git push
```

#### Publishing to GitHub

```bash
# Create a new repo on GitHub first (without README)

# Connect your local repo
git remote add origin https://github.com/YOUR_USERNAME/REPO_NAME.git
git branch -M main
git push -u origin main
```

---

## Deploying to CloudFlare Pages

### Why CloudFlare Pages?

- **Free hosting** for static sites
- **Automatic builds** when you push to GitHub
- **Global CDN** - fast loading worldwide
- **Custom domains** - use your own domain name
- **HTTPS** - automatic SSL certificates

### Step-by-Step Deployment

1. **Go to CloudFlare Dashboard**
   - Visit [dash.cloudflare.com](https://dash.cloudflare.com)

2. **Navigate to Pages**
   - Click "Workers & Pages" in the sidebar
   - Or go directly: [dash.cloudflare.com/?to=/:account/workers-and-pages](https://dash.cloudflare.com/?to=/:account/workers-and-pages)

3. **Create a New Project**
   - Click "Create application"
   - Scroll to "Looking to deploy Pages?"
   - Click "Get started"

4. **Connect to Git**
   - Click "Connect to Git"
   - Select "GitHub"
   - Authorize CloudFlare if prompted

5. **Select Repository**
   - Find your site repository
   - Click "Select"
   - Click "Begin setup"

6. **Configure Build Settings**

   | Setting | Value |
   |---------|-------|
   | Project name | (your choice) |
   | Production branch | main |
   | Framework preset | Hugo |
   | Build command | (auto-filled) |
   | Build output directory | (auto-filled) |

7. **Save and Deploy**
   - Click "Save and Deploy"
   - Wait for the build (1-3 minutes)
   - Your site is live! 🎉

### Understanding the Build Process

Every time you push to GitHub:

1. CloudFlare detects the push
2. Downloads your code
3. Runs `hugo` to build the site
4. Deploys the `public/` folder
5. Updates your live site

### Environment Variables

If your build needs special settings:

1. Go to your project in CloudFlare Pages
2. Click "Settings" → "Environment variables"
3. Add variables like:
   - `HUGO_VERSION` = `0.120.0`

---

## Adding a Custom Domain

### Prerequisites

- You own a domain name (purchased from Namecheap, GoDaddy, CloudFlare, etc.)
- Your site is already deployed on CloudFlare Pages

### Setup Steps

1. **Go to Custom Domains**
   - In CloudFlare Pages, select your site
   - Click "Custom domains" tab
   - Click "Set up a custom domain"

2. **Enter Your Domain**
   - Type your domain: `example.com`
   - Click "Continue"

3. **Verify Ownership**
   - CloudFlare will check if the domain is in your account
   - If not, you'll need to add it to CloudFlare first

4. **Configure DNS**

   **Option A: Apex Domain (example.com)**
   - Add a CNAME record:
     - Name: `@`
     - Target: `your-site.pages.dev`
   - Or use CloudFlare's flattening

   **Option B: Subdomain (www.example.com)**
   - Add a CNAME record:
     - Name: `www`
     - Target: `your-site.pages.dev`

5. **Wait for SSL**
   - CloudFlare automatically provisions SSL certificates
   - This can take a few minutes to 24 hours

6. **Test Your Domain**
   - Visit `https://example.com`
   - Should redirect to your CloudFlare Pages site

---

## Advanced Topics

### Hugo Content Format

Content files use **Markdown**:

```markdown
---
title: "My First Post"
date: 2024-01-15T10:00:00Z
draft: false
---

# Hello World

This is my **first** blog post!

- Item 1
- Item 2
- Item 3
```

### Themes

Find themes at [themes.gohugo.io](https://themes.gohugo.io/):

```bash
# Add a theme as a git submodule
git submodule add https://github.com/theNewDynamic/gohugo-theme-ananke.git themes/ananke
```

Then update `hugo.toml`:
```toml
theme = 'ananke'
```

### Preview Drafts

Content marked `draft: true` only shows in development:

```bash
hugo server -D  # Include drafts
```

---

## Resources

- [Hugo Documentation](https://gohugo.io/documentation/)
- [Git Documentation](https://git-scm.com/doc)
- [GitHub Guides](https://guides.github.com/)
- [CloudFlare Pages Docs](https://developers.cloudflare.com/pages/)
- [Markdown Guide](https://www.markdownguide.org/)
