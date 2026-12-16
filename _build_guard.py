# -*- coding: utf-8 -*-
"""构建闸门：发布包里的关键文件必须与源码逐字节一致。

为什么需要它（2026-12-17 的教训）：

    包打出来之后，CHECKSUMS.sha256 会照常刷新，verify 脚本校验的是
    「zip 内文件 ↔ CHECKSUMS」，两者永远自洽。于是「自检通过 + 版本号已升 +
    内容还是旧代码」这种情况完全隐形。实际情况是 suite 1.1.7 和 patch 1.1.8
    里还躺着 4 天前的 QQ 插件（少了 8766 鉴权加固）、patch 里躺着 12-14 的
    dsh-memory-native（装了会把插件降级）、dsh-memory-native 独立包和
    dsh-agent-plugins 里的插件也都落后于源码。

闸门判据是「zip 内文件 ↔ 源码」，与包内前缀无关。

用法：
    python _build_guard.py                       # 校验仓库里所有 zip
    python _build_guard.py path/to/x.zip ...     # 只校验指定包
    from _build_guard import assert_fresh        # 构建脚本里调用
"""
from __future__ import annotations

import hashlib
import zipfile
from pathlib import Path

MEM = Path(r"D:\Documents\Codex\2026-11-22\unified-ai-memory")
QQ = Path(r"D:\DeepSeekWork\qq-memory-offline\astrbot\core\data\plugins\astrbot_plugin_qq_memory")
DSH = Path(r"D:\DeepSeekWork\dsh-memory-native")

# 包内相对路径 -> (源码, 后备匹配：这些包里的同名根级文件也算)
SOURCES: dict[str, tuple[Path, frozenset[str]]] = {
    "memory_service.py": (MEM / "memory_service.py", frozenset()),
    "dashboard.html": (MEM / "dashboard.html", frozenset()),
    "astrbot_plugin_qq_memory/main.py": (QQ / "main.py", frozenset({"astrbot-plugin-qq-memory"})),
    "dsh-memory-native/index.js": (DSH / "index.js", frozenset({"dsh-memory-native"})),
}

# 每个包必须包含的关键文件（缺了也算失败，防止「新包不含该文件」被静默放过）
REQUIRED: dict[str, tuple[str, ...]] = {
    "ai-memory-suite": ("memory_service.py", "dashboard.html", "astrbot_plugin_qq_memory/main.py"),
    "ai-memory-suite-patch": ("memory_service.py", "dashboard.html", "dsh-memory-native/index.js"),
    "ai-memory-allinone": ("memory_service.py", "dashboard.html", "astrbot_plugin_qq_memory/main.py",
                           "dsh-memory-native/index.js"),
    "dsh-agent-plugins": ("dsh-memory-native/index.js",),
    "dsh-memory-native": ("dsh-memory-native/index.js",),
    "astrbot-plugin-qq-memory": ("astrbot_plugin_qq_memory/main.py",),
}


def _sha(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def component_of(zip_name: str) -> str | None:
    """从文件名认出组件名：ai-memory-suite-v1.1.8.zip -> ai-memory-suite。

    按名字长度倒序匹配，避免 ai-memory-suite 抢先匹配 ai-memory-suite-patch。
    """
    for name in sorted(REQUIRED, key=len, reverse=True):
        if zip_name.startswith(name + "-v"):
            return name
    return None


def _key_for(name: str, component: str | None) -> str | None:
    """这个 zip 内路径对应哪个源文件。"""
    for key, (_src, root_alias) in SOURCES.items():
        if name == key or name.endswith("/" + key):
            return key
        # 独立插件包把 index.js / main.py 放在根级
        if component in root_alias:
            base = key.rsplit("/", 1)[-1]
            if name == base:
                return key
    return None


def assert_fresh(zip_path: Path, component: str | None = None) -> list[str]:
    """校验一个包；不一致直接 SystemExit。返回校验过的文件清单。"""
    component = component or component_of(zip_path.name)
    checked: list[str] = []
    hit: set[str] = set()
    with zipfile.ZipFile(zip_path) as z:
        for name in z.namelist():
            if name.endswith("/"):
                continue
            norm = name.replace("\\", "/")
            key = _key_for(norm, component)
            if key is None:
                continue
            src = SOURCES[key][0]
            if not src.exists():
                raise SystemExit(f"BUILD ABORT: 源码缺失 {src}")
            got = _sha(z.read(name))
            want = _sha(src.read_bytes())
            if got != want:
                raise SystemExit(
                    f"BUILD ABORT: {zip_path.name}:{norm}\n"
                    f"  包内 sha256={got[:16]}\n"
                    f"  源码 sha256={want[:16]}  ({src})"
                )
            checked.append(norm)
            hit.add(key)
    if component and component in REQUIRED:
        missing = [k for k in REQUIRED[component] if k not in hit]
        if missing:
            raise SystemExit(f"BUILD ABORT: {zip_path.name} 缺少关键文件 {missing}")
    return checked


if __name__ == "__main__":
    import sys

    repo = Path(r"D:\DeepSeekWork\ai-memory-database")
    targets = sys.argv[1:] or [str(p) for p in sorted(repo.glob("*.zip"))]
    bad = 0
    for t in targets:
        p = Path(t)
        comp = component_of(p.name)
        try:
            files = assert_fresh(p, comp)
            note = f"{len(files)} 个关键文件与源码一致" if files else "不含关键文件（跳过）"
            print(f"OK    {p.name:44s} {note}")
        except SystemExit as exc:
            bad += 1
            print(str(exc))
    print(f"\n{'全部通过' if bad == 0 else f'{bad} 个包与源码不一致'}")
    sys.exit(1 if bad else 0)