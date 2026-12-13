# 发给朋友用哪个包？（2026-12-13 更新）

| 朋友要装什么 | 发这个文件 | 大小 | 怎么用 |
|---|---|---|---|
| **记忆库（主推）** | `qq-memory-kit.zip` | 4.9 MB | 解压 → 双击 `一键安装.bat`。装过再双击一次 = 更新 |
| **DSH 插件** | `agent-plugins-kit.zip` | 44 KB | 解压 → 双击 `安装插件.bat`。需先装记忆库并让它跑着 |
| **千问办公桥** | `qw-bridge.zip` | 86 KB | 解压 → 双击 `1-安装.bat`。装完双击 `2-诊断.bat` 自查 |

三个包互不冲突，可以都装。**记忆库是底座**，插件和桥都依赖它（`http://127.0.0.1:8765`）。

## 已经装过离线版的

用 `qq-update-all.zip`（261 KB）打补丁，不要重装。解压 → `一键更新.bat` → 停止/启动。
覆盖前自动备份到 `_backup_时间戳`，失败可回滚。

## 只想更新 QQ 记忆插件

`qq-memory-update-patch.zip`（240 KB），最小补丁，不动其他部分。

## 大文件（不在仓库里）

`qq-memory-offline-v12.zip`（4.7 GB）、`qwen7b-kit.zip`（4.7 GB）超过 GitHub 单文件 2 GB 限制，
走网盘 / U 盘。校验值见 `BIG-FILES.sha256`。

---

## 补丁（2026-12-12 16:46）· 插件包 BOM 修复

DSH 插件列表里 `@local/dsh-memory-native` 显示「未运行 / 包不可用」，报错
`Unexpected token "﻿" ... is not valid JSON`。

| 项 | 说明 |
|---|---|
| 根因 | `package.json` 开头带 UTF-8 BOM（15:52 改版本号时被 PowerShell 写入），Node 的 `JSON.parse` 不认 BOM |
| 修复 | 去掉 BOM，`JSON.parse` 校验通过；扫描其余插件包确认只有这一个中招 |
| 影响包 | `agent-plugins-kit.zip`、`qq-update-all.zip` 已重建并逐字节自检；`qq-memory-kit.zip` / `qq-memory-update-patch.zip` 按定位不含 DSH 插件，无需变 |

**升级后重启 DSH**，插件才会重新加载；加载失败过的包不会热重试。

---

## 补丁（2026-12-12 15:55）· 缓存命中率修复

新对话缓存命中率低，根因在 DSH 记忆插件 `dsh-memory-native`：

| 问题 | 后果 | 改为 |
|---|---|---|
| 注入内容带 `updated="毫秒时间戳"` | 每 2 分钟刷新就变，system prompt 一变，前缀缓存从该点往后全部作废 | `rev="内容哈希前8位"`，内容不变则不变 |
| 注入块 `order: 50` 排在 system 中段 | 后面跟着一起失效 | `order: 900`，挪到最末尾 |
| 简报刷新 120 秒 | 刷太勤，白烧缓存 | 600 秒 |

版本 1.0.0 → 1.0.1。`qq-update-all.zip` 与 `agent-plugins-kit.zip` 已更新；
`qq-memory-update-patch.zip` 按定位不含 DSH 插件，故仅同步同步说明。

**DSH 需要重启才会加载新插件。**

---
## 发给朋友用哪个？（2026-12-12）

