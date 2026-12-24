# version.ps1 — 统一版本号管理
#
# 唯一真源：同目录 VERSIONS.json
#
# 用法：
#   .\version.ps1 list                    列出所有组件与版本
#   .\version.ps1 get <组件>              取单个组件版本
#   .\version.ps1 bump <组件> patch|minor|major   升版本并回写
#   .\version.ps1 name <组件>             取该组件的标准包名
#   .\version.ps1 stamp <组件>            写 VERSION.txt 到指定目录
#   .\version.ps1 check                   校验仓库内 zip 命名是否合规

param(
    [Parameter(Mandatory = $false, Position = 0)]
    [string]$Action = "list",
    [Parameter(Position = 1)]
    [string]$Target = "",
    [Parameter(Position = 2)]
    [string]$Bump = "patch"
)

$ErrorActionPreference = "Stop"
$here = Split-Path -Parent $PSCommandPath
$manifestPath = Join-Path $here "VERSIONS.json"

if (-not (Test-Path $manifestPath)) { throw "缺少 VERSIONS.json：$manifestPath" }

function Get-Manifest {
    return (Get-Content $manifestPath -Raw -Encoding UTF8 | ConvertFrom-Json)
}

function Save-Manifest($m) {
    $m.updatedAt = (Get-Date -Format "yyyy-MM-dd")
    $json = $m | ConvertTo-Json -Depth 10
    [System.IO.File]::WriteAllText($manifestPath, $json, (New-Object System.Text.UTF8Encoding($false)))
}

function Get-StandardName($key, $version) {
    return "$key-v$version.zip"
}

function Invoke-Bump($old, $part) {
    $p = $old.Split(".")
    while ($p.Count -lt 3) { $p += "0" }
    $major = [int]$p[0]; $minor = [int]$p[1]; $patch = [int]$p[2]
    switch ($part) {
        "major" { $major++; $minor = 0; $patch = 0 }
        "minor" { $minor++; $patch = 0 }
        "patch" { $patch++ }
        default { throw "bump 只能是 patch / minor / major" }
    }
    return "$major.$minor.$patch"
}

$m = Get-Manifest

