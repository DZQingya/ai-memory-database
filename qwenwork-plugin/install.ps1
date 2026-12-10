# 统一记忆库 · 千问办公插件 安装器
#
# 用法：
#   powershell -ExecutionPolicy Bypass -File install.ps1
#   powershell -ExecutionPolicy Bypass -File install.ps1 -DryRun
#   powershell -ExecutionPolicy Bypass -File install.ps1 -MemoryDir "D:\你的\unified-ai-memory"
#
# 做的事：
#   1. 自动探测 python.exe 和 mcp_server.py
#   2. 用探测结果把 .tpl 模板生成真正的 .mcp.json / qoder-hooks.json
#   3. 复制到千问办公的每一个身份目录（组织 / 个人各一份）
#
# 不写注册表、不改系统设置、不动千问办公自己的文件。

param(
    [string]$MemoryDir = "",
    [string]$MemoryUrl = "http://127.0.0.1:8765",
    [string]$Agent = "qwen",
    [switch]$DryRun
)

$ErrorActionPreference = "Stop"
$here = Split-Path -Parent $PSCommandPath

function Say($m, $c = "Gray") { Write-Host $m -ForegroundColor $c }
function Ok($m) { Say "    [OK] $m" "Green" }
function Warn2($m) { Say "    [!!] $m" "Yellow" }

Say ""
Say "  ============================================" "Cyan"
Say "   统一记忆库 · 千问办公插件 安装" "Cyan"
if ($DryRun) { Say "   （演练模式，不会写盘）" "Yellow" }
Say "  ============================================" "Cyan"
Say ""

# ---------- 1) 找 python.exe ----------
Say "==> 1/4 查找 Python"
$python = ""
$candidates = @()
$localApp = $env:LOCALAPPDATA
# 优先真实安装目录：WindowsApps 下的是应用商店占位存根，跑不起来
if ($localApp) {
    foreach ($d in @("Python\pythoncore-3.14-64", "Python\pythoncore-3.13-64", "Python\pythoncore-3.12-64",
                     "Python\pythoncore-3.11-64", "Programs\Python\Python313", "Programs\Python\Python312",
                     "Programs\Python\Python311")) {
        $candidates += (Join-Path $localApp "$d\python.exe")
    }
}
foreach ($c in @("C:\Python313\python.exe", "C:\Python312\python.exe", "C:\Python311\python.exe")) { $candidates += $c }
foreach ($cmd in @("python.exe", "python3.exe")) {
    $found = Get-Command $cmd -ErrorAction SilentlyContinue
    if ($found) { $candidates += $found.Source }
}

foreach ($c in $candidates) {
    if (-not $c -or -not (Test-Path $c)) { continue }
    if ($c -like "*\WindowsApps\*") { continue }   # 占位存根，跳过
    # 真能跑才算
    try {
        $v = & $c --version 2>&1
        if ($LASTEXITCODE -eq 0 -and "$v" -match "Python\s+3\.(\d+)") { $python = $c; break }
    } catch { }
}
if (-not $python) {
    Warn2 "没找到可用的 python.exe（已排除应用商店占位存根）。"
    Say "         请装 Python 3.10+，装的时候勾选 Add to PATH。" "DarkGray"
    exit 1
}
Ok "Python: $python"

# ---------- 2) 找 mcp_server.py ----------
Say ""
Say "==> 2/4 查找 mcp_server.py（记忆库服务端）"
$mcp = ""
if ($MemoryDir) {
    $p = Join-Path $MemoryDir "mcp_server.py"
    if (Test-Path $p) { $mcp = $p }
}
if (-not $mcp) {
    $guesses = @(
        "D:\Documents\Codex\2026-11-22\unified-ai-memory\mcp_server.py",
        (Join-Path $env:USERPROFILE "unified-ai-memory\mcp_server.py"),
        (Join-Path $env:USERPROFILE "Documents\unified-ai-memory\mcp_server.py"),
        "C:\unified-ai-memory\mcp_server.py",
        "D:\unified-ai-memory\mcp_server.py"
    )
    foreach ($g in $guesses) {
        if (Test-Path $g) { $mcp = $g; break }
    }
}
if (-not $mcp) {
    Warn2 "没找到 mcp_server.py。请用 -MemoryDir 指定 unified-ai-memory 目录，例如："
    Say '         -MemoryDir "D:\DeepSeekWork\unified-ai-memory"' "DarkGray"
    exit 1
}
Ok "MCP server: $mcp"

