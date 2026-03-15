#!/bin/bash
# Install Claude Code configs from this repo to a new machine
# Run this after cloning the repo

set -e
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "Installing Claude Code configs..."
echo ""

# Check if Claude Code directories exist
mkdir -p ~/.claude/skills/video-research/scripts
mkdir -p ~/.claude/plugins
mkdir -p ~/.config/yt-dlp

# Settings
if [ -f "$SCRIPT_DIR/configs/settings.template.json" ]; then
    if [ -f ~/.claude/settings.json ]; then
        echo "⚠ ~/.claude/settings.json already exists"
        read -p "  Overwrite? (y/N) " -n 1 -r
        echo
        if [[ ! $REPLY =~ ^[Yy]$ ]]; then
            echo "  Skipped settings.json"
        else
            cp "$SCRIPT_DIR/configs/settings.template.json" ~/.claude/settings.json
            echo "✓ settings.json installed (remember to update YOUR_TOKEN_HERE)"
        fi
    else
        cp "$SCRIPT_DIR/configs/settings.template.json" ~/.claude/settings.json
        echo "✓ settings.json installed (remember to update YOUR_TOKEN_HERE)"
    fi
fi

# Plugin configs (informational only - plugins reinstall themselves)
echo ""
echo "ℹ Plugins to install manually:"
if [ -f "$SCRIPT_DIR/configs/installed_plugins.json" ]; then
    grep -o '"[^"]*@[^"]*"' "$SCRIPT_DIR/configs/installed_plugins.json" | tr -d '"' | while read plugin; do
        echo "  claude plugin install $plugin"
    done
fi

# Custom skills
echo ""
if [ -d "$SCRIPT_DIR/skills/video-research" ]; then
    cp -r "$SCRIPT_DIR/skills/video-research/"* ~/.claude/skills/video-research/
    echo "✓ skills/video-research installed"
fi

# MCP servers config (claude.json)
echo ""
if [ -f "$SCRIPT_DIR/configs/claude.template.json" ]; then
    if [ -f ~/.claude.json ]; then
        echo "⚠ ~/.claude.json already exists"
        read -p "  Overwrite MCP config? (y/N) " -n 1 -r
        echo
        if [[ ! $REPLY =~ ^[Yy]$ ]]; then
            echo "  Skipped claude.json"
        else
            cp "$SCRIPT_DIR/configs/claude.template.json" ~/.claude.json
            echo "✓ claude.json installed (remember to update API keys)"
        fi
    else
        cp "$SCRIPT_DIR/configs/claude.template.json" ~/.claude.json
        echo "✓ claude.json installed (remember to update API keys)"
    fi
fi

# yt-dlp config
if [ -f "$SCRIPT_DIR/tools/yt-dlp.config" ]; then
    mkdir -p ~/.config/yt-dlp
    cp "$SCRIPT_DIR/tools/yt-dlp.config" ~/.config/yt-dlp/config
    echo "✓ yt-dlp config installed"
fi

# Installed skills (need manual install)
echo ""
echo "ℹ Skills to install manually:"
echo "  notebooklm skill install    # from notebooklm-py"
echo "  # agent-browser and find-skills from ~/.agents/"

echo ""
echo "Installation complete!"
echo ""
echo "Next steps:"
echo "1. Edit ~/.claude/settings.json and replace YOUR_TOKEN_HERE with your API token"
echo "2. Edit ~/.claude.json and replace API key placeholders:"
echo "   - YOUR_BRAVE_API_KEY"
echo "   - YOUR_CONTEXT7_API_KEY"
echo "   - YOUR_GITHUB_TOKEN"
echo "3. Install plugins listed above"
echo "4. Install notebooklm skill: pip install notebooklm-py && notebooklm skill install"
