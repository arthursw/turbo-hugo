# 🚀 Turbo-Hugo

Deploy your [Hugo](https://gohugo.io/) static website with [GitHub](https://github.com) and [CloudFlare Pages](https://pages.cloudflare.com/) — **no coding experience required!**

> **Perfect for:** Bloggers, writers, small business owners, and anyone who wants a fast, free website without learning complex tools.

---

## 📖 Table of Contents

- [Quick Start](#quick-start)
- [What's Included?](#whats-included)
- [How It Works](#how-it-works)
- [Requirements](#requirements)
- [Documentation](#documentation)
- [Web Command Generator](#web-command-generator)
- [File Structure](#file-structure)
- [Contributing](#contributing)

---

## ⚡ Quick Start

### Option 1: Web Generator (Recommended)

Visit the [Command Generator](web/index.html) to get your custom commands:

1. Enter your site name and theme
2. Select your operating system
3. Choose your preferred workflow
4. Copy and run the generated commands!

### Option 2: One-Liner Setup

**Linux / macOS:**
```bash
./scripts/full-setup.sh -s myblog -t ananke
```

**Windows (PowerShell):**
```powershell
.\scripts\full-setup.ps1 -SiteName myblog -Theme ananke
```

### Option 3: Step by Step

```bash
# 1. Install tools (pixi, git, hugo)
./scripts/install-tools.sh

# 2. Create your site
./scripts/create-site.sh -s myblog -t ananke

# 3. Push to GitHub (use GitHub Desktop, VS Code, or git commands)

# 4. Deploy to CloudFlare Pages
```

---

## 📦 What's Included?

| Component | Description |
|-----------|-------------|
| **Install Scripts** | Automated installers for Linux, macOS, and Windows |
| **Site Creator** | Sets up Hugo site with theme, git, and `.gitignore` |
| **Full Setup** | Combines installation and site creation in one command |
| **Documentation** | Beginner-friendly guides with explanations |
| **Web Generator** | Interactive tool to generate custom commands |

### Scripts

| Script | Linux/macOS | Windows | Purpose |
|--------|-------------|---------|---------|
| Install Tools | `install-tools.sh` | `install-tools.ps1` | Installs pixi, git, and hugo |
| Create Site | `create-site.sh` | `create-site.ps1` | Creates Hugo site with theme |
| Full Setup | `full-setup.sh` | `full-setup.ps1` | Does everything at once |

---

## 🔧 How It Works

```
┌─────────────────┐     ┌─────────────┐     ┌─────────────────┐
│  Your Computer  │────▶│    GitHub   │────▶│ CloudFlare Pages│
│                 │     │             │     │                 │
│ • Hugo builds   │     │ • Stores    │     │ • Auto-builds   │
│   your site     │     │   your code │     │   on every push │
│ • Git tracks    │     │ • Version   │     │ • Global CDN    │
│   changes       │     │   history   │     │ • Free hosting  │
└─────────────────┘     └─────────────┘     └─────────────────┘
```

### The Workflow

1. **Create** your site locally with Hugo
2. **Track** changes with Git
3. **Push** to GitHub for backup and sharing
4. **Deploy** automatically to CloudFlare Pages

---

## ✅ Requirements

Before starting, you'll need:

- **A computer** running Linux, macOS, or Windows
- **Internet connection**
- **GitHub account** ([Sign up free](https://github.com/join))
- **CloudFlare account** ([Sign up free](https://dash.cloudflare.com/sign-up))

**Optional (but recommended):**
- [GitHub Desktop](https://desktop.github.com/) - Easiest way to use Git
- [VS Code](https://code.visualstudio.com/) - For editing your site locally
  - Or use **VS Code for Web** (free, no installation) by pressing `.` on your GitHub repo

---

## 📚 Documentation

We provide two guides depending on your experience level:

### [📖 Quickstart Guide](docs/quickstart.md)

Copy-paste commands to get running fast. No explanations, just results.

**Choose this if:**
- You want to deploy quickly
- You don't care how it works (yet)
- You prefer learning by doing

### [📘 Manual Guide](docs/manual-guide.md)

Detailed explanations of every concept and step.

**Choose this if:**
- You're new to web development
- You want to understand how things work
- You prefer doing things manually
- You might troubleshoot issues

**Topics covered:**
- Static vs dynamic websites
- How Hugo works
- Git fundamentals (add, commit, push, pull)
- Multiple Git workflows (Desktop, VS Code, CLI)
- CloudFlare Pages deployment
- Custom domain setup

---

## 🌐 Web Command Generator

The [web command generator](web/index.html) is an interactive tool that:

- 🎯 Generates commands tailored to your choices
- 🖥️ Supports Linux, macOS, and Windows
- 📋 One-click copy for all commands
- 📚 Embeds documentation using [Markdown-Tag](https://github.com/MarketingPipeline/Markdown-Tag)

### Features

| Feature | Description |
|---------|-------------|
| Platform Selection | Choose Linux, macOS, or Windows |
| Git Method | GitHub Desktop, VS Code, or Command Line |
| VS Code Option | Install locally or use web version |
| Live Preview | Commands update as you type |
| Copy to Clipboard | One-click copying |
| Embedded Docs | Read guides without leaving the page |

### Using Markdown-Tag

The web interface uses the [Markdown-Tag](https://github.com/MarketingPipeline/Markdown-Tag) library to render the documentation directly in the browser:

```html
<md src="../docs/quickstart.md"></md>
```

This means the documentation is:
- ✅ Written once in Markdown
- ✅ Rendered beautifully on the web
- ✅ Always in sync with the repo

---

## 📁 File Structure

```
turbo-hugo/
├── README.md                 # This file
├── scripts/
│   ├── install-tools.sh      # Linux/macOS tool installer
│   ├── install-tools.ps1     # Windows tool installer
│   ├── create-site.sh        # Linux/macOS site creator
│   ├── create-site.ps1       # Windows site creator
│   ├── full-setup.sh         # Linux/macOS complete setup
│   └── full-setup.ps1        # Windows complete setup
├── docs/
│   ├── quickstart.md         # Quick copy-paste guide
│   └── manual-guide.md       # Detailed explanations
└── web/
    ├── index.html            # Command generator webpage
    ├── style.css             # Styles
    └── app.js                # Interactive logic
```

---

## 🛠️ Troubleshooting

### Common Issues

| Problem | Solution |
|---------|----------|
| "pixi command not found" | Close and reopen your terminal, then try again |
| "Permission denied" on scripts | Run `chmod +x scripts/*.sh` first |
| CloudFlare build fails | Check Framework preset is set to "Hugo" |
| Site shows 404 | Add some content to your `content/` folder |
| Theme not loading | Check `hugo.toml` has correct theme name |

### Getting Help

1. Check the [Manual Guide](docs/manual-guide.md) troubleshooting section
2. Search [Hugo Docs](https://gohugo.io/documentation/)
3. Search [CloudFlare Pages Docs](https://developers.cloudflare.com/pages/)
4. Open an issue in this repository

---

## 🤝 Contributing

Contributions are welcome! Here's how you can help:

- 🐛 **Bug reports** - Found an issue? Let us know!
- 💡 **Feature ideas** - Have a suggestion? Open an issue!
- 📝 **Documentation** - Spotted a typo or unclear explanation?
- 🌐 **Translations** - Help translate the guides

### Development Setup

```bash
# Clone the repository
git clone https://github.com/yourusername/turbo-hugo.git
cd turbo-hugo

# Make your changes
# ...

# Test the scripts locally
./scripts/install-tools.sh
./scripts/create-site.sh -s test -t ananke
```

---

## 📝 License

This project is released under the MIT License. Feel free to use, modify, and distribute!

---

## 🙏 Credits

- [Hugo](https://gohugo.io/) - The world's fastest framework for building websites
- [Pixi](https://pixi.sh/) - Package management made easy
- [CloudFlare Pages](https://pages.cloudflare.com/) - Fast, secure static site hosting
- [GitHub](https://github.com) - Where the world builds software
- [Markdown-Tag](https://github.com/MarketingPipeline/Markdown-Tag) - Markdown rendering in HTML

---

## 🎉 Get Started Now!

1. **Create accounts**: [GitHub](https://github.com/join) + [CloudFlare](https://dash.cloudflare.com/sign-up)
2. **Download** this repository
3. **Run** the full setup script
4. **Deploy** your site!

```bash
./scripts/full-setup.sh -s myawesomeblog -t ananke
```

**Happy building! 🚀**
