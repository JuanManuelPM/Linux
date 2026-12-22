# Decisiones del proyecto

Una decisión solo cambia con una razón explícita, evidencia y actualización de este archivo.

## D-001 · Debian primero
Debian 13 es la primera distribución objetivo. Linux Setup no debe fingir soporte de Arch, Fedora o Ubuntu todavía.

## D-002 · USB Preparer separado de Linux Setup
Preparar el medio de arranque y configurar un sistema ya instalado son productos distintos. Preparar un pendrive no instala el sistema operativo.

## D-003 · Ventoy para reutilizar la ISO
Usar Ventoy y copiar la ISO verificada como archivo. No volver a flashear la ISO raw cada vez. Reutilizar ISO y caché cuando sea posible.

## D-004 · Windows y Linux primero para flasheo automatizado
Mantener flujos separados para Windows y Linux. macOS se documenta como no soportado para flasheo automatizado hasta disponer de un método seguro probado.

## D-005 · i3 en X11 como primer perfil
El perfil actual es i3wm, i3bar+i3status, Rofi, Kitty, Picom y Firefox ESR. No reemplazar componentes solo porque aparezcan en una referencia visual.

## D-006 · La terminal será la interfaz de operaciones
El futuro comando por sistema anfitrión descargará una interfaz temporal desde GitHub. El menú unificado permitirá USB, setup, actualización, personalización, IA y diagnóstico. Todavía no existe como menú universal.

## D-007 · GitHub como memoria durable
Cada agente debe leer AGENTS.md y docs/AI-CONTEXT.md, más decisiones, aprendizajes y notas del proyecto. Cada sesión significativa actualiza esos documentos junto con el código.

## D-008 · Actualizaciones declarativas
Los dotfiles futuros se gestionan con manifiesto de propiedad, diff, backup, instalación atómica y rollback. Solo se retiran archivos explícitamente administrados por el proyecto. Pendiente.

## D-009 · Perfiles editables
Futuros presets: Balanced, Ultra-light y Familiar/Windows-like, con posibilidad de cambiar componentes antes de generar el plan. Pendiente.

## D-010 · IA local separada y limitada
IA local opcional, no parte de la instalación base. Modelos elegidos por hardware/licencia/espacio. Router determinista, RAG local y aprobación humana para acciones sensibles. Planificación.

## D-011 · README minimalista
README para principiantes: comandos por sistema anfitrión y pasos esenciales arriba; detalles dentro de secciones plegables o documentos especializados.

## D-012 · Referencias visuales honestas
Usar capturas reales con crédito y enlace al autor. Conceptos visuales deben identificarse como tales. No simular botones tradicionales en i3.

## D-013 · Landing con jerarquía y bloques copiables
La página pública separa ruta principal, proyectos y documentación. Extras usa toggles espaciados con subsecciones anidadas; comandos y prompts se presentan como bloques monoespaciados con botones de copiar visibles. Evitar listas largas de enlaces sin agrupación. La versión móvil mantiene una columna para instrucciones críticas.
**Estado:** implementado en index.html el 2026-12-22; validación de navegador y Pages pendiente.
