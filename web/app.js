// Turbo-Hugo Command Generator

let currentPlatform = 'linux';

// Initialize
document.addEventListener('DOMContentLoaded', () => {
    // Set up input listeners
    document.getElementById('sitename').addEventListener('input', updateCommands);
    document.getElementById('theme').addEventListener('input', updateCommands);
    
    // Set up radio listeners
    document.querySelectorAll('input[name="git-method"]').forEach(radio => {
        radio.addEventListener('change', updateCommands);
    });
    
    // Set up checkbox listener
    document.getElementById('vscode-local').addEventListener('change', updateCommands);
    
    // Initial update
    updateCommands();
});

function selectPlatform(platform) {
    currentPlatform = platform;
    
    // Update button styles
    document.querySelectorAll('.platform-btn').forEach(btn => {
        btn.classList.remove('active');
        if (btn.dataset.platform === platform) {
            btn.classList.add('active');
        }
    });
    
    updateCommands();
}

function showTab(tabName) {
    // Update tab buttons
    document.querySelectorAll('.tab-btn').forEach(btn => {
        btn.classList.remove('active');
    });
    event.target.classList.add('active');
    
    // Update tab panels
    document.querySelectorAll('.tab-panel').forEach(panel => {
        panel.classList.remove('active');
    });
    document.getElementById(tabName).classList.add('active');
}

function updateCommands() {
    const sitename = document.getElementById('sitename').value || 'myblog';
    const theme = document.getElementById('theme').value || 'ananke';
    const gitMethod = document.querySelector('input[name="git-method"]:checked').value;
    const vscodeLocal = document.getElementById('vscode-local').checked;
    
    const isWindows = currentPlatform === 'windows';
    const scriptExt = isWindows ? 'ps1' : 'sh';
    const scriptPrefix = isWindows ? '.\\' : './';
    const commentChar = isWindows ? '#' : '#';
    const pixiPrefix = isWindows ? 'pixi' : 'pixi';
    
    // Generate Full Setup Command
    let fullCommand = '';
    if (isWindows) {
        fullCommand = `${scriptPrefix}full-setup.ps1 -SiteName ${sitename} -Theme ${theme}`;
    } else {
        fullCommand = `${scriptPrefix}full-setup.sh -s ${sitename} -t ${theme}`;
    }
    
    // Generate Install Command
    const installCommand = `${scriptPrefix}install-tools.${scriptExt}`;
    
    // Generate Create Site Command
    let createCommand = '';
    if (isWindows) {
        createCommand = `${scriptPrefix}create-site.ps1 -SiteName ${sitename} -Theme ${theme}`;
    } else {
        createCommand = `${scriptPrefix}create-site.sh -s ${sitename} -t ${theme}`;
    }
    
    // Update display
    document.getElementById('full-command').textContent = fullCommand;
    document.getElementById('install-command').textContent = installCommand;
    document.getElementById('create-command').textContent = createCommand;
    
    // Generate Next Steps
    const nextSteps = generateNextSteps(sitename, gitMethod, vscodeLocal, isWindows);
    document.getElementById('next-steps-content').innerHTML = nextSteps;
}

function generateNextSteps(sitename, gitMethod, vscodeLocal, isWindows) {
    const cdCmd = isWindows ? `cd ${sitename}` : `cd ${sitename}`;
    const serverCmd = 'pixi run hugo server -D';
    const vscodeInstallLink = isWindows 
        ? 'https://code.visualstudio.com/docs/setup/windows'
        : currentPlatform === 'macos'
            ? 'https://code.visualstudio.com/docs/setup/mac'
            : 'https://code.visualstudio.com/docs/setup/linux';
    
    let steps = '<ol>';
    
    // VS Code installation step
    if (vscodeLocal) {
        steps += `<li><strong>Install VS Code:</strong> <a href="${vscodeInstallLink}" target="_blank">Download here</a>, then open your <code>${sitename}</code> folder.</li>`;
    } else {
        steps += `<li><strong>Use VS Code Web:</strong> After pushing to GitHub, press <code>.</code> on your repo page to open VS Code in the browser.</li>`;
    }
    
    // Git workflow steps
    switch (gitMethod) {
        case 'desktop':
            steps += `
                <li><strong>Push to GitHub with GitHub Desktop:</strong>
                    <ul>
                        <li>Open GitHub Desktop</li>
                        <li>File → Add Local Repository → Select <code>${sitename}</code> folder</li>
                        <li>Click "Publish repository"</li>
                        <li>Make it public and click "Publish Repository"</li>
                    </ul>
                </li>`;
            break;
        case 'vscode':
            steps += `
                <li><strong>Push to GitHub with VS Code:</strong>
                    <ul>
                        <li>Open the <code>${sitename}</code> folder in VS Code</li>
                        <li>Click the Source Control icon (branch icon) in the left sidebar</li>
                        <li>Click "Publish to GitHub"</li>
                        <li>Follow the prompts to sign in and publish</li>
                    </ul>
                </li>`;
            break;
        case 'cli':
            const remoteUrl = `https://github.com/YOUR_USERNAME/${sitename}`;
            steps += `
                <li><strong>Push to GitHub via command line:</strong>
                    <ul>
                        <li>Create a new repository on GitHub (without README)</li>
                        <li>Run these commands:
                            <pre><code>${cdCmd}
git remote add origin ${remoteUrl}.git
git branch -M main
git push -u origin main</code></pre>
                        </li>
                    </ul>
                </li>`;
            break;
    }
    
    // Deploy to CloudFlare
    steps += `
        <li><strong>Deploy to CloudFlare Pages:</strong>
            <ul>
                <li>Go to <a href="https://dash.cloudflare.com/?to=/:account/workers-and-pages" target="_blank">CloudFlare Dashboard</a></li>
                <li>Click "Create application" → "Get started" under Pages</li>
                <li>Connect to GitHub and select your <code>${sitename}</code> repository</li>
                <li>Set Framework preset to <strong>Hugo</strong></li>
                <li>Click "Save and Deploy"</li>
            </ul>
        </li>`;
    
    steps += '</ol>';
    
    // Preview commands
    steps += `
        <h4>💡 Quick Tips</h4>
        <p>Preview locally before pushing:</p>
        <pre><code>${cdCmd}
${serverCmd}</code></pre>
        <p>Then open <a href="http://localhost:1313" target="_blank">http://localhost:1313</a></p>
    `;
    
    return steps;
}

function copyCommand(elementId) {
    const element = document.getElementById(elementId);
    const text = element.textContent;
    
    navigator.clipboard.writeText(text).then(() => {
        showToast('Copied to clipboard!');
    }).catch(err => {
        // Fallback for older browsers
        const textArea = document.createElement('textarea');
        textArea.value = text;
        document.body.appendChild(textArea);
        textArea.select();
        document.execCommand('copy');
        document.body.removeChild(textArea);
        showToast('Copied to clipboard!');
    });
}

function showToast(message) {
    const toast = document.getElementById('toast');
    toast.textContent = message;
    toast.classList.add('show');
    
    setTimeout(() => {
        toast.classList.remove('show');
    }, 2000);
}
