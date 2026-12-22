#!/usr/bin/env bash
set -u
printf 'Linux Portable - diagnóstico\n'
printf '%s\n' '------------------------------'
if [[ -r /etc/os-release ]]; then . /etc/os-release; printf 'Sistema: %s\n' "${PRETTY_NAME:-desconocido}"; fi
printf 'Kernel: '; uname -r
printf 'Arquitectura: '; dpkg --print-architecture 2>/dev/null || uname -m
for cmd in i3 rofi kitty firefox-esr git curl; do
  if command -v "$cmd" >/dev/null 2>&1; then printf '[OK] %-12s %s\n' "$cmd" "$(command -v "$cmd")"; else printf '[FALTA] %s\n' "$cmd"; fi
done
if [[ -f "$HOME/.config/i3/config" ]]; then echo '[OK] Configuración i3 encontrada'; else echo '[FALTA] Configuración i3'; fi
if command -v i3 >/dev/null 2>&1; then i3 --version; fi
printf '\nEste diagnóstico no modifica el sistema.\n'
