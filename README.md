# AI 记忆库 · 发布包

**版本规范**：语义化 `MAJOR.MINOR.PATCH`，包名 `<组件>-v<版本>.zip`。
唯一真源 [`VERSIONS.json`](VERSIONS.json)，工具 `.\version.ps1`。
改完组件必须：`bump` → 重打包 → 刷 `CHECKSUMS.sha256` → `push` → **附直链**。

## 下载（点开即下载）

### 发给朋友装这三个

| 装什么 | 直链 | 版本 | 大小 |
|---|---|---|---|
| **记忆库（底座，必装）** | [ai-memory-suite-v1.1.0.zip](https://github.com/DZQingya/ai-memory-database/raw/main/ai-memory-suite-v1.1.0.zip) | 1.1.0 | 4.9 MB |
| **DSH 插件** | [dsh-agent-plugins-v1.1.0.zip](https://github.com/DZQingya/ai-memory-database/raw/main/dsh-agent-plugins-v1.1.0.zip) | 1.1.0 | 46 KB |
| **千问办公桥** | [qw-bridge-v1.0.0.zip](https://github.com/DZQingya/ai-memory-database/raw/main/qw-bridge-v1.0.0.zip) | 1.0.0 | 86 KB |

### 按需

| 包 | 直链 | 版本 | 用途 |
|---|---|---|---|
| **DSH 会话分类（一键包）** | [dsh-session-organizer-kit-v1.0.0.zip](https://github.com/DZQingya/ai-memory-database/raw/main/dsh-session-organizer-kit-v1.0.0.zip) | 1.0.0 | 双击装好，对话按主题归组 |
| DSH 会话分类（单插件） | [dsh-session-organizer-v1.0.0.zip](https://github.com/DZQingya/ai-memory-database/raw/main/dsh-session-organizer-v1.0.0.zip) | 1.0.0 | 已在插件页手动装的人用 |
| 千问办公记忆插件 | [qwenwork-memory-plugin-v1.0.0.zip](https://github.com/DZQingya/ai-memory-database/raw/main/qwenwork-memory-plugin-v1.0.0.zip) | 1.0.0 | 让千问办公接入记忆库 |
| WorkBuddy 记忆插件 | [workbuddy-memory-native-v1.0.0.zip](https://github.com/DZQingya/ai-memory-database/raw/main/workbuddy-memory-native-v1.0.0.zip) | 1.0.0 | WorkBuddy 侧插件 |
| QQ 插件最小补丁 | [astrbot-plugin-qq-memory-v1.0.0.zip](https://github.com/DZQingya/ai-memory-database/raw/main/astrbot-plugin-qq-memory-v1.0.0.zip) | 1.0.0 | 只更新 QQ 插件 |
| 记忆库更新补丁 | [ai-memory-suite-patch-v1.1.0.zip](https://github.com/DZQingya/ai-memory-database/raw/main/ai-memory-suite-patch-v1.1.0.zip) | 1.1.0 | 已装离线版打补丁，可回滚 |
| 开机自启 | [qq-memory-autostart-v1.0.0.zip](https://github.com/DZQingya/ai-memory-database/raw/main/qq-memory-autostart-v1.0.0.zip) | 1.0.0 | 加开机自启 |
| 7-Zip 安装器 | [7zip-kit-v1.0.0.zip](https://github.com/DZQingya/ai-memory-database/raw/main/7zip-kit-v1.0.0.zip) | 1.0.0 | 解压大包用 |

### 大文件（走网盘/U 盘，不在仓库）

| 文件 | 大小 | 说明 |
|---|---|---|
| `ai-memory-suite-offline-v1.0.0.zip` | 4.7 GB | 完整离线包（AstrBot + Ollama + 模型） |
| `qwen7b-kit-v1.0.0.zip` | 4.7 GB | 7B 模型离线包 |

超 GitHub 单文件 2 GB 限制。校验值见 `BIG-FILES.sha256`。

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