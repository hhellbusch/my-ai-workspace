#!/usr/bin/env python3
"""Benchmark a running llama-server (OpenAI-compatible) the same way every time.

Measures, against a server that is already up:
  1. Context: a needle (one fact) placed mid-way in real workspace prose, at
     increasing prompt sizes up to the server's n_ctx. Records prefill and
     decode speed from llama-server's own `timings`, and whether the answer
     contains the needle.
  2. Decode speed on a short prompt.
  3. Fixed probes from a directory of *.md prompts. Answers are saved for
     grading; nothing is scored here.

VRAM and GTT (sysfs, AMD) and MemAvailable are sampled every 2 s during the run.

Standard library only. Usage:
  python3 -I scripts/llm-bench.py --label qwen4-vulkan --out DIR \
      [--base-url http://127.0.0.1:8080] [--sizes 2000,16000,32000,64000,100000] \
      [--probes DIR] [--filler-root .] [--no-think]
"""

import argparse
import glob
import json
import os
import threading
import time
import urllib.request
from pathlib import Path

NEEDLE = "The locker code for the Saitama dojo storage room is 7Q-4419-KESA."
QUESTION = (
    "Somewhere in the material above is a sentence giving the locker code for the "
    "Saitama dojo storage room. What is that code? Reply with the code only."
)
NEEDLE_ANSWER = "7Q-4419-KESA"


def http(base, path, body=None, timeout=3600):
    data = json.dumps(body).encode() if body is not None else None
    req = urllib.request.Request(
        base + path, data=data, headers={"Content-Type": "application/json"}
    )
    with urllib.request.urlopen(req, timeout=timeout) as resp:
        return json.loads(resp.read())


def vram_dir():
    for d in sorted(glob.glob("/sys/class/drm/card*/device")):
        if os.path.exists(d + "/mem_info_vram_used"):
            return d
    return None


class Sampler(threading.Thread):
    """Samples VRAM used and MemAvailable (MiB) until stopped."""

    def __init__(self, path):
        super().__init__(daemon=True)
        self.path, self.stop_flag, self.peak = path, threading.Event(), {}
        self.dev = vram_dir()

    def run(self):
        with open(self.path, "w") as f:
            f.write("t,vram_used_mib,gtt_used_mib,mem_available_mib\n")
            t0 = time.time()
            while not self.stop_flag.is_set():
                vram = int(open(self.dev + "/mem_info_vram_used").read()) // 2**20 if self.dev else -1
                # GTT is system RAM the GPU maps when VRAM runs out (Vulkan spills here).
                gtt = int(open(self.dev + "/mem_info_gtt_used").read()) // 2**20 if self.dev else -1
                avail = next(
                    int(line.split()[1]) // 1024
                    for line in open("/proc/meminfo")
                    if line.startswith("MemAvailable")
                )
                self.peak["vram_used_mib"] = max(self.peak.get("vram_used_mib", 0), vram)
                self.peak["gtt_used_mib"] = max(self.peak.get("gtt_used_mib", 0), gtt)
                self.peak["mem_available_min_mib"] = min(
                    self.peak.get("mem_available_min_mib", 10**9), avail
                )
                f.write(f"{time.time() - t0:.1f},{vram},{gtt},{avail}\n")
                f.flush()
                self.stop_flag.wait(2)


def filler_corpus(root):
    """Real prose from the workspace: docs/ and library/ markdown, stable order."""
    parts = []
    for pattern in ("docs/**/*.md", "library/*.md"):
        for p in sorted(Path(root).glob(pattern)):
            try:
                parts.append(p.read_text(errors="ignore"))
            except OSError:
                pass
    return "\n\n".join(parts)


def build_prompt(base, corpus, target_tokens):
    """Cut the corpus to ~target tokens (measured with the server's tokenizer),
    with the needle inserted half-way."""
    chars = target_tokens * 4
    for _ in range(6):
        text = corpus[:chars]
        n = len(http(base, "/tokenize", {"content": text})["tokens"])
        if abs(n - target_tokens) / target_tokens < 0.03:
            break
        chars = int(chars * target_tokens / max(n, 1))
    mid = len(text) // 2
    cut = text.rfind("\n", 0, mid)
    cut = cut if cut > 0 else mid
    return text[:cut] + "\n" + NEEDLE + "\n" + text[cut:], n


