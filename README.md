# AI 记忆库 · 发布包

统一 AI 记忆 + QQ 聊天记忆 + DSH / WorkBuddy 插件的安装包与更新补丁。

## 包里有什么

| 文件 | 大小 | 用途 |
|---|---|---|
| `qq-memory-offline-v12.zip` | 4.7 GB | **完整离线包**（AstrBot + Ollama + 模型 + 插件）。太大，不传 GitHub，见下方「大文件」 |
| `qwen7b-kit.zip` | 4.7 GB | 7B 模型离线安装包（U 盘用）。太大，不传 GitHub |
| `qq-memory-kit.zip` | 4.9 MB | 插件 + 记忆服务 + 控制台（已有 AstrBot 的人用） |
| `qq-update-all.zip` | 235 KB | **全量更新补丁**：QQ 记忆 + 记忆库服务 + 控制台 + DSH 插件。兼容性好，旧版本可直接打，失败可回滚 |
| `agent-plugins-kit.zip` | 45 KB | DSH 插件 + WorkBuddy 插件 |
| `qq-memory-update-patch.zip` | 172 KB | 只更新 QQ 记忆插件（最小补丁） |
| `7zip-kit.zip` | 1.6 MB | 7-Zip 安装器（解压 4.7GB 包用） |
| `qq-memory-autostart.zip` | 6 KB | 开机自启补丁 |

## 最新补丁（2026-12-10 21:35）

`qq-update-all.zip` 已更新，本次重点是**兼容性**：

- **不再写死本机 Python 路径**，改为自动探测（优先当前解释器，再找 LOCALAPPDATA）
- **更新脚本重写**：找离线包不再只认 `start.ps1`；插件目录支持 3 种位置；单步失败不中断；每个被覆盖文件先备份到 `_backup_时间戳`，可回滚
- **支持演练**：`powershell -ExecutionPolicy Bypass -File update.ps1 -DryRun` 只看不改
- 更新文件从 7 个扩到 15 个，避免"程序更新了但配套脚本还是旧的"

功能改动：
- 记忆服务：新增 `/v1/facets` 全量统计；置顶按 project 隔离（修串味 bug）；分页 limit 放宽到 2000
- 控制台：列表分批渲染（每次 300 条，修卡死）；侧栏计数改用 facets；图谱布局按节点数自适应；新增「全部暂停/恢复」
- QQ 插件：暂停开关持久化（修"暂停一会儿自己又打开"）；服务控制统一走 `memory_pause.py`；取消 60 秒自动恢复
- 历史库：置顶查询支持 project / agent 过滤

校验：`Get-FileHash .\qq-update-all.zip -Algorithm SHA256`


## 大文件

GitHub 单文件限制 2 GB，`qq-memory-offline-v12.zip`（4.7 GB）和 `qwen7b-kit.zip`（4.7 GB）不能直接放仓库。

`BIG-FILES.sha256` 记录了它们的 SHA256，校验用。

获取方式：
- 本地 `D:\DeepSeekWork\` 保留
- 或走网盘 / U 盘

## 校验

```powershell
Get-FileHash .\qq-memory-kit.zip -Algorithm SHA256
```

## 快速开始

**朋友从零装**：
1. 下载 `qq-memory-offline-v12.zip`（4.7 GB，网盘/U 盘）
2. 解压到纯英文路径，如 `D:\AstrBot`
3. 双击 `启动.bat`
4. 选模型（内置 3b 可直接用；7b 走 `qwen7b-kit.zip`）

**已有旧包更新**：
1. 下载 `qq-update-all.zip`
2. 解压，双击 `一键更新.bat`
3. 重启（停止.bat → 启动.bat）

## 目录

```
D:\DeepSeekWork\
├── qq-memory-kit\            插件套件源码
├── qq-memory-offline\        离线包源目录
├── astrbot-plugin-qq-memory\ QQ 记忆插件源码
├── dsh-memory\               DSH 插件
├── workbuddy-memory-native\  WorkBuddy 插件
└── ai-memory-database\       本仓库
```

## 授权

个人使用。

## 仓库维护（给维护者看）

本仓库使用 **SHA-256** 对象格式（GitHub 新建仓库的默认值）。在任何机器上本地推送前，本地仓库必须也是 SHA-256：

```bash
git init --object-format=sha256
```

否则 push 会直接失败，报 `the receiving end does not support this repository's hash algorithm`。

仅下载 zip 的朋友不受影响，不需要 clone。
