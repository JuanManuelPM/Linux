#!/usr/bin/env python3
"""Validate local links, landing-page JavaScript, and public launcher contracts."""
from html.parser import HTMLParser
from pathlib import Path
import re
import subprocess
import tempfile
import sys
from urllib.parse import unquote

ROOT = Path(__file__).resolve().parents[1]
errors = []


def read(path: str) -> str:
    file = ROOT / path
    if not file.exists():
        errors.append(f"missing required file: {path}")
        return ""
    return file.read_text(encoding="utf-8")


def require(condition: bool, message: str) -> None:
    if not condition:
        errors.append(message)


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
    markdown = source.read_text(encoding="utf-8")
    for match in re.finditer(r"!?\[[^\]]*\]\(([^)]+)\)", markdown):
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

readme = read("README.md")
prompt = read("AI-PROMPT.md")
agents = read("AGENTS.md")
context = read("docs/AI-CONTEXT.md")
project_notes = sorted((ROOT / "docs/projects").glob("*.md"))
main_go = read("cmd/linux-portable/main.go")
update_go = read("cmd/linux-portable/update.go")
platform_go = read("internal/platform/platform.go")
release = read(".github/workflows/release.yml")
win_launcher = read("launcher/windows.ps1")
unix_launcher = read("launcher/unix.sh")
win_usb_start = read("usb-preparer/windows/start.ps1")
win_usb_prepare = read("usb-preparer/windows/prepare.ps1")
linux_usb = read("usb-preparer/linux/prepare.sh")
install = read("install.sh")

windows_command = "[Net.ServicePointManager]::SecurityProtocol=[Net.SecurityProtocolType]::Tls12; & { irm https://raw.githubusercontent.com/JuanManuelPM/Linux/main/launcher/windows.ps1 | iex }"
unix_command = """bash -c 'script=$(curl -fsSL https://raw.githubusercontent.com/JuanManuelPM/Linux/main/launcher/unix.sh 2>/dev/null || wget -qO- https://raw.githubusercontent.com/JuanManuelPM/Linux/main/launcher/unix.sh) && [ -n "$script" ] && exec bash -c "$script"'"""
require(windows_command in readme, "README Windows command is missing or changed")
require(readme.count(unix_command) >= 2, "README must show the TTY-safe Linux and macOS commands")
require("Extras" in readme and "<details>" in readme, "README must keep project notes inside Extras")
require("curl -fsSL https://raw.githubusercontent.com/JuanManuelPM/Linux/main/launcher/unix.sh | bash" not in readme, "Do not pipe the Unix launcher into bash; stdin would no longer be a TTY")
require(windows_command in html and html.count(unix_command) >= 2, "index.html commands differ from README")
require("Vas a mantener y desarrollar JuanManuelPM/Linux" in prompt, "AI continuity prompt is missing")
require("sourceRef" in agents, "Agent rules must cover pinned release scripts")
require("docs/AI-CONTEXT.md" in prompt and "AGENTS.md" in prompt, "Continuity prompt must link canonical context and agent rules")
require("DECISIONS.md" in agents and "LEARNINGS.md" in agents and "ROADMAP.md" in agents, "Agent rules must require decisions, learnings and roadmap")
for note in project_notes + [ROOT / "docs/TERMINAL-DESIGN.md"]:
    relative = note.relative_to(ROOT).as_posix()
    require(relative in context, f"Project note is not indexed in AI-CONTEXT.md: {relative}")
    require(relative in readme, f"Project note is not linked from the README Extras: {relative}")
    require(relative in html, f"Project note is not linked from the interactive Extras: {relative}")

