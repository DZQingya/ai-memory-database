# AI 记忆库 · 发布包

**版本规范：语义化版本 `MAJOR.MINOR.PATCH`，所有包名形如 `<组件>-v<版本>.zip`。**
版本唯一真源：[`VERSIONS.json`](VERSIONS.json)。改版本用 `.\version.ps1 bump <组件> patch|minor|major`。

- MAJOR = 破坏性变更（配置不兼容、接口删除、需手动迁移）
- MINOR = 新增功能，向后兼容
- PATCH = 修 bug，行为不变

## 发给朋友用哪个包？

| 朋友要装什么 | 发这个 | 版本 | 大小 | 入口 |
|---|---|---|---|---|
| **记忆库（主推）** | `ai-memory-suite-v1.1.0.zip` | 1.1.0 | 4.9 MB | `一键安装.bat` |
| **DSH 插件** | `dsh-agent-plugins-v1.1.0.zip` | 1.1.0 | 46 KB | `安装插件.bat` |
| **千问办公桥** | `qw-bridge-v1.0.0.zip` | 1.0.0 | 86 KB | `1-安装.bat` |

三个包互不冲突，可都装。**记忆库是底座**，插件和桥都依赖 `http://127.0.0.1:8765`。

## 补丁与附属包

| 包 | 版本 | 大小 | 用途 |
|---|---|---|---|
| `ai-memory-suite-patch-v1.1.0.zip` | 1.1.0 | 261 KB | 已装离线版打补丁，自动备份可回滚 |
| `astrbot-plugin-qq-memory-v1.0.0.zip` | 1.0.0 | 23 KB | 只更新 QQ 插件的最小补丁 |
| `qq-memory-autostart-v1.0.0.zip` | 1.0.0 | 6 KB | 开机自启 |
| `7zip-kit-v1.0.0.zip` | 1.0.0 | 1.6 MB | 7-Zip 安装器（解压大包用） |

## 版本对照

每个包内都有 `VERSION.txt`，记录 `component` / `version` / `built` / `contains`。
安装后想确认装的是哪版，看这个文件；控制台左上角也会显示服务版本号。

## 大文件（不在仓库里）

| 文件 | 大小 | 说明 |
|---|---|---|
| `ai-memory-suite-offline-v1.0.0.zip` | 4.7 GB | 完整离线包（AstrBot + Ollama + 模型） |
| `qwen7b-kit-v1.0.0.zip` | 4.7 GB | 7B 模型离线安装包（U 盘用） |

超 GitHub 单文件 2 GB 限制，走网盘 / U 盘。校验值见 `BIG-FILES.sha256`。

## 维护流程

改完任何组件，按这个顺序走，否则朋友拿到的是旧的：

1. 改源码
2. `.\version.ps1 bump <组件> patch` （改了功能用 minor，破坏性用 major）
3. 重打包对应 zip，文件名用 `.\version.ps1 name <组件>` 取
4. 刷新 `CHECKSUMS.sha256`
5. `git push`

`.\version.ps1 check` 会校验仓库内所有 zip 命名是否合规。

---
