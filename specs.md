# Quickstart

The goal of the turbo-hugo repository is to explain how to deploy an Hugo website with Github and CloudFlare for those who have no knowledge of software development.

The repo will provide instructions and startup scripts.

One quickstart guide which just explains the most simple commands to start, which will use the repo startup scripts.

One manual guide which explains how to setup things manually.

One script which uses pixi to install git, and hugo in the given folder path.

One script which creates a hugo site from the given site name and hugo theme.

One script which does both things.

One webpage with inputs to generates the command line to enter in your terminal/powershell to use those scripts.

The repo must be for linux, mac and windows (powershell).

The user can choose to use Github Desktop or not, but the advice will be to use it.
The user can choose to install VS Code to work locally, but the siple solution is to use VS Code web on Github.

The quickstart does not go into the details, but the advanced / manual guide explains everything (even what is a static site vs dynamic site, how to git pull / push, with command line, vscode source control, or github desktop) ; but mainly by pointing to existing doc (like Github).

Create a Github account, create a CloudFlare account. 

Install pixi, hugo, and git

```
curl -fsSL https://pixi.sh/install.sh | sh
powershell -ExecutionPolicy Bypass -c "irm -useb https://pixi.sh/install.ps1 | iex"

pixi run hugo new site {sitename}
cd {sitename}
pixi run hugo new theme {theme}
echo "theme = '{theme}'" >> hugo.toml

pixi run git init

# create .gitignore and ignore the public/ folder (it will be built on Cloudflare) and any other file which should not be versioned


pixi run git add . 
pixi run git commit -m "Init commit"

```

Explain the steps to do in Github Destop or git or vs code.


Once the repo is pushed on Github:

https://dash.cloudflare.com/?to=/:account/workers-and-pages
Click to Create application > at the botton "Looking to deploy Pages? [Get started](click here)" 

Import an existing Git repository [Get started]

Github > add account or choose account > select the site repository > Begin setup

Let default

Framework preset > Hugo

Save and Deploy

To add a domain name:
Add Custom Domain > Set up a custom domain > etc.