# Proyecto · Linux Setup y desktop profiles

**Estado:** Debian 13 e i3 base implementados; falta prueba en hardware. Perfiles alternativos y actualización declarativa pendientes.

## Separación
USB Preparer prepara el medio. Debian se instala normalmente. Linux Setup configura un Debian ya instalado. La instalación automatizada del OS será un módulo separado.

## Perfil actual
i3wm/X11 · i3bar+i3status · Rofi · Kitty · Picom · Firefox ESR.

Polybar no está incluida en el perfil actual.

## Perfiles futuros
- **Balanced:** default actual mejorado, coherente y sin sorpresas.
- **Ultra-light:** menos servicios, dependencias, efectos y consumo.
- **Familiar / Windows-like:** flujo conocido para quien migra, sin fingir que i3 es Windows.
- **Custom:** WM, barra, launcher, terminal, compositor, shell, prompt, fuentes, iconos, cursor, tema, wallpaper y utilidades.

## Requisitos del selector
- Previews reales, créditos y enlaces.
- Separar componentes instalables de inspiración.
- Mostrar conflictos, dependencias e impacto.
- Preset editable antes de generar plan.
- No habilitar instalación sin paquetes, dotfiles y pruebas completas.

## Actualizador declarativo
Crear manifiesto de propiedad por archivo, diff, backup versionado, instalación atómica, validación, rollback y limpieza limitada a archivos propios retirados. No borrar carpetas generales ni archivos ajenos.