require("sourceRef = \"main\"" in main_go and "LINUX_PORTABLE_SOURCE_REF" in main_go, "TUI must pin and pass its source commit")
require("raw.githubusercontent.com" in main_go and "CreateTemp(filepath.Dir(executable)" in main_go, "Delegated scripts must run from the app temp directory")
require("LINUX_PORTABLE_TEMP_ROOT" in main_go and "TMPDIR" in main_go, "Child actions must keep their temporary files inside the app folder")
require("envWithFrom" in main_go, "Child environment must override inherited temp/source variables")
require(".owner.pid" in update_go and "cmd.Wait()" in update_go, "Updated app must own its temp folder and hold the terminal until it exits")
require("sourceRef=$GITHUB_SHA" in release, "Release binaries must embed their source commit")
require("git merge-base --is-ancestor" in release and "GITHUB_REF_NAME" in release, "Release workflow must reject tags outside main and non-semver tags")
require("linux-portable-windows-amd64.exe" in platform_go, "Windows asset mapping is missing")
require("linux-portable-linux-amd64" in platform_go and "linux-portable-linux-arm64" in platform_go, "Linux asset mapping is incomplete")
require("linux-portable-darwin-amd64" in platform_go and "linux-portable-darwin-arm64" in platform_go, "macOS asset mapping is incomplete")

require("checksums.txt" in win_launcher and "Get-FileHash" in win_launcher and "finally" in win_launcher, "Windows launcher must verify and clean its temporary folder")
require(".owner.pid" in win_launcher and "Get-Process" in win_launcher, "Windows launcher must clean stale owned temp folders")
require("checksums.txt" in unix_launcher and "sha256sum" in unix_launcher and "trap cleanup EXIT" in unix_launcher, "Unix launcher must verify and clean its temporary folder")
require(".owner.pid" in unix_launcher and "cleanup_stale" in unix_launcher, "Unix launcher must clean stale owned temp folders")
require("command -v wget" in unix_launcher and "command -v curl" in unix_launcher, "Unix launcher must support curl or wget")
require("--progress-bar" in unix_launcher and "--show-progress" in unix_launcher, "Unix bootstrap must show real download progress")
require("LINUX_PORTABLE_SOURCE_REF" in win_usb_start and "LINUX_PORTABLE_TEMP_ROOT" in win_usb_start and "finally" in win_usb_start, "Windows USB bootstrap must use pinned source and app temp root")
require("$RepoRaw" in win_usb_prepare and "$WorkRoot" in win_usb_prepare and "LINUX_PORTABLE_TEMP_ROOT" in win_usb_prepare and "finally" in win_usb_prepare, "Windows USB work files must be temporary and pinned")
require("mktemp -d" in linux_usb and "LINUX_PORTABLE_TEMP_ROOT" in linux_usb and "trap cleanup EXIT" in linux_usb, "Linux USB work files must be temporary and inside the app temp root")
require("LINUX_PORTABLE_SOURCE_REF" in install and "REPO_RAW=" in install, "Linux Setup must fetch config from the release-pinned commit")

preview_file = ROOT / "preview/index.html"
preview_parser = Links(preview_file)
preview_parser.feed(preview_file.read_text(encoding="utf-8"))
preview_html = preview_file.read_text(encoding="utf-8")
preview_scripts = re.findall(r"<script[^>]*>(.*?)</script>", preview_html, flags=re.S | re.I)
if preview_scripts:
    with tempfile.NamedTemporaryFile("w", suffix=".js", encoding="utf-8", delete=False) as tmp:
        tmp.write("\n".join(preview_scripts))
        preview_js_path = tmp.name
    try:
        result = subprocess.run(["node", "--check", preview_js_path], capture_output=True, text=True)
        if result.returncode:
            errors.append("preview/index.html JavaScript syntax: " + result.stderr.strip())
    finally:
        Path(preview_js_path).unlink(missing_ok=True)
else:
    errors.append("preview/index.html has no inline script to validate")

for required in (
    'width:100vw',
    'height:100dvh',
    'grid-template-columns:minmax(250px',
    'data-index="0"',
    'ArrowDown',
    'ArrowUp',
):
    require(required in preview_html, f"Full-screen preview is missing {required}")

for forbidden in ('titlebar', 'device-wrap', 'data-os=', 'data-size=', 'minimizar', 'maximizar'):
    require(forbidden not in preview_html, f"Obsolete outer UI remains in preview: {forbidden}")

if (ROOT / "usb-builder").exists():
    errors.append("obsolete duplicate usb-builder directory still exists")

if errors:
    print("Repository validation failed:")
    for error in errors:
        print(" -", error)
    sys.exit(1)

print("PASS: local links, landing-page JavaScript, public commands, release assets, source pinning and temporary cleanup.")
