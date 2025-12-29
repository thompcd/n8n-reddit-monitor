#!/bin/bash

# GitHub Repository Setup Script
# This script will create and push your n8n-reddit-monitor repository

echo "╔════════════════════════════════════════════════════════════════╗"
echo "║                                                                ║"
echo "║     n8n Reddit Monitor - GitHub Repository Setup              ║"
echo "║                                                                ║"
echo "╚════════════════════════════════════════════════════════════════╝"
echo ""

# Check if gh CLI is installed
if command -v gh &> /dev/null; then
    echo "✓ GitHub CLI (gh) is installed"
    USE_GH=true
else
    echo "⚠ GitHub CLI (gh) not found - will use manual setup"
    USE_GH=false
fi

# Check if git is installed
if ! command -v git &> /dev/null; then
    echo "❌ Git is not installed. Please install Git first:"
    echo "   https://git-scm.com/downloads"
    exit 1
fi

echo ""
echo "Repository Details:"
echo "  Name: n8n-reddit-monitor"
echo "  Description: Automated workflow that monitors Reddit for manufacturing software opportunities"
echo "  License: MIT"
echo ""

# Get GitHub username
echo "Enter your GitHub username:"
read GITHUB_USER

if [ -z "$GITHUB_USER" ]; then
    echo "❌ GitHub username is required"
    exit 1
fi

echo ""
echo "Creating local repository..."

# Create temporary directory
REPO_DIR="/tmp/n8n-reddit-monitor"
rm -rf "$REPO_DIR"
mkdir -p "$REPO_DIR"

# Copy files
echo "Copying files..."
cp /mnt/user-data/outputs/START-HERE.md "$REPO_DIR/"
cp /mnt/user-data/outputs/README.md "$REPO_DIR/"
cp /mnt/user-data/outputs/QUICKSTART.md "$REPO_DIR/"
cp /mnt/user-data/outputs/FILE-MANIFEST.md "$REPO_DIR/"
cp /mnt/user-data/outputs/setup-n8n-credentials.sh "$REPO_DIR/"
cp /mnt/user-data/outputs/manufacturing-workflow-mcp.json "$REPO_DIR/"
cp /mnt/user-data/outputs/.gitignore "$REPO_DIR/"

# Make script executable
chmod +x "$REPO_DIR/setup-n8n-credentials.sh"

# Create LICENSE file
cat > "$REPO_DIR/LICENSE" << 'EOF'
MIT License

Copyright (c) 2024 Tulsa Software

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
EOF

cd "$REPO_DIR"

# Initialize git
echo ""
echo "Initializing Git repository..."
git init
git add .
git commit -m "Initial commit: n8n Reddit manufacturing opportunity monitor

- Automated Reddit monitoring workflow
- AI-powered opportunity analysis with Claude
- Google Sheets logging
- Slack approval workflow
- POC generation
- Complete documentation and setup scripts"

echo ""
echo "✓ Local repository created at: $REPO_DIR"
echo ""

# Create repo on GitHub
if [ "$USE_GH" = true ]; then
    echo "═══════════════════════════════════════════════════════════════"
    echo "Creating repository on GitHub..."
    echo "═══════════════════════════════════════════════════════════════"
    echo ""
    
    gh repo create n8n-reddit-monitor \
        --public \
        --description "Automated workflow that monitors Reddit for manufacturing software opportunities and generates POC plans with AI" \
        --source=. \
        --push
    
    if [ $? -eq 0 ]; then
        echo ""
        echo "✅ SUCCESS! Repository created and pushed to GitHub"
        echo ""
        echo "🌐 View your repository at:"
        echo "   https://github.com/$GITHUB_USER/n8n-reddit-monitor"
        echo ""
        echo "📋 Next steps:"
        echo "   1. Visit the repository URL above"
        echo "   2. Add topics/tags (n8n, automation, reddit, ai, claude)"
        echo "   3. Star the repo ⭐"
        echo "   4. Share it with the community!"
    else
        echo "❌ Failed to create repository with gh CLI"
        echo "   Falling back to manual instructions..."
        USE_GH=false
    fi
fi

if [ "$USE_GH" = false ]; then
    echo "═══════════════════════════════════════════════════════════════"
    echo "Manual Setup Instructions"
    echo "═══════════════════════════════════════════════════════════════"
    echo ""
    echo "1. Create the repository on GitHub:"
    echo "   • Go to: https://github.com/new"
    echo "   • Repository name: n8n-reddit-monitor"
    echo "   • Description: Automated workflow that monitors Reddit for manufacturing software opportunities and generates POC plans with AI"
    echo "   • Make it Public"
    echo "   • Do NOT initialize with README (we already have one)"
    echo "   • Click 'Create repository'"
    echo ""
    echo "2. Push your local repository:"
    echo "   cd $REPO_DIR"
    echo "   git remote add origin https://github.com/$GITHUB_USER/n8n-reddit-monitor.git"
    echo "   git branch -M main"
    echo "   git push -u origin main"
    echo ""
    echo "3. Add topics to your repository:"
    echo "   • Go to your repo on GitHub"
    echo "   • Click the gear icon next to 'About'"
    echo "   • Add topics: n8n, automation, reddit, ai, claude, manufacturing, workflow"
    echo ""
    echo "Repository location: $REPO_DIR"
fi

echo ""
echo "═══════════════════════════════════════════════════════════════"
echo "Files included in repository:"
echo "═══════════════════════════════════════════════════════════════"
ls -lh "$REPO_DIR" | awk '{if(NR>1) print "  " $9 " (" $5 ")"}'

echo ""
echo "🎉 Repository is ready to share!"
echo ""
