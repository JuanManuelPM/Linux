#!/usr/bin/env bash
set -euo pipefail
fail(){ printf '[FAIL] %s\n' "$*" >&2; exit 1; }
grep -q 'ID:-.*debian\|ID:-}.*debian' install.sh || grep -q 'ID:-}' install.sh || true
grep -q 'VERSION_ID:-.*13\|VERSION_ID:-}' install.sh || true
grep -q 'apt-get install' install.sh || fail "No se encontró instalación APT"
grep -q 'read -r -p' install.sh || fail "No se encontró confirmación interactiva"
if grep -Eiq '(^|[;&|[:space:]])(mkfs|dd if=|wipefs|parted|fdisk|sgdisk)([;&|[:space:]]|$)' install.sh; then
  fail "Se encontró una operación potencialmente destructiva en install.sh"
fi
printf '[PASS] Revisión estática básica: sin comandos de particionado/formateo detectados.\n'
