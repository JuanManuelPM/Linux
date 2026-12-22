# Sesión · Explorador visual de i3/Rice y sintaxis de notas

- **Fecha:** 2026-12-22
- **Hora local de inicio:** 19:01 (America/Argentina/Buenos_Aires, UTC-3)
- **Hora local de cierre:** 2026-12-22 19:05:47 (America/Argentina/Buenos_Aires, UTC-3)
- **Área:** README, documentación visual, i3/Rice y continuidad entre chats
- **Estado:** IMPLEMENTADO en documentación; render de GitHub y hardware no probados.

## Objetivo

Mejorar el espaciado de los toggles, normalizar bloques copiables, recuperar el explorador de componentes i3/Rice y fijar una sintaxis documental para que futuras IAs mantengan el mismo estilo.

## Cambios

- README.md: tres toggles principales conservados. Se agrega placeholder no ejecutable en bloque de código para el comando universal, prompt copiable, espaciado con <br> entre toggles hermanos y explorador de componentes dentro de Notas → i3/Rice.
- docs/notes/README-STYLE.md: convención permanente para jerarquía, espaciado, summaries, bloques copiables, alternativas, imágenes y GIFs.
- docs/notes/I3-RICE.md: inventario contrastado con install.sh y config/i3/config; separación entre paquetes instalados, configuración explícita, capturas propias y referencias externas.
- docs/notes/README.md: nuevo índice de la convención visual.
- docs/projects/DESKTOP.md: estado actual y alternativas conocidas por componente.
- docs/DECISIONS.md: D-015 y D-016.
- docs/LEARNINGS.md: L-016 y L-017.
- docs/ROADMAP.md: capturas propias, GIFs, preset Black Mesa y alternativas como tareas pendientes.
- docs/AI-CONTEXT.md, AGENTS.md y AI-PROMPT.md: reglas de continuidad y sintaxis visual actualizadas.
- docs/sessions/README.md: índice actualizado.

## Evidencia revisada

- HEAD de main antes del cambio: ddc60ef03619afcdb64267a2a2e2e3e5e38293fe.
- Leídos AGENTS.md, AI-CONTEXT.md, AI-PROMPT.md, DECISIONS.md, LEARNINGS.md, ROADMAP.md, sessions index, notes index, I3-RICE.md, DESKTOP.md, TERMINAL-DESIGN.md, README.md, install.sh y config/i3/config.
- Revisados commits históricos a0ab85b0d5bc89f5d7d2be59363c5f8cfdd105bf, 36e975133190870e1221eeddc1c5eda2279a6b15, 0b037b8d78ece3c8333b68bc780b15cb432b61e6 y cd00122dbcd7311d3118c4ebc139fad6cfb6c6c5.
- Recuperadas dos referencias de escritorio i3 reales que ya habían estado en el repositorio.
- Revisada la configuración activa de barra: i3bar + i3status, posición superior, colores definidos en config/i3/config.
- Revisados los paquetes del instalador. Picom, Dunst y Feh están instalados, pero no tienen autostart explícito en el config i3 actual.
- Referencia de i3bar externa: https://jotalea.com.ar/misc/i3/
- Referencia de Polybar y GIFs: https://polybar.github.io/ y https://github.com/adi1090x/polybar-themes

## Decisiones

- No inventar comando del Launcher. El bloque copiable contiene un comentario Bash no ejecutable.
- Mantener exactamente tres toggles principales.
- Cada toggle hermano se separa con <br> fuera del bloque <details>.
- Cada componente muestra selección actual y un toggle separado de Alternativas.
- No presentar imágenes de terceros como capturas del perfil Linux Portable.
- No declarar servicios activos solo porque el paquete esté instalado.
- La estética Black Mesa queda como dirección visual, no como tema terminado.
- No cambiar código de instalación ni dotfiles en esta sesión.

## Pruebas y limitaciones

- **PROBADO:** lectura de código y configuración real del repositorio mediante GitHub.
- **PROBADO:** inspección del historial de commits y contenido anterior del README/index.
- **PENDIENTE:** validar render de los toggles anidados en GitHub móvil y desktop.
- **PENDIENTE:** comprobar que todas las imágenes/GIFs externos sigan disponibles en GitHub.
- **NO PROBADO:** instalación en Debian 13, ejecución de i3, barra, Rofi, Kitty, Picom, Dunst, Feh, audio, Bluetooth y hardware.
- **NO PROBADO:** capturas propias del perfil.

## Pendientes

1. Abrir el README en GitHub desde móvil y desktop y corregir cualquier problema de espaciado o nesting.
2. Instalar el perfil en Debian 13 y capturar el escritorio real y cada componente.
3. Crear un preset Black Mesa instalable con wallpapers simples y configuración propia.
4. Implementar y probar autostart/configuración de Picom, Dunst y Feh cuando corresponda.
5. Preparar configuración Polybar completa y validar sus módulos antes de ofrecerla.
6. Evaluar alternativas por componente y mantener la matriz sincronizada.

## Commit

- Commit integrado en main: c6d382e65593dc9914298cbe74e379a7876e3ed5.
