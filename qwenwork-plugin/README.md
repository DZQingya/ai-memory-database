# 统一记忆库 · 千问办公插件

把本机的统一记忆库接进千问办公，让它和 Codex、Claude Code、DeepSeek Harness 共用同一份长期记忆。

## 做了什么

| 能力 | 实现方式 |
|---|---|
| 会话开场注入长期记忆、待办、其他 AI 动态 | `SessionStart` hook |
| 每次提问前检索相关记忆并注入 | `UserPromptSubmit` hook |
| 16 个记忆工具（`memory_search` / `memory_remember` 等） | `.mcp.json` 里的 stdio MCP server |
| 使用规范（何时查、何时写、禁止写什么） | `skills/memory/SKILL.md` |

## 安装

```powershell
powershell -ExecutionPolicy Bypass -File install.ps1
```

安装器会自动：
1. 探测可用的 `python.exe`（排除应用商店占位存根）
2. 探测 `mcp_server.py`（记忆库服务端）
3. 找到千问办公的每一个身份目录（组织 / 个人）
4. 用模板生成 `.mcp.json` 和 `qoder-hooks.json`，复制到各处

想先看会做什么：

```powershell
powershell -ExecutionPolicy Bypass -File install.ps1 -DryRun
```

记忆库不在默认位置时，指定一下：

```powershell
powershell -ExecutionPolicy Bypass -File install.ps1 -MemoryDir "D:\你的\unified-ai-memory"
```

## 目录结构

```
.qoder-plugin/
  plugin.json              插件清单
  qoder-hooks.json.tpl     hook 模板（安装时渲染）
.mcp.json.tpl              MCP 模板（安装时渲染）
skills/memory/SKILL.md    记忆使用规范
bin/memory-hook.py        hook 实现
install.ps1               安装器
```

## 关键设计

**绝不阻断。** hook 里任何异常都输出 `{}` 并以 0 退出。记忆库没启动、模型没加载、网络不通，都只会导致"这次没有注入"，不会让聊天卡住或报错。

**只读优先。** hook 只负责注入上下文，不写记忆。写入由模型主动调 `memory_remember` 完成，避免把闲聊内容误存。

**注入有上限。** 单次注入上限 1600 字，避免挤占上下文。

**宿主事件兼容。** 除了 hook，还通过 MCP 工具 + skill 指令双保险——即使某个版本不派发 `SessionStart`，模型仍能主动检索。

## 依赖

- 记忆服务：`http://127.0.0.1:8765`（不通时先跑 `unified-ai-memory\launch_service.py`）
- Python 3.10+
- `unified-ai-memory\mcp_server.py`

## 排查

**记忆库是空的？**

1. 浏览器打开 `http://127.0.0.1:8765/health`，确认 `ok` 和 `embedding_ok` 都是 `true`
2. `embedding_ok` 为 `false` → Ollama 的 `bge-m3` 没加载，语义检索已失效。修好后跑 `POST /v1/maintenance` 补向量
3. 都正常但仍搜不到 → 确认 `UNIFIED_MEMORY_AGENT` 没填错（默认 `qwen`）

**注入没生效？**

hook 每次调用会写一条留痕到 `%TEMP%\qwenwork-memory-hook.log`：

```
2026-12-10 22:23:51 SessionStart cwd=D:\DeepSeekWork injected=1355 chars
```

有记录 = 宿主确实调用了。没有记录 = 该事件没被派发，此时靠 MCP 工具仍可用。

手动测试：

```powershell
echo {"hook_event_name":"SessionStart","cwd":"D:\\"} | python "bin\memory-hook.py" SessionStart
```

正常输出 `{"hookSpecificOutput":{...}}`；输出 `{}` 说明记忆库连不上。

**千问办公起不来？**

强杀进程后会残留 `%APPDATA%\QwenWorkCN\diagnostics\session-alive.marker`，删掉再启动。

## 卸载

删掉各身份目录下的 `plugins-custom\unified-memory`，重启千问办公。

## 注意

插件目录是**按身份隔离**的：

```
%USERPROFILE%\.qwenworkcn\v2\1\identities\<identityKey>\plugins-custom\<plugin>\
```

同一个账号可能有多套身份（组织 / 个人），安装器会全部覆盖。