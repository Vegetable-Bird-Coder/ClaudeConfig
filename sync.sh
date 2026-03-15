#!/bin/bash
# Sync latest Claude Code configs from system to this repo
# Run this before committing to capture any changes

set -e
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "Syncing Claude Code configs..."

# Settings (with token placeholder)
if [ -f ~/.claude/settings.json ]; then
    sed 's/"ANTHROPIC_AUTH_TOKEN": "[^"]*"/"ANTHROPIC_AUTH_TOKEN": "YOUR_TOKEN_HERE"/' \
        ~/.claude/settings.json > "$SCRIPT_DIR/configs/settings.template.json"
    echo "✓ settings.template.json"
fi

# Plugin configs
if [ -f ~/.claude/plugins/installed_plugins.json ]; then
    cp ~/.claude/plugins/installed_plugins.json "$SCRIPT_DIR/configs/"
    echo "✓ installed_plugins.json"
fi

if [ -f ~/.claude/plugins/known_marketplaces.json ]; then
    cp ~/.claude/plugins/known_marketplaces.json "$SCRIPT_DIR/configs/"
    echo "✓ known_marketplaces.json"
fi

# Custom skills (only video-research is custom)
if [ -d ~/.claude/skills/video-research ]; then
    cp -r ~/.claude/skills/video-research/* "$SCRIPT_DIR/skills/video-research/"
    echo "✓ skills/video-research"
fi

# MCP servers config (with API key placeholders)
if [ -f ~/.claude.json ]; then
    cat ~/.claude.json | \
        sed 's/"BRAVE_API_KEY": "[^"]*"/"BRAVE_API_KEY": "YOUR_BRAVE_API_KEY"/' | \
        sed 's/"CONTEXT7_API_KEY": "[^"]*"/"CONTEXT7_API_KEY": "YOUR_CONTEXT7_API_KEY"/' | \
        sed 's/"GITHUB_PERSONAL_ACCESS_TOKEN": "[^"]*"/"GITHUB_PERSONAL_ACCESS_TOKEN": "YOUR_GITHUB_TOKEN"/' | \
        jq 'del(.numStartups, .tipsHistory, .promptQueueUseCount, .cachedChromeExtensionInstalled, .changelogLastFetched, .clientDataCache, .effortCalloutDismissed, .effortCalloutV2Dismissed, .firstStartTime, .hasCompletedOnboarding, .lastReleaseNotesSeen, .officialMarketplaceAutoInstallAttempted, .officialMarketplaceAutoInstalled, .opusProMigrationComplete, .projects, .showSpinnerTree, .skillUsage, .sonnet1m45MigrationComplete, .toolUsage, .userID, .ideHintShownCount, .lastPlanModeUse)' \
        > "$SCRIPT_DIR/configs/claude.template.json"
    echo "✓ claude.template.json (MCP servers)"
fi

# yt-dlp config
if [ -f ~/.config/yt-dlp/config ]; then
    cp ~/.config/yt-dlp/config "$SCRIPT_DIR/tools/yt-dlp.config"
    echo "✓ tools/yt-dlp.config"
fi

echo ""
echo "Sync complete! Review changes with 'git diff' then commit."
