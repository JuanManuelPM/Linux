#!/usr/bin/env bash
set -Eeuo pipefail
VERSION=1.1.19
VENTOY_SHA=7eaa775fc5ecaef75ee81b5f0e98c976560db8e1d4032190ea8d70144da1e4a9
ISO=debian-13.8.0-amd64-netinst.iso
ISO_URL="https://cdimage.debian.org/debian-cd/13.8.0/amd64/iso-cd/$ISO"
SUMS_URL="https://cdimage.debian.org/debian-cd/13.8.0/amd64/iso-cd/SHA512SUMS"
WORK="${XDG_CACHE_HOME:-$HOME/.cache}/linux-portable-usb"
mkdir -p "$WORK"
die(){ echo "[ERROR] $*" >&2; exit 1; }
[[ $EUID -eq 0 ]] || die "Ejecutá con sudo: sudo $0"
[[ "$(uname -s)" == Linux ]] || die "Este script requiere Linux. macOS aún no está soportado."
for c in lsblk curl sha256sum sha512sum tar find awk blockdev mount umount; do command -v "$c" >/dev/null || die "Falta $c"; done
echo "LINUX PORTABLE / USB BUILDER"
echo "La primera instalación de Ventoy BORRA TODO el USB."
lsblk -d -o NAME,MODEL,SERIAL,SIZE,TRAN,TYPE | awk 'NR==1 || $5=="usb"'
read -rp "Dispositivo completo (ej. /dev/sdb): " DEV
[[ -b "$DEV" && "$(lsblk -dn -o TYPE "$DEV")" == disk ]] || die "Dispositivo inválido."
[[ "$(lsblk -dn -o TRAN "$DEV")" == usb ]] || die "No se identifica como USB."
lsblk -o NAME,MODEL,SERIAL,SIZE,FSTYPE,MOUNTPOINTS "$DEV"
read -rp "Escribí BORRAR $(basename "$DEV") para continuar: " CONFIRM
[[ "$CONFIRM" == "BORRAR $(basename "$DEV")" ]] || die "Abortado; no se modificó el USB."
while read -r part; do
 while read -r mp; do [[ -n "$mp" ]] && umount -- "$mp"; done < <(findmnt -rn -S "$part" -o TARGET 2>/dev/null || true)
done < <(lsblk -lnpo NAME "$DEV" | tail -n +2)
TAR="$WORK/ventoy-$VERSION-linux.tar.gz"
URL="https://github.com/ventoy/Ventoy/releases/download/v$VERSION/ventoy-$VERSION-linux.tar.gz"
[[ -f "$TAR" ]] || curl -fL "$URL" -o "$TAR"
[[ "$(sha256sum "$TAR" | awk '{print $1}')" == "$VENTOY_SHA" ]] || die "SHA-256 de Ventoy incorrecto."
mkdir -p "$WORK/ventoy"; tar -xzf "$TAR" -C "$WORK/ventoy"
SCRIPT="$(find "$WORK/ventoy" -name Ventoy2Disk.sh -type f | head -n1)"
[[ -n "$SCRIPT" ]] || die "No se encontró Ventoy2Disk.sh."
if "$SCRIPT" -l "$DEV" 2>&1 | grep -qi ventoy; then "$SCRIPT" -u "$DEV"; else "$SCRIPT" -i "$DEV"; fi
sync; sleep 4
PART="$(lsblk -lnpo NAME,TYPE,SIZE "$DEV" | awk '$2=="part" {print $1}' | while read -r p; do s=$(blockdev --getsize64 "$p"); if (( s > 500*1024*1024 )); then echo "$p"; break; fi; done)"
[[ -n "$PART" ]] || die "No pude identificar la partición de datos."
mkdir -p "$WORK/mnt"; mount "$PART" "$WORK/mnt" || die "No pude montar la partición de datos."
cleanup(){ sync; umount "$WORK/mnt" 2>/dev/null || true; }; trap cleanup EXIT
mkdir -p "$WORK/mnt/ISO/Debian" "$WORK/mnt/DATA" "$WORK/mnt/SYSTEM" "$WORK/mnt/AI/models"
SRC=""
for p in "$PWD/$ISO" "$HOME/Downloads/$ISO" "$WORK/$ISO" "$WORK/mnt/ISO/Debian/$ISO"; do [[ -f "$p" ]] && SRC="$p" && break; done
if [[ -z "$SRC" ]]; then SRC="$WORK/$ISO"; curl -fL "$ISO_URL" -o "$SRC"; fi
curl -fL "$SUMS_URL" -o "$WORK/SHA512SUMS"
EXPECTED="$(awk -v f="$ISO" '$2=="*"f || $2==f {print $1; exit}' "$WORK/SHA512SUMS")"
[[ "$EXPECTED" =~ ^[a-fA-F0-9]{128}$ ]] || die "SHA512SUMS no contiene hash válido para $ISO."
[[ "$(sha512sum "$SRC" | awk '{print $1}')" == "$EXPECTED" ]] || die "Hash de ISO incorrecto."
DEST="$WORK/mnt/ISO/Debian/$ISO"
[[ "$SRC" == "$DEST" ]] || cp -- "$SRC" "$DEST"
[[ "$(sha512sum "$DEST" | awk '{print $1}')" == "$EXPECTED" ]] || { rm -f "$DEST"; die "La copia al USB no pasó la verificación."; }
printf '%s  %s\n' "$EXPECTED" "$ISO" > "$DEST.sha512"; sync
echo "[OK] USB preparado; ISO verificada en ISO/Debian/."
echo "Expulsá de forma segura. SHA512SUMS se obtuvo por HTTPS; la firma OpenPGP aún no se valida."