# ---------- 3) 找千问办公身份目录 ----------
Say ""
Say "==> 3/4 查找千问办公插件目录"
$identityRoot = Join-Path $env:USERPROFILE ".qwenworkcn\v2\1\identities"
$targets = @()
if (Test-Path $identityRoot) {
    foreach ($id in Get-ChildItem $identityRoot -Directory -ErrorAction SilentlyContinue) {
        $targets += (Join-Path $id.FullName "plugins-custom\unified-memory")
    }
}
if ($targets.Count -eq 0) {
    Warn2 "没找到千问办公的身份目录：$identityRoot"
    Say "         请先启动一次千问办公（它会自动创建该目录），再重新运行本脚本。" "DarkGray"
    exit 1
}
Ok "找到 $($targets.Count) 个身份目录"

# ---------- 4) 生成配置并安装 ----------
Say ""
Say "==> 4/4 生成配置并安装"

$mcpTpl = Join-Path $here ".mcp.json.tpl"
$hookTpl = Join-Path $here ".qoder-plugin\qoder-hooks.json.tpl"
if (-not (Test-Path $mcpTpl)) { Warn2 "缺少模板 .mcp.json.tpl"; exit 1 }
if (-not (Test-Path $hookTpl)) { Warn2 "缺少模板 qoder-hooks.json.tpl"; exit 1 }

function Render($tplPath) {
    $t = [System.IO.File]::ReadAllText($tplPath, [System.Text.Encoding]::UTF8)
    # 用字面 Replace 而不是 -replace：后者的替换串里反斜杠是字面的，
    # 写 '\\\\' 会得到四个反斜杠，JSON 里就是错的路径。
    $pyEsc = $python.Replace('\', '\\')
    $mcpEsc = $mcp.Replace('\', '\\')
    $t = $t.Replace("{{PYTHON}}", $pyEsc)
    $t = $t.Replace("{{MCP_SERVER}}", $mcpEsc)
    $t = $t.Replace("{{MEMORY_URL}}", $MemoryUrl)
    $t = $t.Replace("{{AGENT}}", $Agent)
    return $t
}

$mcpJson = Render $mcpTpl
$hookJson = Render $hookTpl

try { $null = $mcpJson | ConvertFrom-Json } catch { Warn2 ".mcp.json 生成后不是合法 JSON，已中止"; exit 1 }
try { $null = $hookJson | ConvertFrom-Json } catch { Warn2 "qoder-hooks.json 生成后不是合法 JSON，已中止"; exit 1 }
Ok "模板渲染完成，JSON 校验通过"

# 自带文件全部复制过去，再写入生成的配置
$skipNames = @(".mcp.json.tpl", "qoder-hooks.json.tpl", "install.ps1", ".git", ".gitignore")
foreach ($dst in $targets) {
    if ($DryRun) {
        Say "    [预览] $dst" "DarkGray"
        continue
    }
    try {
        if (Test-Path $dst) { Remove-Item $dst -Recurse -Force }
        New-Item -ItemType Directory -Force -Path $dst | Out-Null
        foreach ($f in Get-ChildItem $here -Recurse -File) {
            $rel = $f.FullName.Substring($here.Length).TrimStart('\')
            if ($skipNames -contains $rel) { continue }
            if ($f.Name -like "*.tpl") { continue }
            $target = Join-Path $dst $rel
            $dir = Split-Path -Parent $target
            if (-not (Test-Path $dir)) { New-Item -ItemType Directory -Force -Path $dir | Out-Null }
            Copy-Item $f.FullName $target -Force
        }
        [System.IO.File]::WriteAllText((Join-Path $dst ".mcp.json"), $mcpJson, (New-Object System.Text.UTF8Encoding($false)))
        [System.IO.File]::WriteAllText((Join-Path $dst ".qoder-plugin\qoder-hooks.json"), $hookJson, (New-Object System.Text.UTF8Encoding($false)))
        Ok "已安装 -> $dst"
    } catch {
        Warn2 "安装到 $dst 失败：$($_.Exception.Message)"
    }
}

Say ""
if ($DryRun) {
    Say "  演练结束，未改动任何文件。" "Yellow"
} else {
    Say "  安装完成。" "Green"
    Say ""
    Say "  下一步：" "Yellow"
    Say "    · 重启千问办公（或用桌面的调试快捷方式启动）" "Gray"
    Say "    · 新开一个对话，问它「你还记得我之前说过什么吗」" "Gray"
    Say "    · 若记忆库没启动，先跑 unified-ai-memory\launch_service.py" "Gray"
}
Say ""