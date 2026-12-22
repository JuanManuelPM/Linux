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
El comando por sistema anfitrión descarga una app temporal compartida. El menú unificado delega en los scripts canónicos. La primera versión solo muestra acciones ya implementadas. Personalización, IA y diagnóstico avanzado siguen pendientes.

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

## D-013 · Un TUI Go compartido
La aplicación usa Go 1.25, Bubble Tea v2 y Lip Gloss v2. No mantener interfaces independientes por shell. Los scripts PowerShell/Bash solo descargan, verifican, ejecutan y limpian.

## D-014 · La app no se instala
Cada launcher usa una carpeta temporal única y la elimina al salir. El actualizador abre la nueva versión desde otra carpeta temporal. No crear servicios, accesos directos ni archivos de app persistentes.

## D-015 · Cache ISO es dato, no residuo de la app
La caché Debian se conserva para evitar descargas repetidas. Las carpetas de trabajo de USB se eliminan al finalizar. No borrar la caché durante cierre/actualización.

## D-016 · Publicación por release y checksum
Los binarios multiplataforma se publican mediante tags v*. Los lanzadores y el actualizador verifican SHA-256 antes de ejecutar. El checksum no protege contra un repositorio/cuenta comprometidos; no describirlo como firma criptográfica del autor.

## D-017 · Menú honesto y acotado
Solo aparecen acciones compatibles: USB Windows/Linux, guía Debian, Linux Setup solo Debian 13, actualización, notas y cerrar. Dual boot, borrado de discos, instalador automático, USB macOS, explorador detallado, perfiles y Local AI no se muestran como disponibles hasta implementar y probarlos.

## D-018 · Los scripts delegados quedan fijados al commit del release
Cada binario contiene sourceRef=GITHUB_SHA. Los scripts auxiliares se descargan de ese SHA, no de main, para evitar que una app antigua ejecute scripts nuevos incompatibles. Ejecución desde un archivo temporal junto al binario y limpieza al terminar.

## D-019 · Process substitution conserva el TTY
El comando Linux/macOS público usa bash -c con command substitution y exec bash -c. Así el script se pasa como argumento y stdin sigue conectado a la terminal. No usar curl | bash porque el pipe de descarga rompe los menús interactivos.

## D-020 · Progreso visual solo con bytes reales
La actualización de la app usa una barra Pac-Man basada en bytes leídos y Content-Length. Si el servidor no informa tamaño, no inventar porcentaje. La animación del donut es decorativa y puede desactivarse.

## D-021 · Limpieza segura de temporales abandonados
Los launchers guardan un PID owner marker y en el siguiente arranque limpian solo carpetas propias con marcador válido cuyo proceso ya no existe. Los temporales de USB y Setup viven dentro del directorio temporal de la app. No borrar carpetas ajenas ni carpetas sin marcador.

## D-022 · Releases solo desde main integrado
El workflow de release exige tag semver estable y que el commit sea ancestro de origin/main. No se publican binarios desde ramas de prueba ni antes de revisión/merge. Esto evita publicar accidentalmente una versión incompleta.
