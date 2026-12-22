#!/usr/bin/env bash
set -Eeuo pipefail

RELEASE_BASE="https://github.com/JuanManuelPM/Linux/releases/latest/download"
OS="$(uname -s)"
MACHINE="$(uname -m)"

case "$OS" in
  Linux) PLATFORM="linux" ;;
  Darwin) PLATFORM="darwin" ;;
  *) printf 'Sistema no compatible: %s\n' "$OS" >&2; exit 2 ;;
esac

case "$MACHINE" in
  x86_64|amd64) ARCH="amd64" ;;
  aarch64|arm64) ARCH="arm64" ;;
  *) printf 'Arquitectura no compatible: %s\n' "$MACHINE" >&2; exit 2 ;;
esac

ASSET="linux-portable-$PLATFORM-$ARCH"
TEMP_BASE="${TMPDIR:-/tmp}"

cleanup_stale() {
  shopt -s nullglob
  for candidate in "$TEMP_BASE"/linux-portable.* "$TEMP_BASE"/linux-portable-update-*; do
    [[ -d "$candidate" ]] || continue
    owner_file="$candidate/.owner.pid"
    [[ -f "$owner_file" ]] || continue
    owner="$(cat "$owner_file" 2>/dev/null || true)"
    if [[ "$owner" =~ ^[0-9]+$ ]] && ! kill -0 "$owner" 2>/dev/null; then
      rm -rf "$candidate"
    fi
  done
}

cleanup_stale
TMP_DIR="$(mktemp -d "$TEMP_BASE/linux-portable.XXXXXX")"
printf '%s\\n' "$" > "$TMP_DIR/.owner.pid"
cleanup() { rm -rf "$TMP_DIR"; }
trap cleanup EXIT
trap 'exit 130' INT
trap 'exit 143' TERM

printf '\n  LINUX PORTABLE\n'
printf '  Preparando tu espacio temporal...\n\n'

curl -fLsS --retry 2 --connect-timeout 10 --max-time 180 "$RELEASE_BASE/$ASSET" -o "$TMP_DIR/$ASSET"
curl -fLsS --retry 2 --connect-timeout 10 --max-time 30 "$RELEASE_BASE/checksums.txt" -o "$TMP_DIR/checksums.txt"

EXPECTED="$(awk -v asset="$ASSET" '$2 == asset || $2 == "*" asset { print tolower($1); exit }' "$TMP_DIR/checksums.txt")"
if [[ ! "$EXPECTED" =~ ^[a-f0-9]{64}$ ]]; then
  printf 'El release no contiene un SHA-256 válido para %s.\n' "$ASSET" >&2
  exit 3
fi

if command -v sha256sum >/dev/null 2>&1; then
  ACTUAL="$(sha256sum "$TMP_DIR/$ASSET" | awk '{print tolower($1)}')"
elif command -v shasum >/dev/null 2>&1; then
  ACTUAL="$(shasum -a 256 "$TMP_DIR/$ASSET" | awk '{print tolower($1)}')"
else
  printf 'No encuentro sha256sum ni shasum para verificar la descarga.\n' >&2
  exit 4
fi

if [[ "$ACTUAL" != "$EXPECTED" ]]; then
  printf 'El SHA-256 no coincide. El binario no se ejecutará.\n' >&2
  exit 5
fi

chmod 700 "$TMP_DIR/$ASSET"
printf '  Verificación SHA-256: PASS\n'
printf '  La aplicación no se instala. Se elimina al cerrar.\n\n'
"$TMP_DIR/$ASSET"
