# Claude Code 配置记录

记录个人 Claude Code 的配置、插件和 MCP 服务安装情况，方便后续维护和迁移。

## 基础配置

配置文件位置：`~/.claude/settings.json`

```json
{
  "env": {
    "ANTHROPIC_AUTH_TOKEN": "<your-token>",
    "ANTHROPIC_BASE_URL": "https://yunyi.cfd/claude",
    "ANTHROPIC_DEFAULT_HAIKU_MODEL": "claude-haiku-4-5",
    "ANTHROPIC_DEFAULT_OPUS_MODEL": "claude-opus-4-6",
    "ANTHROPIC_DEFAULT_SONNET_MODEL": "claude-sonnet-4-6",
    "ANTHROPIC_MODEL": "claude-opus-4-6",
    "ANTHROPIC_REASONING_MODEL": "claude-opus-4-6"
  }
}
```

使用自定义代理地址 `yunyi.cfd/claude`，默认模型为 `claude-opus-4-6`。

---

## 已安装插件

### Superpowers

- 来源：`claude-plugins-official` 官方市场
- 版本：`4.3.0`
- 安装时间：2026-02-20
- 作用域：user

安装方式（通过 Claude Code 内置插件市场自动安装）：

在 `settings.json` 中启用：
```json
{
  "enabledPlugins": {
    "superpowers@claude-plugins-official": true
  }
}
```

提供的 Skills 列表：
- `brainstorming` — 创意工作前的需求探索
- `dispatching-parallel-agents` — 并行任务分发
- `executing-plans` — 执行实现计划
- `finishing-a-development-branch` — 完成开发分支（merge/PR/cleanup）
- `receiving-code-review` — 接收代码审查反馈
- `requesting-code-review` — 请求代码审查
- `subagent-driven-development` — 子代理驱动开发
- `systematic-debugging` — 系统化调试
- `test-driven-development` — 测试驱动开发
- `using-git-worktrees` — Git worktree 隔离开发
- `verification-before-completion` — 完成前验证
- `writing-plans` — 编写实现计划
- `writing-skills` — 创建/编辑 Skills

---

## 已安装 Skills

### Find Skills

- 来源：`vercel-labs/skills`
- 安装方式：全局安装（`-g`）
- 安装时间：2026-02-20
- 用途：帮助发现和安装新的 agent skills

安装命令：
```bash
npx skills add vercel-labs/skills/skills/find-skills -g
```

---

## 已安装 MCP 服务

### Context7

- 传输方式：HTTP
- 端点：`https://mcp.context7.com/mcp`
- 作用域：user
- 用途：获取任意编程库/框架的最新文档和代码示例

安装命令：
```bash
claude mcp add \
  --scope user \
  --header "CONTEXT7_API_KEY: <your-api-key>" \
  --transport http \
  context7 \
  https://mcp.context7.com/mcp
```

提供的工具：
- `resolve-library-id` — 将库名解析为 Context7 兼容的 library ID
- `query-docs` — 查询指定库的文档和代码示例

### Playwright

- 传输方式：stdio
- 作用域：user
- 用途：浏览器自动化，让 AI 代理能控制真实浏览器（导航、点击、填表、截图、执行 JS 等）

安装命令：
```bash
claude mcp add --scope user playwright -- npx @playwright/mcp@latest
```

提供的工具：
- `browser_navigate` — 导航到指定 URL
- `browser_snapshot` — 获取页面无障碍树快照
- `browser_click` — 点击页面元素
- `browser_type` — 在输入框中输入文本
- `browser_fill_form` — 批量填写表单
- `browser_take_screenshot` — 页面截图
- `browser_evaluate` — 执行 JavaScript
- `browser_press_key` — 模拟键盘按键
- `browser_select_option` — 下拉框选择
- `browser_hover` — 悬停元素
- `browser_drag` — 拖拽操作
- `browser_tabs` — 标签页管理
- `browser_wait_for` — 等待文本出现/消失
- `browser_console_messages` — 获取控制台日志
- `browser_network_requests` — 获取网络请求记录
- `browser_file_upload` — 文件上传
- `browser_close` — 关闭浏览器
- `browser_resize` — 调整窗口大小
- `browser_run_code` — 运行 Playwright 代码片段
- `browser_install` — 安装浏览器

### Fetch