def chat(base, content, max_tokens, think):
    body = {
        "messages": [{"role": "user", "content": content}],
        "max_tokens": max_tokens,
        "temperature": 0.6,
        "cache_prompt": False,
    }
    if not think:
        body["chat_template_kwargs"] = {"enable_thinking": False}
    t0 = time.time()
    r = http(base, "/v1/chat/completions", body)
    wall = time.time() - t0
    msg = r["choices"][0]["message"]
    return {
        "wall_s": round(wall, 1),
        "timings": r.get("timings", {}),
        "usage": r.get("usage", {}),
        "content": msg.get("content") or "",
        "reasoning": msg.get("reasoning_content") or "",
        "finish_reason": r["choices"][0].get("finish_reason"),
    }


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--base-url", default="http://127.0.0.1:8080")
    ap.add_argument("--label", required=True)
    ap.add_argument("--out", required=True)
    ap.add_argument("--sizes", default="2000,16000,32000,64000,100000")
    ap.add_argument("--probes")
    ap.add_argument("--filler-root", default=".")
    ap.add_argument("--no-think", action="store_true", help="disable thinking for needle and decode tests")
    a = ap.parse_args()

    out = Path(a.out) / a.label
    out.mkdir(parents=True, exist_ok=True)
    base = a.base_url.rstrip("/")
    props = http(base, "/props")
    n_ctx = props.get("default_generation_settings", {}).get("n_ctx") or props.get("n_ctx")
    result = {"label": a.label, "n_ctx": n_ctx, "model": props.get("model_path"), "needle": [], "probes": []}
    print(f"[{a.label}] n_ctx={n_ctx}")

    sampler = Sampler(out / "memory.csv")
    sampler.start()
    try:
        r = chat(base, "Write a 300-word explanation of how a hash map works.", 400, think=not a.no_think)
        result["decode"] = {"tg_tok_s": r["timings"].get("predicted_per_second"), "predicted_n": r["timings"].get("predicted_n")}
        print(f"[{a.label}] decode {result['decode']}")

        corpus = filler_corpus(a.filler_root)
        for size in [int(s) for s in a.sizes.split(",")]:
            if n_ctx and size + 2500 > n_ctx:
                print(f"[{a.label}] skip {size}: exceeds n_ctx {n_ctx}")
                result["needle"].append({"target": size, "skipped": f"n_ctx {n_ctx}"})
                continue
            prompt, n = build_prompt(base, corpus, size)
            r = chat(base, prompt + "\n\n" + QUESTION, 2048, think=not a.no_think)
            found = NEEDLE_ANSWER in r["content"]
            row = {
                "target": size, "prompt_tokens": r["timings"].get("prompt_n"),
                "pp_tok_s": r["timings"].get("prompt_per_second"),
                "tg_tok_s": r["timings"].get("predicted_per_second"),
                "wall_s": r["wall_s"], "found": found, "answer": r["content"][:200],
            }
            result["needle"].append(row)
            print(f"[{a.label}] needle {row}")

        if a.probes:
            for p in sorted(Path(a.probes).glob("*.md")):
                text = p.read_text()
                if p.name == "README.md" or "<!-- prompt -->" not in text:
                    continue
                prompt = text.split("<!-- prompt -->", 1)[-1].split("<!-- expected -->", 1)[0].strip()
                r = chat(base, prompt, 8192, think=True)
                (out / f"probe-{p.stem}.md").write_text(
                    f"# {p.stem} — {a.label}\n\n## Answer\n\n{r['content']}\n\n"
                    f"## Reasoning ({len(r['reasoning'])} chars)\n\n{r['reasoning'][:6000]}\n"
                )
                result["probes"].append({"probe": p.stem, "wall_s": r["wall_s"], "finish": r["finish_reason"],
                                         "tg_tok_s": r["timings"].get("predicted_per_second"),
                                         "completion_tokens": r["usage"].get("completion_tokens")})
                print(f"[{a.label}] probe {p.stem}: {r['wall_s']}s, finish={r['finish_reason']}")
    finally:
        sampler.stop_flag.set()
        sampler.join()
        result["memory_peak"] = sampler.peak
        (out / "result.json").write_text(json.dumps(result, indent=2))
        print(f"[{a.label}] memory peak {sampler.peak}")


if __name__ == "__main__":
    main()