| 对方情况 | 发这个 | 怎么用 |
|---|---|---|
| **就发这一个**（首次安装 / 装过再更新都行） | `qq-memory-kit.zip`（4.90 MB / 36 条目） | 解压 → 双击 `一键安装.bat`。装过就重跑一次，等于覆盖更新（`app\` 覆盖、`data\` 保留）。需要对方已有 AstrBot |
| 对方已装离线版，只想打补丁 | `qq-update-all.zip`（275 KB / 62 条目） | 解压 → 双击 `一键更新.bat`；失败自动回滚到 `_backup_时间戳` |
| 只要核心、不要 DSH 插件 | `qq-memory-update-patch.zip`（239 KB / 38 条目） | 同上，最小补丁 |

⚠ **不要发 `qq-memory-offline-v12.zip`**（4.7 GB 离线整包）：它曾是「解压即用」的完整包，
但里面含机主的 QQ 聊天记录库、按 QQ 号命名的协议端配置、真实 accessToken 和运行日志。
已从本地删除，需要完整离线包时应先用净化的打包脚本重做。

三个包内都已包含：`memory_service.py` 109,593 字节（标签三态 / 时间辐射 / AI 搜索 /
分页 / 大小写合并 / 标签补全）、`dashboard.html` 100,172 字节。

---
## 补丁（2026-12-12 00:32）· 标签补全

276 条老记忆一条标签都没有，按任何标签都筛不到——在标签体系里等于不存在。

| 处理 | 说明 |
|---|---|
| 存量补全 | `/v1/maintenance` 新增一步：给 tags 为空的条目补来源标签（agent 名），本次补 279 条，剩余 0 |
| 源头堵住 | `remember()` 写入时若没带标签，自动补 `[agent]`，不再产生不可见记忆 |
| 可核对 | maintenance 返回新增 `tags_filled`；`/v1/facets` 能看到 `lead` / `codex` / `deepseek-harness` 等来源标签 |

三个包已重建并自检通过。

---
## 补丁（2026-12-12 00:30）· 检索「条数变少」修复

用户反馈「标签 qq 明明有 940 条，检索只出很少」。查下来是**检索链路层层截断**，不是数据丢了：

| 症状 | 根因 | 修复 |
|---|---|---|
| 点标签只出 30 条 | 标签筛选走了 `/v1/search`，前端写死 `limit=30`，后端 `cap=min(limit,50)` | 纯标签改走全量浏览（`/v1/memories`，上限 5000） |
| 搜索结果翻不到后面 | 没有分页，`offset` 不存在 | 加 `offset`，单次上限 50→500，页面显示「共 N 条 / 已加载 X」+ 继续加载 |
| 库大了会漏老记忆 | 搜索与标签浏览都写死「先取最新 5000 条再筛」 | 去掉该截断 |
| 标签 qq 少 6 条 | `qq` 与 `QQ` 是两个标签；`astrbot/AstrBot` 等 11 组同理 | 标签统一按小写匹配，facets 合并计数（472→461） |
| 6 条记忆永远搜不到 | 写入时 Ollama 不可用，`embedding` 为 NULL，检索条件直接跳过 | `/v1/maintenance` 回填，`remaining_without_embedding=0` |

实测：qq 938→944，浏览与搜索都能拿到 944；页面显示「共 944 条（已全量载入）」。
三个包已重建并自检通过。

---

统一 AI 记忆 + QQ 聊天记忆 + DSH / WorkBuddy 插件的安装包与更新补丁。

## 包里有什么

| 文件 | 大小 | 用途 |
|---|---|---|
| `qq-memory-offline-v12.zip` | 4.7 GB | **完整离线包**（AstrBot + Ollama + 模型 + 插件）。太大，不传 GitHub，见下方「大文件」 |
| `qwen7b-kit.zip` | 4.7 GB | 7B 模型离线安装包（U 盘用）。太大，不传 GitHub |
| `qq-memory-kit.zip` | 4.88 MB | 插件 + 记忆服务 + 控制台 + 文档（已有 AstrBot 的人用，可直接发给朋友） |
| `qq-update-all.zip` | 253 KB | **全量更新补丁**：QQ 记忆 + 记忆库服务 + 控制台 + DSH 插件 + 千问办公插件。兼容性好，旧版本可直接打，失败可回滚 |
| `agent-plugins-kit.zip` | 45 KB | DSH 插件 + WorkBuddy 插件 |
| `qq-memory-update-patch.zip` | 217 KB | 最小补丁（核心文件 + 千问插件，不含 DSH 插件） |
| `7zip-kit.zip` | 1.6 MB | 7-Zip 安装器（解压 4.7GB 包用） |
| `qq-memory-autostart.zip` | 6 KB | 开机自启补丁 |

仓库里另有 `qwenwork-plugin/` 目录，是千问办公插件的源码，可单独安装或改。

## 最新补丁（2026-12-12 00:20）

记忆库检索增强：标签三态过滤、时间辐射排序、搜索框标签语法、AI 搜索。

本次只改两个文件：`kit\app\memory_service.py`、`kit\app\dashboard.html`。
`qq-memory-kit.zip`、`qq-update-all.zip`、`qq-memory-update-patch.zip` 三个包同步重建。

### 新增能力

| 能力 | 用法 |
|---|---|
| 标签三态过滤 | 控制台「# 标签」→ 点一下交集(∩) → 再点并集(∪) → 第三下取消；「一键提纯」后与项目/类型/时间/搜索词同时生效 |
| 搜索框标签语法 | `+标签` 交集、`标签` 并集、`-标签` 排除，例如 `医生 -副记忆`；只识别库里已有的标签，页面会标出来源 |
| 时间辐射排序 | 左栏「时间」选中心时间 + 半径（7/30/90/365 天），按距中心远近双向衰减排序，**只排序不过滤** |
| AI 搜索 | 搜索框右侧「✨ AI 搜索」，本机 Ollama（默认 `qwen2.5:7b-instruct`）把一句话翻译成检索条件，模型不可用时自动退回规则解析 |
| 排序修正 | 搜索时默认保留相关度顺序，不再被「时间↓」覆盖成最新优先 |

### 接口变化（只增不改）

`GET /v1/search` 新增可选参数：`tags_all`、`tags_any`、`tags_not`、`time_center`、
`time_field`、`time_span_days`、`time_weight`；新增 `GET /v1/search/ai?q=...`；
`GET /v1/facets` 返回值多了 `tags` 聚合。旧调用方行为不变。

### 顺带修掉的两个问题

| 问题 | 影响 | 现在 |
|---|---|---|
| `self` 自我陈述被当成群聊副记忆降权 ×0.55 | 用户本人说过的关键话，检索里排不上号 | 带 `self` 标签的条目免降权，importance 下限提到 0.8 |
| 前端无条件按时间重排 | 搜索看着像失效，返回的全是最新条目 | 搜索态保留后端相关度顺序，只有手动选排序才重排 |

验证：解压到空目录核对 29 个文件齐全、Python 全部编译通过、补丁包内 `files/kit/app`
与套件逐字节一致、控制台浏览器实测 6 条路径无报错。

---

## 上一版（2026-12-11 22:00）

`qq-memory-kit.zip` 重新生成（4.87 MB / 29 个文件），这次是「真正能发给别人」的一版。

### 本次：交付包和本机版本对齐

之前有个老毛病：本机改完就完事，交付包里还是旧文件。这次核对发现插件落后 1.3 KB、
记忆服务落后 16 KB（缺重复计权、双域、图谱这些新功能），全部同步过来了。

| 问题 | 影响 | 现在 |
|---|---|---|
| 插件里写死记忆服务路径 `D:\Documents\Codex\...` | 别人机器上「暂停/恢复记忆服务」静默失效 | 按环境变量 → 安装位置自动探测 |
| 写死本机 Python `D:\.astrbot_launcher\...` | 换台机器找不到解释器 | 用 AstrBot 当前正在跑的解释器 |
| 默认配置带本机群号和 QQ 号 | 发出去等于泄露，且对方采集错群 | 默认清空，安装脚本按实际平台 ID 生成 |
| 默认模型 `deepseek-r1:14b` | 8GB 显存卡直接爆 | 改 `qwen2.5:7b-instruct`，显存阈值 7000→5000 |
| 控制台缺 `graph.html`、`memory_pause.py` | 图谱页 404、暂停按钮失效 | 已补进包 |
| `install.ps1` 无 BOM | PowerShell 按 GBK 解析，中文引号错位，**直接装不上** | 补 UTF-8 BOM，语法校验 0 错误 |

另外新增两份给人看的文档：

- `给朋友的话.txt`——可以直接转发的一段话，解释「为什么你打开 QQ 记录是乱码」
- `docs\安装说明.md` 开头新增「0. 为什么你打不开 QQ 的聊天记录」，讲清加密原理和两条路线的取舍

验证：解压到空目录，PowerShell 语法 0 错误，5 个 Python 文件全部编译通过。

### 上一版：去掉所有写死的本机路径

之前有几个文件写死了「我这台机器」的路径，换台机器就找不到东西，而且往往静默失灵、不报错。现在**彻底清零**——三个相关文件里找不到任何 `C:\Users\某人`、绝对盘符路径、本机实例 UUID 或用户哈希。

**受影响的功能**：

| 功能 | 原来的问题 |
|---|---|
| 历史对话同步 | 写死了 Codex / Claude / AstrBot / WorkBuddy / DSH / 千问的本机路径，含 AstrBot 实例 UUID 和千问用户哈希 |
| 暂停 / 恢复记忆服务 | 写死了记忆库目录和某个 Python 解释器，别人机器上直接失效 |

**现在的做法**：环境变量优先 → 通用安装位置 → 带随机值的目录用通配 → 非默认盘用盘符扫描。都找不到就跳过该项，不报错、不中断其他部分。Python 解释器用 AstrBot 自己正在跑的那个。

本机实测：9 个数据源全部命中，7 个同步源全部 `ok`，导出文件正常更新。**去掉硬编码后本机功能一点没少，但换台机器也能用了。**

数据放在特别位置时，加环境变量即可，不用改代码：`CODEX_HOME` / `CODEX_FREE_HOME` / `CLAUDE_CONFIG_DIR` / `ASTRBOT_HOME` / `ASTRBOT_LIVINGMEMORY_DB` / `WORKBUDDY_HOME` / `DSH_HOME` / `AI_SHARED_DIR` / `UNIFIED_MEMORY_DIR` / `OLLAMA_EXE`

**改动文件**：`history_sync.py`、`memory_pause.py`、`main.py`

### 上一版：千问办公也接上记忆库了

以前千问办公和记忆库是两套，它看不到长期记忆，也不共享上下文。现在包内自带插件，装上后：

- 开会话自动注入长期记忆、未完成待办、其他 AI 最近动态
- 每次提问前按问题检索相关记忆
- 可直接调用 16 个记忆工具（搜索 / 写入 / 查历史对话等）

和 Codex、Claude Code、DSH、QQ 机器人共用同一份记忆。

**安装是全自动的**：`一键更新.bat` 会自己找 Python（跳过应用商店占位版）、找 `mcp_server.py`、找千问办公的每个身份目录。没装千问办公的机器会跳过，不报错。

单独安装或排查：

```powershell
powershell -ExecutionPolicy Bypass -File qwenwork-plugin\install.ps1
powershell -ExecutionPolicy Bypass -File qwenwork-plugin\install.ps1 -DryRun
```

装完重启千问办公，新开对话问「你还记得我之前说过什么吗」。想确认 hook 是否触发，看 `%TEMP%\qwenwork-memory-hook.log`。

两个坑写在 `qwenwork-plugin/README.md` 里：插件目录按身份隔离（不是普通的 plugins 目录）；强杀千问办公后会残留 `session-alive.marker` 导致起不来。

### 上一版：重复内容自动提权

同一个事实反复记录时，以前只是去重保留一条，说十遍和说一遍没区别。现在累加「重复次数」并按次数提高排序权重：

- 完全相同的文本再次写入 → `repeat_count + 1`，不新建条目
- 换种说法但意思相同 → 语义相似度 ≥ 0.92 视为同一条
- 权重对数增长且有上限，不会刷屏式重复把别的记忆压下去
- 控制台卡片显示这条被记了几次

历史条目想按新规则重算，调一次 `POST /v1/maintenance`（会扫全库，跑一会儿正常）。不调也能用。

**改动文件**：`memory_service.py`、`dashboard.html`、`dsh-memory-native/index.js`

### 上一版：修复记忆库静默失效

**故障**：Ollama 进程在跑，但模型目录是空的，`bge-m3` 不存在，`/api/embeddings` 返回 404。
记忆库写记忆时生成向量失败，异常被吞掉，照样返回"成功"，只把向量存 NULL。
结果是**语义检索静默退化为关键词匹配**，而 `/health` 依然报 `ok: true`。

### 修复

- **`/health` 增加真实探活**：新增 `embedding_ok` / `embedding_dim` / `embedding_error` / `degraded`。
  注意 `ok` 字段故意保持恒为 `true`——看门狗靠它判断服务存活，改成 `false` 会导致反复重启。
- **写记忆不再静默失败**：无向量时返回 `warning` 字段，明确告知"已保存但语义搜不到"。
- **修复 pythonw 下服务崩溃**：`log_message` 直接写 `sys.stderr`，而 pythonw 下它是 `None`，
  导致每个请求都抛异常、连接被立即关闭（表现为"服务在跑但连不上"）。
- **`start.ps1` 增加模型校验**：原来只判 11434 端口通不通，空模型目录的实例照样"端口通"。
  现在校验 `/api/tags` 里真有 `bge-m3`。**只告警，不强制重启用户的 Ollama**。

### 打完补丁后

1. 重启（停止.bat → 启动.bat）
2. 访问 `http://127.0.0.1:8765/health`，确认 `embedding_ok: true`
3. 若为 `false`：`ollama pull bge-m3`，然后 `POST /v1/maintenance` 补齐历史向量

### 上一版改动（21:35，兼容性）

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