switch ($Action) {
    "list" {
        Write-Host ""
        Write-Host "  组件版本一览（真源：VERSIONS.json）" -ForegroundColor Cyan
        Write-Host ""
        Write-Host ("  {0,-32} {1,-10} {2}" -f "组件", "版本", "标准包名") -ForegroundColor DarkGray
        Write-Host ("  " + ("-" * 84)) -ForegroundColor DarkGray
        foreach ($p in $m.components.PSObject.Properties) {
            $c = $p.Value
            $name = Get-StandardName $p.Name $c.version
            Write-Host ("  {0,-32} {1,-10} {2}" -f $p.Name, $c.version, $name)
        }
        Write-Host ""
        Write-Host "  规则：$($m.semver)" -ForegroundColor DarkGray
        Write-Host "    MAJOR = $($m.semverRule.MAJOR)" -ForegroundColor DarkGray
        Write-Host "    MINOR = $($m.semverRule.MINOR)" -ForegroundColor DarkGray
        Write-Host "    PATCH = $($m.semverRule.PATCH)" -ForegroundColor DarkGray
        Write-Host ""
    }

    "get" {
        if (-not $Target) { throw "用法：version.ps1 get <组件>" }
        $c = $m.components.$Target
        if (-not $c) { throw "没有这个组件：$Target" }
        Write-Output $c.version
    }

    "name" {
        if (-not $Target) { throw "用法：version.ps1 name <组件>" }
        $c = $m.components.$Target
        if (-not $c) { throw "没有这个组件：$Target" }
        Write-Output (Get-StandardName $Target $c.version)
    }

    "bump" {
        if (-not $Target) { throw "用法：version.ps1 bump <组件> patch|minor|major" }
        $c = $m.components.$Target
        if (-not $c) { throw "没有这个组件：$Target" }
        $old = $c.version
        $new = Invoke-Bump $old $Bump
        $c.version = $new
        $c.archive = Get-StandardName $Target $new
        Save-Manifest $m
        Write-Host ""
        Write-Host "  $Target : $old -> $new ($Bump)" -ForegroundColor Green
        Write-Host "  新包名：$($c.archive)" -ForegroundColor Gray
        Write-Host ""
        Write-Host "  记得重打包并刷新 CHECKSUMS.sha256" -ForegroundColor Yellow
        Write-Host ""
    }

    "stamp" {
        if (-not $Target) { throw "用法：version.ps1 stamp <组件> [-Dir <目录>]" }
        $c = $m.components.$Target
        if (-not $c) { throw "没有这个组件：$Target" }
        $outDir = if ($Bump -and $Bump -ne "patch") { $Bump } else { $here }
        $lines = @(
            "component=$Target"
            "version=$($c.version)"
            "displayName=$($c.displayName)"
            "built=$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss K')"
            "semver=$($m.semver)"
        )
        $p = Join-Path $outDir "VERSION.txt"
        [System.IO.File]::WriteAllLines($p, $lines, (New-Object System.Text.UTF8Encoding($false)))
        Write-Host "已写入 $p" -ForegroundColor Green
    }

    "check" {
        Write-Host ""
        Write-Host "  校验仓库内 zip 命名" -ForegroundColor Cyan
        Write-Host ""
        $expected = @{}
        foreach ($p in $m.components.PSObject.Properties) {
            $expected[(Get-StandardName $p.Name $p.Value.version)] = $p.Name
        }
        $bad = 0
        $found = @()
        foreach ($z in (Get-ChildItem $here -File -Filter "*.zip")) {
            $found += $z.Name
            if ($expected.ContainsKey($z.Name)) {
                Write-Host ("  [合规] {0}" -f $z.Name) -ForegroundColor Green
            } else {
                Write-Host ("  [不合规] {0}" -f $z.Name) -ForegroundColor Yellow
                $bad++
            }
        }
        if ($found.Count -eq 0) { Write-Host "  （仓库里没有 zip）" -ForegroundColor DarkGray }
        Write-Host ""
        if ($bad -eq 0) {
            Write-Host "  全部合规 ✓" -ForegroundColor Green
        } else {
            Write-Host "  $bad 个包命名不合规，标准格式：<组件名>-v<MAJOR.MINOR.PATCH>.zip" -ForegroundColor Yellow
            exit 1
        }
        Write-Host ""
    }

    "links" {
        $base = "https://github.com/DZQingya/ai-memory-database/raw/main"
        Write-Host ""
        Write-Host "  下载直链（点开即下载）" -ForegroundColor Cyan
        Write-Host ""
        foreach ($p in $m.components.PSObject.Properties) {
            $c = $p.Value
            if ($c.bigFile) { continue }
            # 有 archive 字段就以它为准（memory-desktop 这类不是 zip，是 .exe）
            $name = if ($c.archive) { $c.archive } else { Get-StandardName $p.Name $c.version }
            $label = if ($c.displayName) { $c.displayName } else { $p.Name }
            $exists = Test-Path (Join-Path $here $name)
            $mark = if ($exists) { "" } else { "  (本地未生成)" }
            Write-Host ("  {0,-34} v{1}" -f $label, $c.version)
            Write-Host ("    {0}/{1}{2}" -f $base, $name, $mark) -ForegroundColor Green
        }
        Write-Host ""
        Write-Host "  仓库首页：https://github.com/DZQingya/ai-memory-database" -ForegroundColor Gray
        Write-Host ""
    }

    "markdown" {
        $base = "https://github.com/DZQingya/ai-memory-database/raw/main"
        foreach ($p in $m.components.PSObject.Properties) {
            $c = $p.Value
            if ($c.bigFile) { continue }
            $name = if ($c.archive) { $c.archive } else { Get-StandardName $p.Name $c.version }
            $label = if ($c.displayName) { $c.displayName } else { $p.Name }
            Write-Output ("- [{0} v{1}]({2}/{3})" -f $label, $c.version, $base, $name)
        }
    }
    default {
        Write-Host "未知操作：$Action" -ForegroundColor Red
        Write-Host "可用：list / get / name / bump / stamp / check / links / markdown" -ForegroundColor Gray
        exit 1
    }
}
