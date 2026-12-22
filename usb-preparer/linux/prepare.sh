#!/usr/bin/env bash
set -Eeuo pipefail
ROOT="${XDG_CACHE_HOME:-$HOME/.cache}/linux-portable/usb"
CACHE="$ROOT/iso"
mkdir -p "$CACHE"
WORK_BASE="${LINUX_PORTABLE_TEMP_ROOT:-${TMPDIR:-/tmp}}"
WORK="$(mktemp -d "$WORK_BASE/linux-portable-usb.XXXXXX")"
cleanup() { rm -rf -- "$WORK"; }
trap cleanup EXIT
trap 'exit 130' INT
trap 'exit 143' TERM
log(){ printf '\n[USB Preparer] %s\n' "$*"; }
die(){ printf '\n[ABORTADO] %s\n' "$*" >&2; exit 1; }
need(){ command -v "$1" >/dev/null 2>&1 || die "Falta el comando requerido: $1"; }
[[ "$(uname -s)" == Linux ]] || die "Este script solo funciona en Linux."

# Bootstrap missing tools through the host package manager.
missing=()
for c in curl gpg sha512sum sha256sum jq lsblk sort awk findmnt; do
  command -v "$c" >/dev/null 2>&1 || missing+=("$c")
done
if (("${#missing[@]}" > 0)); then
  log "Faltan dependencias: ${missing[*]}. Intentando instalarlas..."
  if command -v apt-get >/dev/null 2>&1; then
    sudo apt-get update && sudo apt-get install -y curl gnupg coreutils jq util-linux udisks2
  elif command -v dnf >/dev/null 2>&1; then
    sudo dnf install -y curl gnupg2 coreutils jq util-linux udisks2
  elif command -v pacman >/dev/null 2>&1; then
    sudo pacman -Sy --needed --noconfirm curl gnupg coreutils jq util-linux udisks2
  elif command -v zypper >/dev/null 2>&1; then
    sudo zypper --non-interactive install curl gpg2 coreutils jq util-linux udisks2
  else
    die "No reconozco un gestor de paquetes compatible. No se tocó ningún disco."
  fi
fi
for c in curl gpg sha512sum sha256sum jq lsblk sort awk findmnt; do need "$c"; done
log "Linux USB Preparer: Debian Stable + Ventoy"
log "Resolviendo la ISO DVD-1 amd64 oficial de Debian Stable..."
BASE="https://cdimage.debian.org/debian-cd/current/amd64/iso-dvd"
HTML="$(curl -fsSL "$BASE/")"
ISO_NAME="$(printf '%s' "$HTML" | grep -oE 'debian-[0-9.]+-amd64-DVD-1\.iso' | sort -Vu | tail -n1)"
[[ -n "$ISO_NAME" ]] || die "No se encontró ISO DVD-1 amd64 en Debian Stable."
curl -fsSL "$BASE/SHA512SUMS" -o "$WORK/SHA512SUMS"
curl -fsSL "$BASE/SHA512SUMS.sign" -o "$WORK/SHA512SUMS.sign"
EXPECTED_FPR="DF9B9C49EAA929842584358D76DA87E80D6294BE9B"
gpg --keyserver hkps://keyring.debian.org --recv-keys 0x6294BE9B || die "No se pudo obtener la clave de firma Debian."
FPR="$(gpg --with-colons --fingerprint 0x6294BE9B | awk -F: '$1=="fpr"{print $10;exit}')"
[[ "$FPR" == "$EXPECTED_FPR" ]] || die "La huella completa de la clave Debian no coincide."
gpg --verify "$WORK/SHA512SUMS.sign" "$WORK/SHA512SUMS" || die "La firma de SHA512SUMS no es válida."
EXPECTED="$(awk -v f="$ISO_NAME" '$2==f {print $1}' "$WORK/SHA512SUMS")"
[[ "$EXPECTED" =~ ^[a-fA-F0-9]{128}$ ]] || die "No se encontró SHA-512 válido para $ISO_NAME."
ISO="$CACHE/$ISO_NAME"
if [[ ! -f "$ISO" ]]; then
  log "Descargando ISO por primera vez..."
  curl -fL --retry 3 "$BASE/$ISO_NAME" -o "$ISO"
else
  log "ISO encontrada en caché local."
fi
ACTUAL="$(sha512sum "$ISO" | awk '{print $1}')"
if [[ "$ACTUAL" != "$EXPECTED" ]]; then rm -f "$ISO"; die "SHA-512 incorrecto; se eliminó la ISO local."
fi
log "PASS: firma Debian y SHA-512 correctos."

