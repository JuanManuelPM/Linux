# Nota permanente · i3 y Rice

**Fecha:** 2026-12-22  
**Área:** Desktop / i3 Rice  
**Estado:** IMPLEMENTADO como perfil base de paquetes y configuración; validación en hardware pendiente.

## Dirección visual acordada

- Estilo de referencia: **Black Mesa**, oscuro, sobrio y minimalista.
- Fondos simples; evitar estética anime/otaku.
- La galería usa ejemplos reales de terceros para comparar componentes, no para afirmar que sus configuraciones están instaladas.
- No hay todavía una colección de wallpapers propios versionada.
- No hay capturas propias del perfil Linux Portable ejecutándose en hardware.
- El preset Black Mesa todavía no está implementado como paquete de dotfiles completo.

## 1. Sistema y sesión gráfica

| Capa | Selección actual | Evidencia |
|---|---|---|
| Distribución | Debian 13 (Trixie) | install.sh valida ID y VERSION_ID |
| Servidor gráfico | Xorg | install.sh instala xorg |
| Display manager | LightDM + GTK greeter | install.sh instala lightdm y lightdm-gtk-greeter |
| Window manager | i3wm | install.sh instala i3-wm; config/i3/config define atajos y barra |

Alternativas conocidas:
- Sway: alternativa Wayland, no reemplazo directo de i3/X11.
- bspwm: alternativa X11 con modelo de configuración distinto.

Estado de alternativas: INVESTIGACIÓN. No están en el instalador actual.

## 2. Barra de estado

### Selección actual

- **Renderer:** i3bar.
- **Generador de status:** i3status.
- **Posición:** top.
- **Background:** #171717.
- **Statusline:** #eeeeee.
- **Separator:** #666666.
- Workspaces enfocados/activos/inactivos y urgentes tienen colores definidos en config/i3/config.

La configuración actual se encuentra en el bloque bar de [config/i3/config](../../config/i3/config).

### Evidencia visual

