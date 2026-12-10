# -*- coding: utf-8 -*-
"""千问办公（QwenWorkCN）统一记忆库插件 · Hook 入口。

设计原则：
1. 绝不阻断。任何异常都输出 {} 并 exit 0，记忆库挂了不能拖累聊天。
2. 只读优先。SessionStart / UserPromptSubmit 只注入上下文，不写记忆。
3. 快。每个 hook 都有硬超时，超时直接放行。

支持的事件（由 qoder-hooks.json 传入或从 payload.hook_event_name 读取）：
    SessionStart      -> 注入长期记忆简报 + 硬性记忆规则提醒
    UserPromptSubmit  -> 按当前提问检索相关记忆并注入
"""
import json
import os
import sys
import urllib.parse
import urllib.request

BASE = (os.environ.get("UNIFIED_MEMORY_URL") or "http://127.0.0.1:8765").rstrip("/")
AGENT = os.environ.get("UNIFIED_MEMORY_AGENT") or "qwen"
TRACE = os.path.join(os.environ.get("TEMP") or ".", "qwenwork-memory-hook.log")
CONNECT_TIMEOUT = float(os.environ.get("UNIFIED_MEMORY_HOOK_TIMEOUT") or "6")
MAX_CONTEXT_CHARS = 1600

RULES = (
    "【记忆库使用规则】\n"
    "1. 涉及用户的习惯、环境、配置、在做的项目、客观事实、本机特有约定时，"
    "先用 memory_search 检索，别让用户重复讲。\n"
    "2. 确认了稳定的偏好/决定/项目事实后，用 memory_remember 写一条，importance 给 0.8 以上。\n"
    "3. 同一信息在对话里出现两次及以上，必须再写一次，不得以「已经记过」跳过。\n"
    "4. 绝不写入密码、API Key、Token、验证码、私钥。\n"
)


def _trace(msg):
    """留痕，便于确认 hook 到底有没有被宿主调用。失败静默。"""
    try:
        import time
        if os.path.exists(TRACE) and os.path.getsize(TRACE) > 512 * 1024:
            os.remove(TRACE)
        with open(TRACE, "a", encoding="utf-8") as fh:
            fh.write("%s %s\n" % (time.strftime("%Y-%m-%d %H:%M:%S"), msg))
    except Exception:
        pass


def _get(path, params=None):
    url = BASE + path
    if params:
        url += "?" + urllib.parse.urlencode(params, doseq=True)
    req = urllib.request.Request(url, headers={"Accept": "application/json"})
    with urllib.request.urlopen(req, timeout=CONNECT_TIMEOUT) as resp:
        return json.loads(resp.read().decode("utf-8"))


def _trim(text, limit=MAX_CONTEXT_CHARS):
    text = (text or "").strip()
    if len(text) <= limit:
        return text
    return text[: limit - 1] + "…"


def _clip(value, limit):
    value = " ".join((value or "").split())
    return value if len(value) <= limit else value[: limit - 1] + "…"


def _repeat_mark(item):
    """重复次数标记。同一件事被反复强调时让模型看见「×N」，便于优先遵守。"""
    try:
        count = int(item.get("repeat_count") or 1)
    except Exception:
        return ""
    return " ×%d" % count if count > 1 else ""


def build_session_brief(cwd):
    """开场简报：长期记忆 + 待办 + 其他 Agent 最近动作。"""
    data = _get("/v1/context", {"agent": AGENT, "project": cwd})
    lines = []

    memories = data.get("memories") or []
    if memories:
        lines.append("【长期记忆】")
        for item in memories[:8]:
            kind = item.get("kind") or "note"
            lines.append(f"- [{kind}{_repeat_mark(item)}] {_clip(item.get('text'), 160)}")

    tasks = data.get("open_tasks") or []
    if tasks:
        lines.append("【未完成待办】")
        for item in tasks[:5]:
            lines.append(f"- {_clip(item.get('text'), 140)}")

    others = data.get("recent_from_others") or []
    if others:
        lines.append("【其他 AI 最近动作】")
        for item in others[:4]:
            who = item.get("agent") or "?"
            lines.append(f"- {who}: {_clip(item.get('text'), 120)}")

    if not lines:
        return ""
    return _trim(RULES + "\n" + "\n".join(lines))


def build_prompt_context(prompt, cwd):
    """按当前提问检索相关记忆。"""
    prompt = (prompt or "").strip()
    if len(prompt) < 2:
        return ""
    params = {"q": prompt[:400], "limit": 5, "min_score": 0.45, "expand": 0}
    if cwd:
        params["project"] = cwd
    results = _get("/v1/search", params).get("results") or []
    if not results:
        return ""
    lines = ["【相关记忆（按当前问题检索）】"]
    for item in results[:5]:
        kind = item.get("kind") or "note"
        lines.append(f"- [{kind}{_repeat_mark(item)}] {_clip(item.get('text'), 180)}")
    return _trim("\n".join(lines))


def main(argv):
    try:
        raw = sys.stdin.read()
    except Exception:
        raw = ""

    payload = {}
    if raw.strip():
        try:
            payload = json.loads(raw)
        except Exception:
            payload = {}
    if not isinstance(payload, dict):
        payload = {}

    event = (argv[1] if len(argv) > 1 else "") or payload.get("hook_event_name") or ""
    cwd = payload.get("cwd") or os.environ.get("QODER_PROJECT_DIR") or ""

    additional = ""
    try:
        if event == "SessionStart":
            additional = build_session_brief(cwd)
        elif event == "UserPromptSubmit":
            additional = build_prompt_context(payload.get("prompt"), cwd)
    except Exception:
        # 记忆库不可用：静默放行，绝不打断对话
        additional = ""

    if additional:
        out = {
            "hookSpecificOutput": {
                "hookEventName": event,
                "additionalContext": additional,
            }
        }
    else:
        out = {}

    _trace("%s cwd=%s injected=%d chars" % (event or "?", cwd, len(additional)))
    sys.stdout.write(json.dumps(out, ensure_ascii=False))
    sys.stdout.flush()
    return 0


if __name__ == "__main__":
    try:
        sys.exit(main(sys.argv))
    except Exception:
        # 最后一道保险：无论发生什么都不要影响宿主
        try:
            sys.stdout.write("{}")
            sys.stdout.flush()
        except Exception:
            pass
        sys.exit(0)
