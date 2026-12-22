#!/usr/bin/env python3
"""Validate local documentation links and the browser script without dependencies."""
from html.parser import HTMLParser
from pathlib import Path
import re
import subprocess
import tempfile
import sys
from urllib.parse import unquote

ROOT = Path(__file__).resolve().parents[1]
errors = []

def check_target(source: Path, target: str) -> None:
    target = target.strip()
    if not target or target.startswith(("#", "https://", "http://", "mailto:", "data:")):
        return
    target = target.split("#", 1)[0].split("?", 1)[0]
    if not target:
        return
    candidate = (source.parent / unquote(target)).resolve()
    if not candidate.exists():
        errors.append(f"{source.relative_to(ROOT)} -> missing {target}")

class Links(HTMLParser):
    def __init__(self, source: Path):
        super().__init__()
        self.source = source
    def handle_starttag(self, tag, attrs):
        for key, value in attrs:
            if key in ("href", "src") and value:
                check_target(self.source, value)

for source in ROOT.rglob("*.md"):
    if any(part in (".git", ".venv", "node_modules") for part in source.parts):
        continue
    text = source.read_text(encoding="utf-8")
    for match in re.finditer(r"!?\[[^\]]*\]\(([^)]+)\)", text):
        target = match.group(1).strip().split()[0].strip("<>")
        check_target(source, target)

html_file = ROOT / "index.html"
parser = Links(html_file)
parser.feed(html_file.read_text(encoding="utf-8"))

html = html_file.read_text(encoding="utf-8")
scripts = re.findall(r"<script[^>]*>(.*?)</script>", html, flags=re.S | re.I)
if scripts:
    with tempfile.NamedTemporaryFile("w", suffix=".js", encoding="utf-8", delete=False) as tmp:
        tmp.write("\n".join(scripts))
        js_path = tmp.name
    try:
        result = subprocess.run(["node", "--check", js_path], capture_output=True, text=True)
        if result.returncode:
            errors.append("index.html JavaScript syntax: " + result.stderr.strip())
    finally:
        Path(js_path).unlink(missing_ok=True)
else:
    errors.append("index.html has no inline script to validate")

if (ROOT / "usb-builder").exists():
    errors.append("obsolete duplicate usb-builder directory still exists")

if errors:
    print("Repository validation failed:")
    for error in errors:
        print(" -", error)
    sys.exit(1)

print("PASS: local Markdown/HTML links, inline JavaScript, and project layout.")