- El repositorio no contiene una captura del perfil ejecutándose.
- Una captura externa de i3bar minimalista se usa solo como referencia: [i3wm dotfiles presentation](https://jotalea.com.ar/misc/i3/).
- **CAPTURA PROPIA PENDIENTE:** instalar el perfil en Debian 13, iniciar i3 y guardar una captura de la barra real.

### Alternativas

**Polybar**
- Alternativa visual investigada.
- Más módulos y control visual, con configuración propia.
- Referencias: [sitio oficial](https://polybar.github.io/), [repositorio](https://github.com/polybar/polybar), [temas y GIFs](https://github.com/adi1090x/polybar-themes).
- No está instalada ni configurada por Linux Setup.

**i3blocks**
- Alternativa para generar bloques de estado mediante scripts.
- No está instalada ni configurada por el perfil actual.
- Estado: INVESTIGACIÓN.

No presentar ninguna alternativa como perfil instalable hasta que tenga paquetes, dotfiles, dependencias y pruebas.

## 3. Launcher de aplicaciones

### Selección actual
- Rofi.
- Atajo: Mod + D.
- Comando en config/i3/config: rofi -show drun.
- Paquete incluido en install.sh.

### Alternativas
- j4-dmenu-desktop.
- Ulauncher.

Estado: INVESTIGACIÓN. No están seleccionadas ni instaladas.

## 4. Terminal

### Selección actual
- Kitty.
- Atajo: Mod + Enter.
- Paquete incluido en install.sh.

### Alternativas
- Alacritty: alternativa X11/Wayland y GPU.
- foot: opción orientada a Wayland; no es sustituto directo para la sesión X11 actual.

Estado: INVESTIGACIÓN.

## 5. Compositor

### Selección actual
- Picom está incluido en install.sh.
- El archivo config/i3/config actual no contiene una línea explícita de autostart de Picom.
- Por lo tanto, documentar como **PAQUETE INSTALADO**, no afirmar que está activo en la sesión.

### Alternativas
No hay alternativa seleccionada. Mantener Picom hasta probar el perfil.

## 6. Notificaciones

### Selección actual
- Dunst está incluido en install.sh.
- No hay configuración propia de Dunst versionada en el repositorio.
- Estado: **PAQUETE INSTALADO**; personalización visual pendiente.

No hay alternativa seleccionada.

## 7. Wallpaper

- Feh está incluido en install.sh.
- config/i3/config no define un comando de inicio para Feh ni un archivo de fondo.
- No hay wallpapers versionados actualmente.
- Dirección visual: simple, sobria, oscura, sin estética anime/otaku.
- La referencia Black Mesa es conceptual, no un tema instalado.

Estado: PENDIENTE para selección y configuración de wallpaper.

## 8. Explorador de archivos y aplicaciones

| Función | Selección actual | Evidencia |
|---|---|---|
| Gestor de archivos | Thunar | Instalado por install.sh; atajo Mod + E |
| Navegador | Firefox ESR | Instalado por install.sh; atajo Mod + W |
| Capturas | Flameshot | Paquete instalado; atajo Mod + Shift + S |
| Audio | PipeWire + WirePlumber + pavucontrol | Paquetes instalados |
| Red | NetworkManager + GNOME applet | Paquetes instalados |
| Bluetooth | Blueman | Paquete instalado |
| Display manager | LightDM + GTK greeter | Paquetes instalados |

Alternativas:
- Navegador: Firefox estándar o Chromium, en investigación.
- Gestor de archivos: PCManFM puede evaluarse; no seleccionado.
- Audio/red/Bluetooth: no hay alternativas elegidas.

## 9. Fuentes, iconos y shell

### Selección/paquetes actuales
- DejaVu.
- Noto Core.
- Noto Emoji.
- Font Awesome.
- Bash como lenguaje de los scripts del proyecto; el instalador no cambia la shell de inicio de sesión del usuario.

### Referencias / alternativas
- FiraMono Nerd y otras Nerd Fonts: referencia externa, no instaladas por el perfil actual.
- Papirus: referencia de iconos externa, no instalado.
- Zsh: shell alternativa en investigación.
- Starship: prompt configurable, no shell y no instalado.

## 10. Utilidades

El instalador incluye, entre otros:
- Fastfetch.
- Btop y Htop.
- FZF.
- ripgrep.
- fd-find.
- jq.
- Git.
- Flameshot.
- xclip y arandr.

La lista completa y vigente es PACKAGES en [install.sh](../../install.sh).

## 11. Referencias visuales externas

1. [Retro / ThinkPad](https://www.reddit.com/r/unixporn/comments/1ow8i5j/i3_basic_retro_theme_for_an_old_thinkpad/): Debian 12, i3wm, Polybar, Rofi, FiraMono Nerd, qutebrowser y Yazi.
2. [Nord / Dracula](https://www.reddit.com/r/unixporn/comments/p42g3l/i3_simple_man_rice_one_dark_nord_dracula_mixture/): i3-gaps, Polybar, Rofi, Alacritty, Picom, Papirus, Dunst y Zsh.
3. [i3bar minimalista](https://jotalea.com.ar/misc/i3/): referencia externa de i3bar y statusline.

Las capturas y GIFs son propiedad de sus autores. No son evidencia de que Linux Portable instale esos rices.

## 12. Límites y próximos pasos

- No hay selector modular real en el instalador.
- No hay manifiesto declarativo de dotfiles.
- No hay configuración completa del preset Black Mesa.
- No hay captura propia de escritorio/barra.
- No se validó el perfil en hardware en esta sesión.
- Las alternativas requieren configuración, dependencias, pruebas y compatibilidad antes de ser instalables.

## Referencias canónicas

- [Proyecto Desktop](../projects/DESKTOP.md)
- [Instalador](../../install.sh)
- [Configuración i3](../../config/i3/config)
- [Roadmap](../ROADMAP.md)
- [Convención visual README](README-STYLE.md)