log "Consultando release oficial de Ventoy..."
RELEASE="$(curl -fsSL https://api.github.com/repos/ventoy/Ventoy/releases/latest)"
TAG="$(jq -r .tag_name <<<"$RELEASE")"
TAR_NAME="$(jq -r '.assets[].name | select(test("^ventoy-[0-9.]+-linux\\.tar\\.gz$"))' <<<"$RELEASE" | head -n1)"
SUM_NAME="$(jq -r '.assets[].name | select(.=="sha256.txt")' <<<"$RELEASE" | head -n1)"
[[ -n "$TAR_NAME" && -n "$SUM_NAME" && "$TAG" != null ]] || die "Release Ventoy sin paquete Linux o sha256.txt."
TAR_URL="$(jq -r --arg n "$TAR_NAME" '.assets[] | select(.name==$n) | .browser_download_url' <<<"$RELEASE")"
SUM_URL="$(jq -r --arg n "$SUM_NAME" '.assets[] | select(.name==$n) | .browser_download_url' <<<"$RELEASE")"
curl -fsSL "$TAR_URL" -o "$WORK/$TAR_NAME"
curl -fsSL "$SUM_URL" -o "$WORK/ventoy-sha256.txt"
VENTOY_EXPECTED="$(awk -v f="$TAR_NAME" '$2==f || $2=="*"f {print $1}' "$WORK/ventoy-sha256.txt")"
[[ "$VENTOY_EXPECTED" =~ ^[a-fA-F0-9]{64}$ ]] || die "No se encontró checksum publicado para el paquete Ventoy."
[[ "$(sha256sum "$WORK/$TAR_NAME" | awk '{print $1}')" == "$VENTOY_EXPECTED" ]] || die "SHA-256 de Ventoy incorrecto."
tar -xzf "$WORK/$TAR_NAME" -C "$WORK"
VENTOY_DIR="$WORK/${TAR_NAME%.tar.gz}"
[[ -x "$VENTOY_DIR/Ventoy2Disk.sh" ]] || die "No se encontró Ventoy2Disk.sh."
log "PASS: Ventoy $TAG descargado y verificado."

log "Discos detectados (revisá MODELO, SERIAL y tamaño):"
lsblk -dpno NAME,TRAN,RM,SIZE,MODEL,SERIAL | awk '$2=="usb" {print}'
printf '\nParticiones y montajes: \n'
lsblk -o NAME,TYPE,FSTYPE,LABEL,SIZE,MOUNTPOINTS
printf '\nEscribí la ruta completa del disco USB (ejemplo /dev/sdb, nunca /dev/sdb1): '
read -r DEV
[[ "$DEV" =~ ^/dev/(sd[a-z]+|nvme[0-9]+n[0-9]+|mmcblk[0-9]+)$ ]] || die "Ruta de disco no válida."
[[ -b "$DEV" ]] || die "No existe el dispositivo indicado."
TRAN="$(lsblk -dnro TRAN "$DEV")"
TYPE="$(lsblk -dnro TYPE "$DEV")"
SERIAL="$(lsblk -dnro SERIAL "$DEV" | xargs)"
SIZE="$(lsblk -dnro SIZE "$DEV")"
SIZE_BYTES="$(lsblk -b -dnro SIZE "$DEV")"
(( SIZE_BYTES >= 16*1024*1024*1024 )) || die "Se requiere un pendrive de al menos 16 GB para la ISO DVD-1."
[[ "$TYPE" == disk && "$TRAN" == usb && -n "$SERIAL" ]] || die "El destino no se identifica inequívocamente como disco USB con serial."
[[ -n "$SIZE" ]] || die "No se pudo leer la capacidad."
echo "DESTINO: $DEV | $SIZE | serial $SERIAL"
echo "ATENCIÓN: si Ventoy no existe, la instalación inicial BORRARÁ el pendrive."
printf 'Para confirmar escribí ERASE-%s: ' "$SERIAL"
read -r CONFIRM
[[ "$CONFIRM" == "ERASE-$SERIAL" ]] || die "Confirmación incorrecta."

if lsblk -nrpo LABEL "$DEV" | grep -qx Ventoy; then
  log "Ventoy existente: se actualizará sin formatear la partición de datos."
  sudo sh "$VENTOY_DIR/Ventoy2Disk.sh" -u "$DEV"
else
  log "Instalación inicial de Ventoy. Todo el contenido del USB se borrará."
  sudo sh "$VENTOY_DIR/Ventoy2Disk.sh" -i -g "$DEV"
fi
log "Ventoy terminó. Buscando partición de datos Ventoy..."
sleep 4
PART="$(lsblk -nrpo NAME,LABEL "$DEV" | awk '$2=="Ventoy"{print $1;exit}')"
[[ -n "$PART" ]] || die "No se encontró la partición Ventoy después de instalar."
MOUNT="$(findmnt -rn -S "$PART" -o TARGET | head -n1 || true)"
if [[ -z "$MOUNT" ]]; then
  command -v udisksctl >/dev/null 2>&1 || die "La partición Ventoy no está montada. Montala desde el explorador y repetí el paso de copia."
  udisksctl mount -b "$PART" >/dev/null || die "No se pudo montar la partición Ventoy."
  MOUNT="$(findmnt -rn -S "$PART" -o TARGET | head -n1 || true)"
fi
[[ -n "$MOUNT" && -d "$MOUNT" ]] || die "No se pudo localizar el punto de montaje de Ventoy."
mkdir -p "$MOUNT/ISO" "$MOUNT/LINUX-PORTABLE"
cp -f "$ISO" "$MOUNT/ISO/$ISO_NAME"
sync
[[ "$(sha512sum "$MOUNT/ISO/$ISO_NAME" | awk '{print $1}')" == "$EXPECTED" ]] || die "Falló la verificación de lectura del ISO desde el USB."
printf 'Debian ISO: ISO/%s\nSHA512: %s\nDebian signature: verified\nVentoy: %s\nPrepared: %s\n' "$ISO_NAME" "$EXPECTED" "$TAG" "$(date -Is)" > "$MOUNT/LINUX-PORTABLE/MANIFEST.txt"
log "PASS: USB listo. ISO guardada y verificada en $MOUNT/ISO/$ISO_NAME"
log "La próxima vez que uses este pendrive no necesitás descargar ni flashear de nuevo."
