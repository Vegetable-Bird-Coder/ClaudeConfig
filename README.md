# Claude Code Config Backup

Personal Claude Code configuration backup with one-click deployment to new machines.

## Quick Start

**Deploy to a new machine:**
```bash
git clone <repo-url>
cd ClaudeConfig
./install.sh
```

Then edit config files to add your API keys:
- `~/.claude/settings.json` → replace `YOUR_TOKEN_HERE`
- `~/.claude.json` → replace `YOUR_BRAVE_API_KEY`, `YOUR_CONTEXT7_API_KEY`, `YOUR_GITHUB_TOKEN`

**Sync local configs to repo:**
```bash
./sync.sh
git add -A && git commit -m "sync configs"
git push
```

---

## Repository Structure

```
ClaudeConfig/
├── sync.sh                      # Sync script: local → repo
├── install.sh                   # Deploy script: repo → new machine
├── configs/
│   ├── settings.template.json   # CC main config (model, env vars, plugins)
│   ├── claude.template.json     # MCP servers config
│   ├── installed_plugins.json   # Installed plugins list
│   └── known_marketplaces.json  # Plugin marketplace sources
├── skills/
│   └── video-research/          # Custom skill
└── tools/
    └── yt-dlp.config            # yt-dlp config (YouTube access fixes)
```

---

## Configuration

### Main Config (`~/.claude/settings.json`)

- Custom API proxy endpoint
- Default model: `claude-opus-4-6`
- Status line: ccstatusline (shows token usage, cost, etc.)
- Enabled plugins: superpowers, skill-creator

### MCP Servers (`~/.claude.json`)

| Server | Purpose |
|--------|---------|
| brave-search | Web/image/video/news search |
| context7 | Programming library docs lookup |
| github | GitHub API (repos, issues, PRs) |
| playwright | Browser automation |
| fetch | Web content fetching |
| memory | Knowledge graph persistent memory |

### Plugins

| Plugin | Source | Description |
|--------|--------|-------------|
| superpowers | claude-plugins-official | Dev workflow skills (TDD, debugging, planning) |
| skill-creator | claude-plugins-official | Create/edit skills |

Install: `claude plugin install <plugin>@claude-plugins-official`

Note: context7 is configured as an MCP server, no need for the plugin.

### Skills

| Skill | Type | Description |
|-------|------|-------------|
| video-research | Custom | YouTube search + quality scoring + NotebookLM integration |
| notebooklm | Installed | Full NotebookLM API (`pip install notebooklm-py && notebooklm skill install`) |
| find-skills | Installed | Discover and install new skills |
| agent-browser | Installed | Browser automation CLI |

### Other Tools

| Tool | Description |
|------|-------------|
| ccstatusline | Status bar customization (`npx ccstatusline@latest`) |
| yt-dlp | YouTube download/metadata (config includes Chrome cookies + JS challenge fix) |
| Kiro CLI | Terminal autocomplete (`brew install amazon-q`) |

---

## New Machine Checklist

1. Run `./install.sh`
2. Fill in API keys
3. Install plugins:
   ```bash
   claude plugin install superpowers@claude-plugins-official
   claude plugin install skill-creator@claude-plugins-official
   ```
4. Install skills:
   ```bash
   pip install notebooklm-py && notebooklm skill install
   ```
5. Install tools:
   ```bash
   pip install yt-dlp
   brew install amazon-q
   ```
