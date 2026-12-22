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


## Referencia visual · Polybar

Polybar es una alternativa de barra para i3, pero **no forma parte del perfil instalado**. La referencia siguiente es una captura del README oficial del proyecto, no una captura de nuestro escritorio.

![Captura oficial de la configuración por defecto de Polybar](https://raw.githubusercontent.com/polybar/polybar/3.7.2/doc/_static/default.png)

- Proyecto y documentación: https://github.com/polybar/polybar
- README fijado a la versión 3.7.2: https://github.com/polybar/polybar/blob/3.7.2/README.md
- Configuración: https://github.com/polybar/polybar/wiki
- Licencia del proyecto: MIT. La imagen se enlaza desde el repositorio original, no se copia al nuestro.

Todavía no agrego un GIF de terceros: no encontré uno oficial con procedencia y condiciones de reutilización suficientemente claras. Para una ficha futura, primero usar capturas oficiales; después GIFs de autores que permitan su reutilización. Ver `docs/AI-VISUAL-RULES.md`.
