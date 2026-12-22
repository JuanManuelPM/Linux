#!/usr/bin/env bash
set -Eeuo pipefail

SOURCE_REF="${LINUX_PORTABLE_SOURCE_REF:-main}"
[[ "$SOURCE_REF" == "main" || "$SOURCE_REF" =~ ^[a-f0-9]{40}$ ]] || { printf "Referencia de código no válida.\\n" >&2; exit 1; }
REPO_RAW="https://raw.githubusercontent.com/JuanManuelPM/Linux/$SOURCE_REF"
CONFIG_DIR="${HOME}/.config/i3"
BACKUP_DIR="${HOME}/.config/linux-portable-backups"
STAMP="$(date +%Y%m%d-%H%M%S)"

log() { printf '\n[Linux Portable] %s\n' "$*"; }
fail() { printf '\n[ERROR] %s\n' "$*" >&2; exit 1; }
trap 'status=$?; printf "\n[ERROR] Falló la instalación (código %s, línea %s). No se borraron datos personales.\n" "$status" "$LINENO" >&2; exit "$status"' ERR

[[ $EUID -ne 0 ]] || fail "Ejecutá este instalador como usuario normal, no como root."
command -v sudo >/dev/null 2>&1 || fail "No encuentro sudo. Instalalo desde la sesión root o habilitá sudo para tu usuario."
[[ -r /etc/os-release ]] || fail "No puedo identificar la distribución."
. /etc/os-release
[[ "${ID:-}" == "debian" ]] || fail "Este instalador está preparado para Debian, no para ${PRETTY_NAME:-este sistema}."
[[ "${VERSION_ID:-}" == "13" ]] || fail "Se requiere Debian 13 (Trixie). Detectado: ${PRETTY_NAME:-versión desconocida}."

log "Se instalarán paquetes de escritorio y utilidades. No se tocarán particiones, discos ni archivos personales."
printf 'Usuario: %s\nSistema: %s\n' "$USER" "$PRETTY_NAME"
read -r -p "¿Continuar? [s/N] " answer
[[ "$answer" =~ ^[sS]([iI])?$ ]] || { log "Cancelado sin cambios."; exit 0; }

PACKAGES=(
  xorg lightdm lightdm-gtk-greeter
  i3-wm i3status rofi picom feh kitty dunst
  thunar mousepad firefox-esr
  network-manager network-manager-gnome
  pipewire-audio wireplumber pavucontrol
  blueman brightnessctl playerctl
  fonts-dejavu fonts-noto-core fonts-noto-color-emoji fonts-font-awesome
  git curl wget ca-certificates unzip zip p7zip-full
  fastfetch btop htop tree jq ripgrep fd-find fzf
  python3 python3-venv python3-pip build-essential
  xclip arandr flameshot
)

log "Actualizando índices APT..."
sudo apt-get update
log "Instalando paquetes..."
sudo apt-get install -y "${PACKAGES[@]}"
command -v curl >/dev/null 2>&1 || fail "No se pudo instalar curl, necesario para descargar la configuración."

log "Preparando copia de seguridad de la configuración de i3..."
if [[ -d "$CONFIG_DIR" ]]; then
  mkdir -p "$BACKUP_DIR"
  cp -a "$CONFIG_DIR" "$BACKUP_DIR/i3-$STAMP"
  log "Copia guardada en $BACKUP_DIR/i3-$STAMP"
fi
mkdir -p "$CONFIG_DIR"

TMP_CONFIG="$(mktemp)"
if ! curl -fsSL "$REPO_RAW/config/i3/config" -o "$TMP_CONFIG"; then
  rm -f "$TMP_CONFIG"
  fail "No pude descargar la configuración de i3. No se reemplazó tu configuración."
fi
if ! install -m 0644 "$TMP_CONFIG" "$CONFIG_DIR/config"; then
  rm -f "$TMP_CONFIG"
  fail "No pude instalar la configuración de i3."
fi
rm -f "$TMP_CONFIG"

log "Instalación terminada."
printf '\nCerrá la sesión y elegí i3 en el selector de escritorio.\n'
printf 'Para diagnosticar: bash <(curl -fsSL %s/scripts/doctor.sh)\n' "$REPO_RAW"
printf 'Para actualizar esta configuración: repetí el comando de instalación del README.\n'
printf '\nNota: el catálogo de IA todavía es documentación; no se descargaron modelos.\n'
