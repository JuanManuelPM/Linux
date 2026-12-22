# Terminal Launcher · diseño y estado

## Arquitectura
La app usa Go, Bubble Tea v2 y Lip Gloss v2. Se mantiene una única TUI nativa para Windows, Linux y macOS. Los lanzadores solo descargan, verifican, ejecutan y limpian.

## Dirección visual vigente · Full-screen control center
La TUI es la aplicación. No se representa como una ventana dentro de una terminal.

- Ocupar todo el viewport usando alternate screen.
- Sin marcos exteriores, barras de título, botones de ventana ni logos inventados.
- El donut ASCII deja de ser decoración principal; la animación nunca desplaza información útil.
- Escritorio: encabezado tipográfico breve, navegación izquierda y detalle contextual derecha.
- Compacto: navegación y detalle apilados, sin controles externos.
- Selección con fondo sutil y acento verde suave.
- Espacio negativo, alineaciones limpias y animaciones discretas.
- Sin neón, gradientes, glassmorphism ni exceso de cajas.

### Paleta Obsidian
- Fondo #101310.
- Superficies #171C17 y #1D241D.
- Texto #E8EDE4; muted #879184; auxiliar #B5C0B0.
- Acento #C7E8A0; secundario #91B875; detalle #D9B98C.
- Líneas #2B342B.

### Interacción
- Flechas arriba/abajo o J/K: navegar.
- Enter: abrir.
- Q/Esc: cerrar y restaurar terminal.
- Mouse/touch cuando el emulador lo soporte.
- En terminales estrechas se ocultan detalles secundarios, no acciones esenciales.

## Referencias para estudiar
- AppCUI-rs: widgets y galería https://github.com/gdt050579/AppCUI-rs
- OpenTUI: layout flexbox, renderables, scroll boxes e input https://github.com/anomalyco/opentui
- Bubble Tea + Lip Gloss https://github.com/charmbracelet/bubbletea
- Showcase de Bubble Tea https://github.com/stephenmatheis/tui-showcase-bubbletea

Son referencias, no dependencias nuevas. Mantener Go/Bubble Tea por ahora; no migrar framework solo por estética.

## Preview web
preview/index.html reproduce la composición en navegador a pantalla completa. Sin selectores externos. Ver docs/WEB-PREVIEW.md.

## Seguridad
- No elevar permisos al abrir.
- Binario en carpeta temporal única, eliminada al salir.
- No borrar caches persistentes ni carpetas generales.
- El TUI no particiona ni formatea discos.
- SHA-256 detecta corrupción, pero no protege ante un repositorio comprometido.

## Roadmap
No mostrar funciones como disponibles hasta implementarlas y probarlas: inventario USB, dual boot, borrado total, actualizador de dotfiles con rollback, presets, packs de aplicaciones, producción musical e IA local.