- 传输方式：stdio
- 作用域：user
- 用途：抓取网页内容并转为 markdown，供 AI 分析使用

安装命令：
```bash
claude mcp add --scope user fetch -- npx -y @modelcontextprotocol/server-fetch
```

提供的工具：
- `fetch` — 获取指定 URL 的内容并转为 markdown 格式

### Memory

- 传输方式：stdio
- 作用域：user
- 用途：基于知识图谱的持久化记忆，跨会话保存和检索信息

安装命令：
```bash
claude mcp add --scope user memory -- npx -y @modelcontextprotocol/server-memory
```

提供的工具：
- `create_entities` — 创建实体节点
- `create_relations` — 创建实体间的关系
- `add_observations` — 为实体添加观察/属性
- `delete_entities` — 删除实体
- `delete_relations` — 删除关系
- `delete_observations` — 删除观察
- `read_graph` — 读取整个知识图谱
- `search_nodes` — 搜索实体节点
- `open_nodes` — 按名称打开指定实体

---

## 其他工具

### ccstatusline

- 项目地址：https://github.com/sirmalloc/ccstatusline
- 安装时间：2026-02-20
- 用途：自定义 Claude Code 底部状态栏，显示 token 用量、上下文长度、会话费用、模型名称等信息
- 配置文件：`~/.config/ccstatusline/settings.json`

安装命令：
```bash
npx ccstatusline@latest
```

在 `~/.claude/settings.json` 中启用：
```json
{
  "statusLine": "npx ccstatusline@latest"
}
```

可用 Widget：
- Tokens Input / Output / Cached / Total — token 用量追踪
- Context Length / Context Percentage — 上下文监控
- Model Name — 当前模型
- Session Cost — 会话费用
- Session Clock / Block Timer — 计时器
- Git Branch / Git Changes / Git Worktree — Git 状态
- Current Working Directory / Version / Output Style — 环境信息
- Custom Text / Custom Command / Separator — 自定义内容

配置方式：运行 `npx ccstatusline@latest` 打开交互式 TUI，添加/移除/排序 widget 后自动保存。

---

## 安装记录

| 日期 | 类型 | 名称 | 操作 | 备注 |
|------|------|------|------|------|
| 2026-02-20 | Plugin | Superpowers v4.3.0 | 安装 | 官方插件市场 |
| 2026-02-20 | MCP | Context7 | 安装 | HTTP 传输 |
| 2026-02-20 | Skill | Find Skills | 安装 | npx 全局安装，来自 vercel-labs |
| 2026-02-20 | MCP | Playwright | 安装 | stdio 传输，浏览器自动化 |
| 2026-02-20 | MCP | Fetch | 安装 | stdio 传输，网页内容抓取 |
| 2026-02-20 | MCP | Memory | 安装 | stdio 传输，持久化知识图谱 |
| 2026-02-20 | 工具 | ccstatusline | 安装 | 状态栏自定义，显示 token/上下文等 |
| 2026-02-21 | 工具 | Kiro CLI | 安装 | 终端智能补全 + AI 聊天，原 Amazon Q / Fig |

### Kiro CLI（原 Amazon Q / Fig）

- 项目地址：https://github.com/aws/amazon-q-developer-cli
- 安装时间：2026-02-21
- 用途：终端 IDE 风格智能补全，支持 600+ 命令行工具的子命令、参数提示；AI 聊天可用自然语言生成 shell 命令

安装命令：
```bash
brew install amazon-q
```

> 注意：目前 brew 安装后实际包名已更名为 `kiro-cli`，命令为 `kiro-cli` 而非 `q`。

配置步骤：
1. 登录：`kiro-cli login`（支持 Google 账号）
2. 集成 shell：`kiro-cli integrations install dotfiles`
3. 在 `~/.zshrc` 中确保 `$HOME/.local/bin` 在 PATH 中
4. 重启终端使生效
5. 验证：`kiro-cli doctor`

在 `~/.zshrc` 中添加了 alias 方便使用：
```bash
alias q="kiro-cli"
```

常用命令：
- `kiro-cli doctor` — 诊断安装状态
- `kiro-cli chat` — AI 聊天（自然语言转命令）
- `kiro-cli status` — 查看状态
- `kiro-cli logout` — 登出

---

## 后续安装新组件时

在对应分类下添加条目，并更新底部的安装记录表即可。
