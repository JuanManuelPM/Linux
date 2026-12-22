# Proyecto · Linux Setup y desktop profiles

**Estado:** Debian 13 e i3 base implementados; falta prueba en hardware. Perfiles alternativos y actualización declarativa pendientes.

## Separación

USB Preparer prepara el medio. Debian se instala normalmente. Linux Setup configura un Debian ya instalado. La instalación automatizada del OS será un módulo separado.

## Perfil actual

i3wm/X11 · i3bar+i3status · Rofi · Kitty · Picom · Firefox ESR.

El instalador también instala LightDM + GTK greeter, Dunst, Feh, Thunar, Flameshot, PipeWire/WirePlumber, NetworkManager, Blueman y utilidades. Diferenciar paquetes instalados de procesos/servicios configurados y activos.

- Configuración versionada de i3: config/i3/config.
- Instalador y lista completa de paquetes: install.sh.
- Inventario temático del rice: docs/notes/I3-RICE.md.
- Sintaxis visual de documentación: docs/notes/README-STYLE.md.

## Estado visual real

- El perfil base está definido en código.
- No existe una captura propia del escritorio ejecutándose.
- No hay colección de wallpapers versionada.
- Picom, Dunst y Feh están instalados por el script, pero el archivo i3 actual no contiene un autostart explícito para ellos.
- La estética Black Mesa es una dirección de diseño, no un preset instalado.
- Referencias externas deben conservar autor/fuente y estar marcadas como referencias.

## Perfiles futuros

- **Balanced:** default actual mejorado, coherente y sin sorpresas.
- **Ultra-light:** menos servicios, dependencias, efectos y consumo.
- **Familiar / Windows-like:** flujo conocido para quien migra, sin fingir que i3 es Windows.
- **Custom:** WM, barra, launcher, terminal, compositor, shell, prompt, fuentes, iconos, cursor, tema, wallpaper y utilidades.

## Alternativas identificadas

| Capa | Actual | Alternativas documentadas | Estado |
|---|---|---|---|
| WM | i3wm / X11 | Sway / Wayland, bspwm / X11 | INVESTIGACIÓN |
| Barra | i3bar + i3status | Polybar, i3blocks | INVESTIGACIÓN |
| Launcher | Rofi | j4-dmenu-desktop, Ulauncher | INVESTIGACIÓN |
| Terminal | Kitty | Alacritty, foot (Wayland) | INVESTIGACIÓN |
| Compositor | Picom instalado | Sin reemplazo seleccionado | PENDIENTE |
| Notificaciones | Dunst instalado | Sin reemplazo seleccionado | PENDIENTE |
| Wallpaper | Feh instalado, sin fondo configurado | Sin alternativa seleccionada | PENDIENTE |
| File manager | Thunar | PCManFM por evaluar | INVESTIGACIÓN |
| Browser | Firefox ESR | Firefox estándar, Chromium | INVESTIGACIÓN |
| Shell/prompt | Bash | Zsh, Starship (prompt) | INVESTIGACIÓN |

Estas alternativas no son seleccionables desde un instalador todavía. No generar comandos de instalación para combinaciones que no estén implementadas y probadas.

## Requisitos del selector

- Previews reales, créditos y enlaces.
- Cada componente muestra selección actual y un toggle separado de alternativas.
- Mostrar dependencias, conflictos, impacto y compatibilidad.
- Preset editable antes de generar plan.
- No habilitar instalación sin paquetes, dotfiles y pruebas completas.
- Los GIFs deben mostrar comportamiento real y tener fuente.
- Una captura externa nunca se presenta como captura del perfil Linux Portable.

## Actualizador declarativo

Crear manifiesto de propiedad por archivo, diff, backup versionado, instalación atómica, validación, rollback y limpieza limitada a archivos propios retirados. No borrar carpetas generales ni archivos ajenos.
