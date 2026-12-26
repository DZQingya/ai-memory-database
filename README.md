# AI 记忆库 · 发布包

**版本规范**：语义化 `MAJOR.MINOR.PATCH`，包名 `<组件>-v<版本>.zip`。
唯一真源 [`VERSIONS.json`](VERSIONS.json)，工具 `.\version.ps1`。
改完组件必须：`bump` → 重打包 → 刷 `CHECKSUMS.sha256` → `push` → **附直链**。

## 下载（点开即下载）

### 只想一键全装

| 包 | 直链 | 版本 | 大小 | 说明 |
|---|---|---|---|---|
| **全量一键包** | [ai-memory-allinone-v1.3.35.zip](https://github.com/DZQingya/ai-memory-database/raw/main/ai-memory-allinone-v1.3.35.zip) | 1.3.35 | 5.5 MB | 解压后双击「一键安装.bat」，记忆库 + 全部 DSH 插件 + 两个桥 + 两个记忆插件一次装完 |

### 发给朋友装这三个

| 装什么 | 直链 | 版本 | 大小 |
|---|---|---|---|
| **记忆库（底座，必装）** | [ai-memory-suite-v1.1.57.zip](https://github.com/DZQingya/ai-memory-database/raw/main/ai-memory-suite-v1.1.57.zip) | 1.1.57 | 5.03 MB |
| **DSH 插件** | [dsh-agent-plugins-v1.1.9.zip](https://github.com/DZQingya/ai-memory-database/raw/main/dsh-agent-plugins-v1.1.9.zip) | 1.1.9 | 271 KB |
| **千问办公桥** | [qw-bridge-v1.0.9.zip](https://github.com/DZQingya/ai-memory-database/raw/main/qw-bridge-v1.0.9.zip) | 1.0.9 | 104 KB |

### 按需

| 包 | 直链 | 版本 | 用途 |
|---|---|---|---|
| **DSH 会话分类（一键包）** | [dsh-session-organizer-kit-v1.0.2.zip](https://github.com/DZQingya/ai-memory-database/raw/main/dsh-session-organizer-kit-v1.0.2.zip) | 1.0.2 | 双击装好，对话按主题归组 |
| DSH 会话分类（单插件） | [dsh-session-organizer-v1.0.1.zip](https://github.com/DZQingya/ai-memory-database/raw/main/dsh-session-organizer-v1.0.1.zip) | 1.0.1 | 已在插件页手动装的人用 |
| DSH 交付文件定位 | [dsh-file-locator-v0.5.2.zip](https://github.com/DZQingya/ai-memory-database/raw/main/dsh-file-locator-v0.5.2.zip) | 0.5.2 | 列出每轮交付/改动的文件，支持复制路径、文件夹中显示、压缩/解压等 |
| 千问办公记忆插件 | [qwenwork-memory-plugin-v1.0.1.zip](https://github.com/DZQingya/ai-memory-database/raw/main/qwenwork-memory-plugin-v1.0.1.zip) | 1.0.1 | 让千问办公接入记忆库 |
| WorkBuddy 记忆插件 | [workbuddy-memory-native-v1.0.2.zip](https://github.com/DZQingya/ai-memory-database/raw/main/workbuddy-memory-native-v1.0.2.zip) | 1.0.2 | WorkBuddy 侧插件 |
| **桥接模型徽标（DSH 插件）** | [dsh-qwen-model-badge-v1.0.0.zip](https://github.com/DZQingya/ai-memory-database/raw/main/dsh-qwen-model-badge-v1.0.0.zip) | 1.0.0 | 右下角显示当前桥接模型与在线/离线 |
| **桥接账号（DSH 插件）** | [dsh-wb-account-v1.0.2.zip](https://github.com/DZQingya/ai-memory-database/raw/main/dsh-wb-account-v1.0.2.zip) | 1.0.2 | 输入框下方显示当前桥的账号是否同步（只读，带验证按钮） |
| **WorkBuddy AI 国际版桥** | [workbuddy-ai-bridge-v1.0.0.zip](https://github.com/DZQingya/ai-memory-database/raw/main/workbuddy-ai-bridge-v1.0.0.zip) | 1.0.0 | 本地 18669，让 DSH 走 WorkBuddy AI 国际版模型额度 |
| **额度路由（DSH 插件）** | [dsh-quota-router-v1.1.0.zip](https://github.com/DZQingya/ai-memory-database/raw/main/dsh-quota-router-v1.1.0.zip) | 1.1.0 | 开新对话自动选模型：先花 WorkBuddy 每日限额，同层取剩余最少的 |
| QQ 插件最小补丁 | [astrbot-plugin-qq-memory-v1.0.22.zip](https://github.com/DZQingya/ai-memory-database/raw/main/astrbot-plugin-qq-memory-v1.0.22.zip) | 1.0.22 | 只更新 QQ 插件 |
| 记忆库更新补丁 | [ai-memory-suite-patch-v1.1.58.zip](https://github.com/DZQingya/ai-memory-database/raw/main/ai-memory-suite-patch-v1.1.58.zip) | 1.1.58 | 已装离线版打补丁，可回滚 |
| 开机自启 | [qq-memory-autostart-v1.0.4.zip](https://github.com/DZQingya/ai-memory-database/raw/main/qq-memory-autostart-v1.0.4.zip) | 1.0.4 | 加开机自启 + 掉线自动拉起 + 收窗口 |
| 7-Zip 安装器 | [7zip-kit-v1.0.0.zip](https://github.com/DZQingya/ai-memory-database/raw/main/7zip-kit-v1.0.0.zip) | 1.0.0 | 解压大包用 |

## 分析注入效果（可选）

装完套件后可以跑只读分析，看「注入有没有用」：

```
python tools/activation_report.py --hours 24 --since 2026-12-17T15:55:00+08:00
```

- `--hours`：观察窗口（注入后多久内算命中），默认 24。
- `--since`：**必填才准**。v4.13 之前 inject 事件的 `weight` 是固定 0.15（哨兵），
  之后才改成「注入时刻的激活度」；不排除会把低 act 桶的命中率算歪。
  这个值填**升级到 v4.13 的时刻**（本机是 `2026-12-17T15:55:00+08:00`）。
- 指标：M1 注入后被打开、M2 注入后被纠正/重复、M4 注入后被确认（有用）、M5 注入后被标没用。
  口径统一为「按记忆、只算已满窗口的成熟样本」，命中率不会超过 100%。
- M1 有选择偏差（只有被注入过的才可能被打开）；样本 < 100 条时不要据此调阈值。

## 桌面端（可选）

先装下面的套件（服务端），再按需装桌面端看记忆：

- [memory-desktop-setup-0.5.19.exe](memory-desktop-setup-0.5.19.exe) —— 2026-12-26 管理页显示总结来源池；以下 0.5.18 动态端口适配：内嵌前端不再写死 8765（浏览器同源，桌面端探测 8765–8790 区间自动锁定真实端口，记忆服务 8765 被占用时仍能在线）。以下 0.5.15 起的特性保留：：侧栏/目标卡把 REMOTE 标为「丘脑·中继 / 关联枢纽」，LTM 是 durability 达标的大脑皮层；全量显示、贴脸缩放、关联聚焦、类型色内核全部保留。
  装了它才会有人点按钮，`confirm` / `dismiss` 指标才开始有数。

### 本次更新（2026-12-24）

- **额度路由插件 1.1.0（2026-12-26，按用户纠正）**：用户指出「WorkBuddy 有每日使用限额，所以实际上它的使用优先级更高」——排序从纯剩余额度改为**先按额度重置周期分层**：`daily`（WorkBuddy 国内版 + WorkBuddy AI 国际版，每日限额/按天更新，先花）排在 `monthly`（千问办公月度套餐，后用）前面，同层内再按剩余额度升序取最少且 >0。实测：千问办公 232 积分（monthly）< workbuddy-ai 375 credits（daily）< workbuddy 国内 1673 credits（daily）→ 现在自动选中 **workbuddy-ai / deepseek-v4.1-flash**（daily 层里剩余最少），千问降为后备；真实空白会话自检通过，全局默认未变。旧 `state.json`（无 tier 字段）会被丢弃重查。
- **额度路由 DSH 插件 1.0.0（2026-12-26）**：按用户要求「开新对话的时候自动设置成限额最少，优先从容易用完的开始用，根据剩余额度看」——新增 Host 插件 `@local/dsh-quota-router`（`D:\DeepSeekWork\dsh-quota-router`，已装到 desktop profile，row active）。它监听 `agent/created`，仅对 `source=startup` 且自身事件里没有任何 user/assistant 消息的全新空白会话生效（空白会话开局就有 3 条 permission/sandbox/approval 初始化事件，所以不能用 seq=0 判断）；并行查询三个桥账户的剩余额度：千问办公 `account-context → quota.remaining`（积分）、WorkBuddy 国内/国际 `billing/meter/get-user-resource-summary → TotalCredits`（credits），按剩余数值**升序取最小且 >0** 的账户，选该账户的 DeepSeek Flash 路由（`qwenwork/deepseek-flash` high、`workbuddy/deepseek-v4.1-flash` high、`workbuddy-ai/deepseek-v4.1-flash`），经 `llm.resolveCallConfig` 校验后用 `agent.model.select` 写入会话级 `model/selection`，**不改全局默认、不动旧会话**；额度缓存 60 秒（`state.json`），全不可用或全为 0 时保持默认。工具 `quota_router_status`（看三账户剩余额度/总额/套餐与当前会选谁）、`quota_router_selftest`（新建真实空白会话→读回选中模型→归档）。实测：安装 `application: applied`、row active；千问 247.74 积分 < WB AI 375 < WB 国内 1672.98，自检新建会话被自动设成 `qwenwork/deepseek-flash`（high），全局默认仍为 `workbuddy/deepseek-v4-flash`。
- **WorkBuddy AI 国际版桥 1.0.0（2026-12-26）**：新增 `D:\DeepSeekWork\wb-ai-bridge`（包 `workbuddy-ai-bridge-v1.0.0.zip`，不含 token）：`bridge.mjs` 监听 `127.0.0.1:18669`，转发到 `https://www.workbuddy.ai/v2/chat/completions`，透传从本机国际版客户端（`WorkBuddyAI-app 5.13.4`）真实请求捕获的登录态与 42 个客户端身份头（`X-Client-Product: workbuddy-ai`、`X-Device-Token`、`X-User-Id` 等）；国际版网关要求首条消息是 system（否则 11128），桥会自动补最小 system 并兼容 developer→system、工具 schema 包裹修补、图片挪到最后一条 user；`guard.py` 由计划任务 `WorkBuddy AI Bridge Guard`（pythonw，登录时 + 每 2 分钟）探活并隐藏拉起；provider 片段 `workbuddy-ai` 已写入 DSH `desktop` profile 的 `llm-pi-ai.config.providers`（14 个模型，baseURL `http://127.0.0.1:18669/v1`）。实测 `deepseek-v4.1-flash` HTTP 200 约 0.9s 返回「正常」；杀掉桥后 guard 自动拉起并仍可用。桥接账号插件同步升到 1.0.2（国际版 token 路径兼容 `wb-ai-bridge`），面板显示 workbuddy-ai「已同步」。
- **桥接账号 DSH 插件 1.0.1（2026-12-26，本机适配）**：以用户给的「桥接账号插件-v1.0.0.zip」为底，安装到 `D:\DeepSeekWork\dsh-wb-account` 并适配本机：只改凭证路径解析为「环境变量 > 原版默认路径 > 本机实际路径」——WorkBuddy 国内版 `token.json` 额外认 `D:\DeepSeekWork\wb-bridge\token.json`（`DSH_WB_TOKEN_FILE` 可覆盖），千问桥目录额外认 `D:\DeepSeekWork\qw-bridge`（`QW_BRIDGE_DIR` 可覆盖），其余原样；补 locale `meta` 标题/描述。在 DSH 0.3.0-rc.5 desktop profile 里 `install_bundle` 结果 `application: applied`，实时注册表确认插件行 `wb-account` 挂在 `conversation.composer.dock`（order 30）、工具 `bridge_account_status` / `bridge_account_verify` 可调。实测 workbuddy / qwenwork / qwen-agent 均 `in-sync`，workbuddy-ai 因 18669 未运行显示 `no-token`；验证 `qwenwork/deepseek-flash` 521ms、`workbuddy/deepseek-v4-flash` 881ms 均返回「可用」。
- **总结来源自动切换：中转站 1.0.5 / QQ 插件 1.2.2 / 套件 1.1.57 / 补丁 1.1.58 / 桌面端 0.5.19（2026-12-26）**：按用户要求「总结模型自动切换桥接模型，每个来源都用 DS Flash」——中转站 18700 不再只转发单一千问桥，而是持有 **DS Flash 来源池**：①千问办公桥 `18667 / deepseek-flash`（主）→ ②WorkBuddy 桥 `18666 / deepseek-v4.1-flash` → ③WorkBuddy 桥 `18666 / deepseek-v4-flash`；每次请求先探活各来源：**主来源（千问办公桥）健康时优先用主来源，主来源不可用才用上次成功的备用来源（粘性），再按池顺序尝试其余来源**，网络错误/非 200/空回复自动换下一个来源，全部失败才 502 并附每个来源的失败原因；WorkBuddy 即使 `stream:false` 也回 SSE，中转站对非流式请求自动拼回普通 `chat.completion` JSON；流式请求在建立连接前做故障切换、建立后原样透传；主来源恢复后下一次请求自动切回主来源；只切来源、不换模型家族（始终 DeepSeek Flash 系列）。`/status`、`/health`、`/v1/models`、`/test`、中转站状态页、记忆库控制台与桌面端管理页「总结中转站」面板都显示来源池（各来源可达性、优先来源、最近请求的来源/模型）；环境变量 `RELAY_WORKBUDDY_DISABLE=1` / `RELAY_WORKBUDDY_MODELS` / `RELAY_POOL` 可调。QQ 插件把实际作答的 `model` / `relay_source` 记入 `/state`（`actual_model`、`actual_source`、`relay_switches`，`model` 显示为 `deepseek-flash @ qwenwork` 这种形态）。实测：主用 7095ms 成功、`deepseek-flash @ qwenwork`；把千问桥地址指到不可达端口后 2.2s 自动切到 `workbuddy/deepseek-v4.1-flash` 返回 200；再让一个来源模型名无效则切到 `deepseek-v4-flash`；全部来源不可用时返回 502。
- **桌面端 0.5.18（2026-12-26）**：配合动态端口——`memory-desktop` 内嵌页面 `dist/index.html` 的 API 不再写死 `127.0.0.1:8765`：浏览器打开用同源地址；Tauri 桌面端启动时探测 8765–8790 / 18765 / 28765 的 `/health`（认 `active_memories` 字段）自动锁定记忆服务真实端口；`tauri.conf.json` 的 CSP `connect-src` 放宽为 `http://127.0.0.1:* http://localhost:*`；服务真的未运行时仍显示红色离线并可点右上角重试。`D:\MemoryDesktop\memory-desktop.exe` 已就地换成新版本（旧进程仍是旧代码，关闭重开桌面端即生效）。
- **动态端口修复：记忆库离线（2026-12-26）**：根因是本机 `127.0.0.1:8765` 被百度输入法 `baidupinyin.exe` 独占监听（`WinError 10013`，任何进程都抢不回），`memory_service.py serve` 把绑定失败当成「已有实例在跑」直接 return，看门狗于是每分钟空拉一次、从未真正起来。修复：①`memory_service.py 1.3.6` 绑定 8765 失败时自动顺延找空闲端口（实测 8767），用 Windows 命名互斥量保证单实例，把真实端口写入 `data/service.endpoint.json` 和 `%LOCALAPPDATA%\UnifiedMemory\service.endpoint.json`（原子替换、退出时只清自己的记录），并把实际端口的同源 Origin 加入白名单；②全链路改为读发现文件（`UNIFIED_MEMORY_URL` 仍最优先）：看门狗 `ensure_memory_service.py`（顺带把服务 stdout/stderr 落到 `data/service.out.log`）、`memory_pause.py`、`mcp_server.py`、`memory_watchdog.py`、`distill_history.py`、控制台 `dashboard.html`（同源）；③QQ 插件 1.2.1、DSH 插件 `dsh-memory 1.0.1` / `dsh-memory-native 1.0.10`、千问插件 `qwenwork-memory-plugin 1.0.1`（含 `memory-snapshot.mjs`）、WorkBuddy 插件 `workbuddy-memory-native 1.0.2`、`qw-bridge 1.0.9` 的 `agent-bridge.mjs` 全部按发现文件解析地址；④套件 1.1.56 / 补丁 1.1.57 / QQ 单插件包 1.0.21。实测：服务自动落到 8767，`/health ok:true`、`active_memories 3904`、`/v1/search` 0.15s 返回；第二个实例 1 秒内因互斥量退出；QQ 插件经动态端口成功写入 4 条记忆；看门狗健康时不再拉起。
- **桥接模型徽标 DSH 插件 1.0.0（2026-12-26）**：在 DSH 对话右下角增加胶囊徽标，直接显示当前会话选中的桥接模型（如 `deepseek-flash`、`qwen4-max`、`deepseek-v4-flash`）。Host 半只注册只读本机路由 `GET /qwen-model-badge/status?provider=...`，探测 18667（千问办公桥）、18668（千问 Agent 桥）、18666（WorkBuddy 桥）的健康状态；Client 半注册到会话槽 `conversation.input.overlay`，经宿主文档 Portal 固定显示：在线=薄荷绿圆点+模型 id，桥不可用=错误色「离线」，首次探测=「检测中…」，点击徽标立即重测，每 8 秒轮询；读取 DSH 内置 `modelSelection` 投影，不重复折叠日志、不读取令牌；只对三个桥接 provider 显示，官方直连/网页版不显示。位置留出右下角鲸鱼余额挂件，含中英 locale、详情文档与原创图标。已用 install_bundle 装入本机 profile 并实测状态路由。
- **千问办公桥 1.0.7（2026-12-25，合并外部 12-25 更新包）**：新增 `mint-token.mjs`——用业务 token 调接口直接换模型 token，不依赖界面；`token-keeper` 续期首选 API 直换、失败回退界面续期，token 缺失主动换取、过期兜底重试 90s→60s、业务 token 健康度告警（<2 天提醒，<1 天按小时显示），并加 pid 锁单实例（本机原有 4 个 keeper 同时跑）；`qw-guard` 新增千问 9230 巡检、同组件 40 秒启动冷却、整轮 4 分钟硬上限、`guard-state.json`、异常不崩；守护 / 开机自启 / 记忆快照改用 `conhost.exe --headless node.exe ...` 无窗口启动；`bridge.mjs` / `extract-biz-token.mjs` / `memory-snapshot.mjs` 改用 `fileURLToPath`。保留本机更新的 `agent-bridge`（思考强度 `thinking_level` + 增量事件游标 + 流式思考回传）、`vision` 默认 `deepseek-flash`、便携安装脚本（只把开机自启段换成 conhost）。
- **全量一键包 1.3.35（本次，2026-12-24）**：跟随套件 1.1.55（QQ 记忆插件 1.2.0 图片/表情包理解）重拼；八个成员取当前仓库版本：套件 1.1.55、DSH 插件 1.1.9、千问办公桥 1.0.6、WorkBuddy 桥 1.0.0、网页版 AI 对话桥 1.0.1、千问办公记忆插件 1.0.0、WorkBuddy 记忆插件 1.0.1、开机自启 1.0.4。闸门 135 个受管文件与源码一致。另：仓库里混入的 qq-memory-kit 压缩包是套件 1.1.55 的旧残余（少 5 个文件、版本号却自称 1.1.55），已移出发布目录。
- **QQ 记忆插件 1.2.0 / 套件 1.1.55 / 补丁 1.1.56（本次，2026-12-24）**：桥接模型现在能「看懂」聊天里的图片和表情包了。根因：插件只采集文字，纯图片/纯表情包消息被整条丢弃，`mface` 段被 AstrBot 适配器忽略，总结模型只看到 `[图片]` 占位。修复：①采集层从 OneBot 原始消息段解析 `image`（含 `sub_type=1` 动画表情）/`mface`/`face`，纯图片、纯表情包消息不再丢，QQ 小表情按内置 362 条系统表情目录译成中文名（如 `[QQ表情:斜眼笑]`），历史补拉同样解析；②总结前把图片下载下来（GIF/WebP 自动取一帧转 PNG，带 QQ 图片链接过期重签），交给视觉模型转写成一句中文描述（默认走中转站 18700 的 `qwen4-max`，也可配 `deepseek-v4.1-flash` 或本地 Ollama 视觉模型），同 URL 进程内缓存；③提示词告知模型这些描述不是原话：用来理解语气情绪，纯表情不单记，图片里有明确事实时可提取、`evidence` 原样引用含描述的整段；④下载失败/识图超时/超出每批预算时保留占位，不阻塞总结；新增 `media` 配置组（enabled、vision_base_url、vision_model、max_per_batch、timeout_seconds、max_image_mb、max_desc_chars）。
- **闸门纳管全部 24 个包后，补发 7 个落后于源码的包（本次，2026-12-24）**：构建闸门接上了其余 18 个包的源码映射，发现 5 个包的源码比发布包新，现全部按当前源码重打并升 patch：`dsh-file-locator 0.5.2`（源码 12-13 17:31 的改动：client.js/locale/README/package.json）、`dsh-webchat-bridge 1.0.1`（源码 12-13 14:01–14:50 的改动，含网页扩展）、`qw-bridge 1.0.6`（直接沿用 dist 里已按源码打好的 1.0.6 包：1.0.5 去掉包内本机绝对路径改发 `qw-guard.vbs.template`、1.0.6 新增《使用文档.md》）、`qq-memory-autostart 1.0.4`（`pipeline_guard.py` 同步 12-19 版，`autostart.ps1` 取 qq-memory-offline 最新版）、`dsh-session-organizer-kit 1.0.2`（插件文件同步到 1.0.1 源码，修掉包内 `package.json` 版本还写 1.0.0）。跟随重打的伞包：`dsh-agent-plugins 1.1.9`（包内 dsh-file-locator 换新）、`ai-memory-allinone 1.3.34`（八个成员全取当前版本）。闸门：24/24 全部 VERIFIED。
- **全量一键包 1.3.33（上一版，2026-12-24）**：只重打包，不涉及新功能。上一版 1.3.32 是 12-18 打的，里面的套件部分还是旧代码（`dashboard.html` 缺 3D 脑图 `renderBrain`/`HOLO-BRAIN` 与总结中转站面板，`memory_service.py` 等也未同步）；本版按当前组件重新拼装：01 套件 1.1.54、02 DSH 插件 1.1.8、03 千问办公桥 1.0.4、04/04b 桥梁、05 千问办公记忆插件 1.0.0、06 WorkBuddy 插件 1.0.1、07 开机自启 1.0.3；`app/tools/activation_report.py` 的旧重复副本不再单独带（套件包内已是新版）；`一键安装.bat` 换行由 LF 归一为 CRLF。已过构建闸门（31 个文件与源码一致）。同步修正下载表里过期的版本号与两条直链。
- **套件 1.1.54 / 补丁 1.1.55 / 中转站 1.0.4（本次，2026-12-24）**：中转站看门狗全面换 pythonw（无 VBS）：计划任务 `MemoryRelayWatch` 每分钟 + 登录时由 `pythonw.exe` 直接运行 `watchdog.py`（窗口子系统程序，不产生控制台窗口），relay 由 watchdog 用 `CREATE_NO_WINDOW` 启动；彻底移除 wscript/VBS/.cmd 入口。修复了 12-23 夜里 DSH 重启把中转站和 Node 看门狗进程一起带走的问题——现在计划任务独立于 DSH 进程树。实测杀 relay 后 2 秒恢复，pythonw/node 可见窗口数 0。桌面端快捷方式也改为 `pythonw launch_memory_desktop.py`。
- **套件 1.1.53 / 补丁 1.1.54 / 桌面端 0.5.17（上一版，2026-12-23）**：恢复 3D 全息脑图——0.5.16 把桌面端页面换成 dashboard.html 时把 `renderBrain` / `brain-canvas` / HOLO-BRAIN 3D 视图弄丢了；现在桌面端与网页控制台用同一份含 3D 脑图的页面（图谱 tab = HOLO-BRAIN 3D 脑区视图，2D 关系图退到 graph2d），管理页的总结中转站面板保留。
- **套件 1.1.52 / 补丁 1.1.53 / 中转站 1.0.3（上一版，2026-12-23）**：修「闪黑窗抢焦点」——删除每分钟执行 `.cmd` 的计划任务（每跑一次会拉起 cmd 控制台窗口）；看门狗改为 Node 脚本 `watchdog.mjs`，由 `watchdog-start.vbs` 通过 wscript 窗口样式 0 启动（全程无控制台窗口）；安装/更新脚本改为注册 `QQMemoryRelayWatch.vbs`（wscript 调 watchdog-start.vbs）。中转站包内移除 `watchdog.ps1`、`start-relay-hidden.cmd`。
- **套件 1.1.51 / 补丁 1.1.52 / 中转站 1.0.2（上一版，2026-12-23）**：中转站并入套件与补丁——套件 `relay/`、补丁 `files/kit/relay/`，安装/更新时自动复制到 `<安装目录>\relay` 与 `QQMemory\relay`，并注册看门狗开机自启 `QQMemoryRelayWatch.vbs`、立即拉起；启动脚本改成相对路径（任意目录可跑，端口/上游可用 RELAY_PORT / RELAY_UPSTREAM 覆盖），实测临时目录 + 18799 端口启动并转发成功。单独的中转站包仍保留（`memory-bridge-relay-v1.0.5.zip`）。
- **套件 1.1.50 / 补丁 1.1.51 / 插件 1.1.6 / 中转站 1.0.1（上一版，2026-12-23）**：记忆库客户端管理页新增「总结中转站」面板——显示中转站/上游是否正常、token 是否有效、累计请求、成功失败、平均耗时、最近请求和最近 5 条转发记录，带「测试中转站」按钮（走完整链路），5 秒自动刷新；中转站新增 /status、/logs、/test，统计与首页状态页；插件 1.1.6 修复总结连续失败 3 次会清空待处理消息丢消息的问题（改为保留消息、30 秒→300 秒退避重试）；中转站加了看门狗（15 秒探活、掉了自动拉起）与计划任务。
- **套件 1.1.49 / 补丁 1.1.50 / 插件 1.1.5（上一版，2026-12-23）**：总结改为走本地中转站（18700 → 千问桥 18667），桥和记忆库都不改。插件新增 `model.provider=relay`、`relay_base_url`、`relay_model`；中转站带 `/health` 自检、`/` 页面和 OpenAI 兼容 `/v1/chat/completions`，`memory-bridge-relay-v1.0.5.zip` 单独发布。实测 14 条消息经中转站总结出 4 条记忆，桥返回 200。
- **套件 1.1.48 / 补丁 1.1.49 / 插件 1.1.4（上一版，2026-12-22）**：QQ 人称归属修复——私聊里本人发言不再把用户昵称写成好友会话名（羊驼/浅笑心柔）；补拉历史自动补 self_id；按 transcript 发言人建立「昵称→昵称(QQ)」名册，正文和主语里的裸昵称/本人昵称统一改写为规范 QQ 称谓；提示词要求必须写全称，并说明不带人称的句子按行首发言人归属；状态接口在 AstrBot provider 模式下显示真实模型 `deepseek-flash`。存量：修复 394 条（项目归属 347、标签 388、正文 241、6 条按原文改正），备份 `namefix...`。
- **套件 1.1.47 / 补丁 1.1.48 / 插件 1.1.3（上一版，2026-12-22）**：质量闸门不再丢弃——证据/主体核对不通过、写库失败或模型输出无法解析时，把原文+证据+整批 transcript 写入 `data/quarantine.jsonl` 待复核（`GET http://127.0.0.1:8766/quarantine?limit=50`），不丢数据；证据匹配支持同一发言人多条消息拼成的证据（按小段匹配到同一发言人）；模型写错 subject 但原文说话人可对齐时自动纠正；支持 AstrBot API provider（走 DeepSeek API，跳过本地显存门槛）。
- **套件 1.1.46 / 补丁 1.1.47 / memory_service 1.3.5（上一版，2026-12-21）**：复核第二轮阻断——subject 为空但正文含「昵称(QQ)」时，按正文主体校验 evidence 说话人（原来 subject 空就不绑定，错证据能进）。旧合并条 76c8e095 软删。
- **套件 1.1.45 / 补丁 1.1.46 / memory_service 1.3.4 / 插件 1.1.2（上一版，2026-12-21）**：复核阻断修复。PATCH 也把「旧值+改动」合并后过 chat 质量闸门（text/tags/subject/evidence/domain 全校验；改 text 必须带新 evidence）；evidence 绑定说话人——必须带「昵称(QQ):」前缀且与 subject 对应（插件逐行核对发言人行），错主体/错说话人 400；「我们/咱们」不再被当裸“我”误改，修复存量 957ff5d4；distill_history 的 chat 决定改为「群里决定：」。旧 livingmemory 57 条裸“我”打 `legacy_ambiguous` 标签（不猜测、不删除）。
- **套件 1.1.44 / 补丁 1.1.45 / memory_service 1.3.3 / 插件 1.1.1（上一版，2026-12-21）**：记忆质量修复。总结提示词要求自洽、补全指代、规范人称；分批总结带前文参考；每条记忆必须附**原文逐字 evidence**，插件核对引用确实出现在本批聊天里（对不上/没有证据直接丢弃），并保存 `subject`/`evidence`。服务端 chat 域二次校验：半句/无主语/悬空版本/悬空指代/主体不在正文/person 标签与正文不符/qq-memory 缺证据，一律 400。已修复 dangling_version 对“在千问办公用的是个人版”这类完整句子的误杀。存量确定性清理：51 条裸“我”规范化、142 条 person 标签清洗、1 条悬空软删除（备份 memory.db.bak-before-qualityfix-20261221-180524）。
- **套件 1.1.42 / 补丁 1.1.43 / 插件 1.0.9（上一版）**：窄边修复——代次簿记只在 True→False（会话被移出监听）时递增，移除后重新加回不会误杀该会话在途总结；其余同下一行。
- **套件 1.1.41 / 补丁 1.1.42 / 插件 1.0.8（上一版）**：修 1.0.7 新引入的“无关 targets 变更误丢正在总结会话”缺陷——代次改为按会话记录，只有该会话自身的监听状态变化才中止；@register 版本号对齐 1.0.8。其余同下一行。
- **套件 1.1.40 / 补丁 1.1.41 / 插件 1.0.7（上一版）**：复核阻断修复。移除监听时正在进行的总结也会立即中止（每批/每条写入前校验 targets，并用 targets 代次号防止“移除又加回”的窗口）；meta 缺字段的遗留会话在补拉/总结/清理三处改为 fail-closed（直接清理，不再绕过白名单）。其余同下一行。
- **套件 1.1.39 / 补丁 1.1.40 / 插件 1.0.6（上一版）**：修「管理界面移除群监听后仍写入记忆」——插件 1.0.6 的 `_backfill_all` / `_flush_due` 只处理当前 `capture.targets` 内的会话；移除监听时清掉遗留会话与待处理消息。已在 #1130386567 上验证：移除后不再补拉/写入，遗留会话被清理。单插件包同步更新（当前包名见 `VERSIONS.json`）。其余同下一行。
- **套件 1.1.38 / 补丁 1.1.39 / memory_service 1.3.1（上一版）**：包内新增 `AGENTS.md`（指令指针）与 `AGENTS_MASTER.md`（通用规则），安装脚本写入记忆库安装目录（默认 `%LOCALAPPDATA%\QQMemory`）；补丁更新同步到离线包根目录与已装目录。解决朋友机器没有 Agent 指令文件的问题；文件内全部用 `%LOCALAPPDATA%` 与运行时探测，无本机绝对路径。其余同下一行。
- **记忆服务 1.3.1 / 套件 1.1.37 / 补丁 1.1.38（上一版）**：检索 v6 修复版。FTS 权重 0.5；因果类查询（为什么/原因/根因等）FTS 只取稀有词（df≤全库1%），修复独立复核发现的旧 v5 回归 query（桌面端全节点显示、记忆库黑窗）。`PATCH text` 重算向量，自动摘要 `summary=text[:240]` 同步更新，旧文本不再留在 FTS/摘要里；自定义 summary 不动。`/health` 增加 `fts_rows/fts_orphan/active_without_fts`；本地启动脚本最多等 90 秒，看门狗探活 30 秒并记录 `data/service-watchdog.log`。本机 2896 条：40 条训练查询 hit@1 0.85 / MRR@10 0.908，15 条留出查询 hit@1 1.00；HTTP 约 120–130ms（旧 v5 约 250ms）。保留 `/v1/search?engine=v5` 与 `UNIFIED_MEMORY_SEARCH_ENGINE=v5` 回滚。1.3.0/1.1.36/1.1.37 因排序回归已弃用。

### 本次更新（2026-12-19）

- **QQ 记忆桥 1.0.5 / 套件 1.1.35 / 补丁 1.1.36（本次小修）**：自动热切换默认最低显存占比 45%→75%，避免 6GB/8GB 显卡为了 14B 大量溢出到内存；12GB 空闲足够时仍可 14B。其余行为同 1.0.4。
- **QQ 记忆桥 1.0.4 / 套件 1.1.34 / 补丁 1.1.35（本次）**：本地总结模型自动热切换。按当前空闲显存 + 可用内存，在 qwen2.5:3b / qwen2.5:7b-instruct / deepseek-r1:14b 中选最大能放下的模型；总结前选型并卸载其它生成模型，bge-m3 等 embedding 保留；后台每 60 秒巡检，资源变紧时卸载让路，不主动预加载；显存/内存余量、最低显存占比、候选列表均可配置。关闭 auto_switch_enabled 保持旧固定模型 + defer 行为。
- **记忆服务 1.2.2 / 套件 1.1.33 / 补丁 1.1.34（本次收尾）**：补上 orphan 的最后闭环——`hard/soft forget` 先删节点关联，`rebuild_links` 插入后再清一次端点不存在的自动边；实测 MCP roundtrip 硬删后 orphan=0，`same_tag/same_project/bridge=0`，`conflicts` 保留。
- **记忆服务 1.2.1 / 套件 1.1.32 / 补丁 1.1.33（本次收尾）**：修 `rebuild_links` 只按端点映射删除旧自动边、漏掉孤立 same_project 的问题；现在清理 `source/target NOT IN memories` 的孤儿边，`same_tag/same_project/bridge` 全为 0（`conflicts` 按设计保留）。
- **记忆服务 1.2.0 / 套件 1.1.31 / 补丁 1.1.32（本次）**：类脑 v5。脑区改按功能职责（CORE/WM/丘脑中继 REMOTE/大脑皮层 LTM/STM）动态迁移；关联图去掉 same_tag/same_project 噪声边，改为语义互 top20 + 内容 n-gram 双证据，孤立节点有内容支持的兜底；检索加入中文 2/3-gram 词面、query 相关的邻居扩展闸门、region 过滤和小幅 durability 先验；`build_context` 纳入长期/核心/中继。实测 2812 条：WM 53 / STM 1522 / LTM 893（avg importance .781）/ REMOTE 133 / CORE 211；旧 9517 自动边 → 3113 条 similar，孤立 949。
- **桌面端 0.5.15（本次）**：配合 v5，图谱/侧栏/目标卡把 REMOTE 改标「丘脑·中继 / 关联枢纽」，LTM 标为 durability 达标的大脑皮层；节点颜色、全量显示、贴脸缩放、关联聚焦不变。

### 本次更新（2026-12-17）

- **1.1.29（本次）**：`astrbot_plugin_qq_memory` 1.0.3——8766 管理接口的 CORS 白名单加 `http://tauri.localhost` / `https://tauri.localhost`（桌面端管理页此前 403）；同步运行时版的两个修复到发布源；`contains` 对齐 1.0.3。
- **1.1.28（本次）**：修 `memory-desktop`「纠正」会**截断长记忆**的 bug（此前编辑只拿到渲染的前 260 字，保存就把线上文本截成 260 字）；测试库改用 SQLite `backup` API（`shutil.copy` 复制 WAL 库会得到不一致快照，导致偶发 TypeError）；`memory-desktop-setup-0.5.7.exe` 作为**独立可选组件**进发布。
- **1.1.27（本次）**：`activation_report` 加 `--since` 与 M4/M5；`memory-desktop` 加行内三按钮（有用/纠正/没用），全部带 `context_id=desktop`。
- **1.1.26（本次）**：feedback 基础。新增 `dismiss`（没用）kind——权重 0、与 inject 一样排除出激活度，只做指标不做负向排序；inject 的 weight 改为存「注入时该条的 act」（报告可按 act 分桶校准）；`activation_report` 成熟度比较改用 UTC。
- **1.1.25（本次）**：修 `activation_report.py` 统计口径——分子分母统一按**记忆**计（此前分子按 inject 事件累加、分母按记忆，能算出 300%），只统计已满 N 小时的成熟样本。
- **1.1.24（本次）**：新增 `tools/activation_report.py`（**只读**）。统计 M1（注入后 24h 内被打开）与 M2（注入后被纠正/重复），**按注入次数分桶**报命中率——M1 有选择偏差，单一比值会随注入量漂移，分桶才可比。
- **1.1.23（本次）**：类脑 v4.10。修 dedupe 窗口的**时区比较 bug**：cutoff 是 UTC、库里 `at` 是本地 +08:00，字符串比较把「2 小时前」误判成窗口内——inject 被过度压掉、recall 同一天第二次不记；两处改成 `datetime(at) >= datetime(?)`；`/v1/touch` 的 recall 也走 60 分钟去重；补两条陈旧事件回归测试。
- **1.1.22（本次）**：类脑 v4.9。**inject 去重**：插件只对「本轮新进入上下文」的条目记 inject、brief 只在内容变化时记；服务端 `/v1/touch` 对 inject 用 30 分钟窗口兜底（此前约 22 条/分钟，一年会涨到几百万行）；**插件探活**：`/health` 失败时限频 warn（不写进 system prompt）；`touch` 带 `context_id`；WAL checkpoint 回收。
- **1.1.21（本次）**：类脑 v4.8。补齐剩下两处 naive 当 UTC：`MemoryStore._parse_iso`（被 `_time_proximity`/`_recency`/`_decay`/search `time_center` 使用）与 `_init_db` 冷启动回填，都改成 naive=本地；新增 `test_time_proximity_naive_is_local`。
- **1.1.20（本次）**：类脑 v4.7。naive 时间戳是**本地时间**（+08:00）不是 UTC，`_event_ts`/`_parse_iso_any` 的 naive 补本地时区；原时区测试没有区分力（三种实现都过），换成两条能分别抓「naive=UTC」与「字符串排序」的测试。
- **1.1.19（本次）**：类脑 v4.6。`timeline.total` 改用三表 `COUNT(*)` 相加（此前取 LIMIT 后 len，单层超 limit 会少报）；时间线排序改为解析时间戳（库里混着 naive 与 +08:00，字符串排序会错序）；补两条测试。
- **1.1.18（本次）**：类脑 v4.5。新增 `GET /v1/memories/{id}/timeline?limit=N`（**只读**）——合并 `memory_access` 事件、`memory_events` 审计、`memory_revisions` 文本修订三类账本，按时间倒序返回；不写库、不动 `last_access/access_count`；已删除记忆仍可看（审计），未知 id 404，limit 上限 500。
- **1.1.17（本次）**：类脑 v4.4。删掉重复的 `_negation_present`（旧版覆盖新版，英文否定漏检 +「不得不」误报）；`TOUCH_KINDS` 抽常量、测试改真测；`/health` 加 `access_events` 计数（证明埋点是否真在跑）；`update()` 用 sanitize 后的文本比较；`build_context` WM 候选按 agent 过滤。
- **1.1.16（本次）**：类脑 v4.3。**inject 不再计入激活度**（高频注入会自激：12h 72 次就顶满）；**否定词表去单字**（「非常/别人」曾被误判成否定 → 假冲突）；**取消语义自动合并**（余弦 0.92 会吞掉追加信息，如「端口 8765，负责人小明」），只保留 normalized 完全相等的去重；**build_context 候选集补 WM/pinned**（此前只拉 recent(80)，老而常 recall 的永远进不了上下文）；update 空改动不记 correct；`memory-desktop` 点开记忆改回 `kind=recall`。
- **1.1.15（本次）**：类脑 v4.2。**search 接激活度**（`score × (0.85+0.15·act)`，faded 永不排除）；**recall 1 小时去重**（同一 item 1h 内最多 1 条事件，防刷）；**DSH 插件注入埋点**——注入后调 `POST /v1/touch {kind:'inject'}`，此前从不调用导致 `memory_access` 全是 write、inject 永远为 0。
- **1.1.14（本次）**：类脑 v4.1。修「改端口号被自动合并」：去重达到 0.92 后还看**结构化差异**（数字/引号/URL/路径/否定极性），有差异不合并、建 `conflicts` 边；`memory_revisions` 接进 PATCH（改 text 留旧版）+ correct 事件；dedup 记 `repeat` 事件；`/v1/touch` 加 `kind`（默认 `inject` 0.15，不再冒充 recall）；写入后立即填 activation；删 v3 遗留 `activation_of`。
- **1.1.13（本次）**：类脑记忆 v4。新增 `memory_access` 事件账本（append-only）与 `memory_revisions`；激活度改成**幂律派生**（`B=Σw·(1+age/30d)^-0.5`，`act=1-e^-B`），从事件重算、不再靠字段累加；**`build_context` 第一次真正读取激活度**（Relevance×act）——v3 那套 activation/region 在检索与注入路径上根本没接线；WM 改为**容量约束**（每 scope top-7）；删掉硬编码 0.86、recall 加性 +0.34、情绪词表打分（改行为信号 salience）；consolidate 幂等且只更新变化的行。
- **1.1.12（本次）**：类脑记忆系统。记忆现在按**激活度**分五个脑区（工作/短期/长期/深层/核心），久不使用的逐层下沉、被提取时逐层回升；情绪强的记忆衰减更慢（杏仁核）；同会话的记忆串成序列（海马体支架）；提取后有 5 分钟再巩固窗口。遗忘按编码/保留/提取三环节记录。新增 `GET /v1/brain`、`POST /v1/consolidate`、`POST /v1/recall`。
- **1.3.13（本次）**：修两个功能问题。① `/health` 现在返回 `active_memories` 与 `db_suspicious`——12-14 那次指到空库时它一路 `ok: true`，用户以为数据全没了；② `GET /v1/search` 不再刷新 `last_access`，改显式 `POST /v1/touch`，否则「检索偏好高分项 → 高分项永不过期」会把分层衰减架空。③ `/restart-memory` 用 `UNIFIED_MEMORY_DB` 钉死库路径并重启后核对。
- **1.3.11（本次）**：闸门扩到包内全部可对照文件后抓到两处真实漂移——QQ 插件 README 是旧版、dsh-memory-native 的 `cordis.patch.yml` 还是 `intervalSec=120 / relevantCount=3` 的旧默认。已全量刷新，并把 `memory_watchdog.py` 补进套件。
- **1.3.9（本次）**：修构建回退。上一版 suite/patch/allinone 里混进了旧组件（suite 里的 QQ 插件缺 8766 鉴权加固、patch 里的 dsh-memory-native 是 12-14 的版本），已加构建闸门：包内关键文件必须与源码逐字节一致，否则构建直接中止。
- **1.3.8（本次）**：修分层口径（decision 归 L1 不再 30 天过时、L0 补 tags 判定）、AI 推断的重复加成封顶、8765 加 Host 校验、8766 去掉 `ACAO: *` 并校验来源，堵住「任意网页跨域停掉记忆服务」的洞。
- **1.3.7 / 套件 1.1.6（本次）**：记忆库接入**分层衰减**（合并 PAMI 设计）。L0 身份(3650天) / L1 长期(365) / L2 项目(30) / L3 事件(730) / L4 原文(3650) 各用不同半衰期；衰减从「最后一次被检索命中」起算，常被回忆的记忆保持新鲜；importance≥0.8 保底 0.6、≥0.6 保底 0.3；pinned 与 L0 永不衰减；只影响排序，不删数据。新增 `assertion` 区分用户陈述/AI 推断/外部事实，AI 推断的重要度封顶 0.55；审计表加触发器禁止 UPDATE/DELETE。
### 上一轮（2026-12-14）

- **1.3.6 / 套件 1.1.5（本次）**：修两个问题。① 控制台搜索结果每条显示两遍——数据库里 `summary` 常常就等于 `text`，前端把标题行和正文各渲染一次；已改成标题只取前 80 字。② 热重载加了数据库路径保护：重启记忆服务前先从 `/health` 读出当前库的绝对路径，用 `UNIFIED_MEMORY_DB` 钉死传给新进程，重启后再核对一遍。之前若解析错脚本路径，新进程会按自己旁边的 `data` 目录另建一个空库，看起来就是「记忆全没了」。
- **1.3.5（本次）**：一键包自带热重载。装完由 `热重载.ps1` 自动重启记忆服务、AstrBot、千问桥，让它们加载最新代码，不必重启整机也不用重装。DSH 插件例外——实测只改插件文件不会让 DSH 重新执行 `apply()`，只能在重启桌面版时加载，脚本会明确说明而不是假装已生效。
- **1.3.4 / 记忆插件 1.0.3（本次）**：记忆不再「每轮硬塞同样几条」，改为按本轮上下文自动匹配。查询会用本轮真实问题，纯追问（继续/改一下）沿用上一轮查询；已浮现的记忆在会话内锚定，每轮重新打分，仍相关就留着、不相关自然掉出（旧版是「注入过就永久排除」，导致后续轮次反而忘掉刚说过的事）；路径、端口、文件名等字面锚点参与加权；简报已覆盖更相关内容时不再硬凑补充段。另修 `/v1/context` 不返回 id 导致去重永远失效（同一条记忆在注入块里出现两次）。
- **1.3.3 / 记忆插件 1.0.2（本次）**：降低每轮注入的开销。注入块头原来是 `updated="<毫秒时间戳>"`，每次渲染都变，导致 system prompt 每轮都变、DeepSeek 前缀缓存全废；改为内容指纹 `rev="<sha1前8位>"`，内容不变就命中缓存。同时简报压到 2 条记忆 + 3 条待办、单条 70/48 字符，相关记忆 2 条 × 80 字符，并把 QQ 群闲聊蒸馏出的待办从上下文里剔掉。实测单轮注入 348 → 175 字符。
- **1.3.2 / 插件 1.0.2（本次）**：记忆库「管理」页的 8766 接口以前起来几秒就消失——`initialize()` 和后台循环的兜底会同时启动管理接口，两次并发都通过「还没启动」的检查，第二个 bind 撞车报 10048，失败分支又把成功那份引用清成 None。现在加锁串行化、成功才写回引用、并每 60 秒自检一次不在就重开。
- **Ollama 纳入守护**：12-14 12:49 Ollama 自动升级（0.40.21→0.40.22），12:50 主进程退出、12:52 装完没重启，11434 整整消失 4 个半小时无人发现。守护现在探 11434，5 分钟一轮，不通就按「含 bge-m3 且模型最全」的目录拉起。
### 上一轮（2026-12-13）

- **无窗口修复（1.3.1 / 补丁 1.1.2 / 自启 1.0.2）**：AstrBot 是控制台应用，venv 的 python.exe 会再起一个真正的 python 跑应用，那个子进程会带出黑色控制台窗口。现在守护脚本每轮巡检都会把它的可见窗口收掉（只隐藏窗口、不动进程），拉起后立即收；同时把 AstrBot 自身重启用的 `CREATE_NEW_CONSOLE` 改成 `CREATE_NO_WINDOW`，重启不再新开窗口。
- **记忆库 1.1.1**：修控制台「连不上记忆服务 / Failed to fetch」。根因是 8765 端口被重复实例抢占（探活超时被误判离线 → 每分钟补拉一个 → Windows 允许重复绑定同一端口）。改为独占绑定、探活走缓存（4.1s → 35ms）、看门狗按进程创建时间校验身份。
- **QQ 插件 1.0.1**：修显存门槛死循环。模型一加载空闲显存就掉到阈值下，于是永远判「显存不足」、总结无限推迟、QQ 记忆静默停写。模型已常驻时不再判。
- **千问桥 1.0.2**：修从被污染环境启动后无窗口。`ELECTRON_RUN_AS_NODE=1` 被继承会让客户端退化成纯 Node 模式（端口通、无窗口、随即退出），启动前剥离它。
- **开机自启 1.0.1**：新增 `pipeline_guard.py`，探 6199 / 5099，掉线就拉起，只拉起不杀、带冷却、无弹窗。

### 大文件（走网盘/U 盘，不在仓库）

| 文件 | 大小 | 说明 |
|---|---|---|
| `qq-memory-offline-v12.zip` | 4827.9 MB | 完整离线包（AstrBot + Ollama + 模型） |
| `qwen7b-kit.zip` | 4684 MB | 7B 模型离线包 |
| `osu-给朋友.zip` | 452.2 MB | 附录资源 |

超 GitHub 单文件 2 GB 限制。**文件名与校验值以 `BIG-FILES.sha256` 为准**（README 这里只是索引；两者对不上时改 README，别改清单）。

## 版本规则

- **MAJOR** 破坏性变更：配置不兼容、接口删除、需手动迁移数据
- **MINOR** 新增功能，向后兼容
- **PATCH** 修 bug，行为不变

## 怎么确认装的是哪版

1. 包内 `VERSION.txt`：`component` / `version` / `built` / `contains`
2. 记忆服务 `http://127.0.0.1:8765/health` 返回 `version`
3. 控制台左上角显示 `已连接 127.0.0.1:8765 · v1.1.0`

## 维护流程

```powershell
cd D:\DeepSeekWork\ai-memory-database

.\version.ps1 list                      # 看所有组件版本
.\version.ps1 bump ai-memory-suite patch # 升版本（patch/minor/major）
.\version.ps1 name ai-memory-suite      # 取标准包名
.\version.ps1 check                     # 校验仓库内 zip 命名
.\version.ps1 links                     # 输出全部下载直链
.\version.ps1 markdown                  # 输出 Markdown 链接（贴聊天用）
```

改完任何组件按顺序走，否则朋友拿到的是旧的：

1. 改源码
2. `.\version.ps1 bump <组件> patch`
3. 重打包，文件名用 `.\version.ps1 name <组件>`
4. 刷新 `CHECKSUMS.sha256`
5. `git push`
6. **把 `.\version.ps1 links` 的输出贴给用户**

## 校验

```powershell
Get-FileHash .\ai-memory-suite-v1.1.0.zip -Algorithm SHA256
```

对比 `CHECKSUMS.sha256`。

## 授权

个人使用。
