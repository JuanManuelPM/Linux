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
El futuro Launcher tendrá un único punto de entrada lógico. Puede requerir comandos/adaptadores distintos según shell y plataforma, pero abrirá una experiencia de menú común. El menú permitirá USB, setup, actualización, personalización, IA y diagnóstico. Todavía no existe como menú universal ni tiene comando de descarga probado.

## D-007 · GitHub como memoria durable
Cada agente debe leer AGENTS.md y docs/AI-CONTEXT.md, más decisiones, aprendizajes y notas del proyecto. Cada chat de trabajo sobre el repositorio agrega su registro cronológico.

## D-008 · Actualizaciones declarativas
Los dotfiles futuros se gestionan con manifiesto de propiedad, diff, backup, instalación atómica y rollback. Solo se retiran archivos explícitamente administrados por el proyecto. Pendiente.

## D-009 · Perfiles editables
Futuros presets: Balanced, Ultra-light y Familiar/Windows-like, con posibilidad de cambiar componentes antes de generar el plan. Pendiente.

## D-010 · IA local separada y limitada
IA local opcional, no parte de la instalación base. Modelos elegidos por hardware/licencia/espacio. Router determinista, RAG local y aprobación humana para acciones sensibles. Planificación.

## D-011 · README minimalista
README contiene tres toggles principales y nada de comandos de módulos en la portada:
1. Comando del Launcher (reservado hasta que exista un entrypoint real y probado).
2. Prompt universal de continuidad.
3. Notas, con subsecciones para historial cronológico y conocimiento permanente.

Los detalles técnicos viven en notas temáticas y documentos de proyecto. El README no debe confundir un módulo especializado con el producto principal.

## D-012 · Referencias visuales honestas
Usar capturas reales con crédito y enlace al autor. Conceptos visuales deben identificarse como tales. No simular botones tradicionales en i3.

## D-013 · Landing con jerarquía y bloques copiables
La página pública index.html separa ruta principal, proyectos y documentación. Extras usa toggles espaciados con subsecciones anidadas; comandos y prompts se presentan como bloques monoespaciados con botones de copiar visibles. Evitar listas largas de enlaces sin agrupación. La versión móvil mantiene una columna para instrucciones críticas.
**Estado:** index.html mantiene la landing interactiva anterior; este cambio solo rediseña README. La revisión de navegador y Pages sigue pendiente.

## D-014 · Historial de sesiones y notas permanentes separadas
Cada chat de trabajo sobre el repositorio agrega un archivo cronológico en docs/sessions/ con fecha/hora local y evidencia, aunque no haya cambios de código. El conocimiento reutilizable se mantiene por tema en docs/notes/ o docs/projects/. No sobrescribir sesiones anteriores ni duplicar notas permanentes.
**Fecha:** 2026-12-22.

## D-015 · Sintaxis visual fija para README y notas
Los toggles hermanos se separan con <br> fuera de cada <details>. Los summaries usan título en negrita y subtítulo en <sub>. Los comandos y prompts van en bloques de código para habilitar copiar. Cada componente de rice muestra selección actual, evidencia visual etiquetada y un toggle separado de Alternativas. Ver docs/notes/README-STYLE.md.
**Fecha:** 2026-12-22.

## D-016 · Inventario de rice basado en evidencia del repositorio
La selección actual se deriva de install.sh y config/i3/config. Un paquete instalado no equivale a un servicio activo o a un tema configurado. Alternativas y referencias externas deben etiquetarse como investigación y nunca presentarse como opciones instalables. Las capturas propias quedan pendientes hasta ejecutar el perfil en hardware.
**Fecha:** 2026-12-22.
