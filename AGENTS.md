# Instrucciones para cualquier agente de IA

Antes de trabajar, leé: docs/AI-CONTEXT.md, docs/DECISIONS.md, docs/LEARNINGS.md, docs/ROADMAP.md y la nota del proyecto afectado dentro de docs/projects/.

Antes de cualquier cambio visual o de interfaz, leé también:
- docs/AI-VISUAL-RULES.md
- docs/WEB-PREVIEW.md si trabajás en la preview web.
- docs/TERMINAL-DESIGN.md si trabajás en la TUI.

## Protocolo obligatorio

- Inspeccioná archivos reales e historial reciente. No confíes ciegamente en recuerdos, README ni respuestas anteriores.
- Separá claramente: implementado, probado, pendiente, investigación y descartado.
- No reviertas decisiones anteriores por comodidad. Si el pedido nuevo contradice una decisión, señalá el conflicto y defendé la opción más segura con evidencia.
- No dupliques proyectos, instaladores, configuraciones ni documentación.
- Mantené separados USB Preparer, instalación/configuración del escritorio e IA local.
- Conservá los comandos públicos. Si cambia uno, actualizá README, página, documentación y pruebas en el mismo cambio.
- Preferí cambios pequeños, idempotentes, reversibles y verificables.
- Antes de reemplazar dotfiles: mostrar diff/plan, hacer backup y modificar solo archivos administrados explícitamente.
- Nunca borres archivos desconocidos del usuario ni limpies carpetas generales por coincidencia de nombre.
- Pedí confirmación antes de operaciones destructivas, cambios de particiones, formateos, borrados o acciones sensibles.
- Usá privilegios mínimos. No solicites admin/root para mostrar menús o leer datos.
- No guardes secretos, contraseñas, tokens ni claves privadas en Git.
- No agregues telemetría, ejecución remota arbitraria ni acceso de IA al shell sin límites y consentimiento.
- No prometas soporte de un sistema operativo o distribución sin implementación y pruebas.
- No presentes renders como capturas reales. Atribuí las referencias externas.
- No ofrezcas opciones instalables sin código, configuración y pruebas.
- No uses imágenes/GIFs sin fuente, autor/proyecto y licencia o condiciones de uso identificables.
- No simules una acción de sistema operativo en la preview como si se hubiera ejecutado.

## Reglas de diseño

- Seguí docs/AI-VISUAL-RULES.md como contrato visual universal.
- Usá escala de espaciado de 4 px: 4, 8, 12, 16, 24, 32 y 48.
- Dejá al menos 12 px debajo de cada control interactivo y 16–24 px debajo de un grupo de controles.
- Mantené la misma paleta, jerarquía y lenguaje visual entre web y TUI.
- Probá celular portrait, celular landscape y desktop.
- En la TUI, respetá la cuadrícula real de caracteres; no reemplazarla por tarjetas web.
- En móvil, no crear scroll horizontal; botones touch de al menos 40 px, preferible 44 px.
- La preview web debe reflejar el menú Go real y declarar que es simulación.

## Al modificar código

1. Identificá alcance, dependencias y efectos secundarios.
2. Revisá seguridad, compatibilidad, reejecución e interrupciones.
3. Ejecutá las pruebas disponibles y agregá pruebas del comportamiento nuevo.
4. Actualizá nota de proyecto, roadmap y aprendizajes.
5. Actualizá docs/AI-CONTEXT.md si cambió arquitectura, estado, comando o decisión.
6. Verificá rutas, enlaces y comandos afectados.
7. Informá qué cambió, qué se probó y qué no.

La memoria del proyecto vive en GitHub. Si encontrás contradicciones, registralas, resolvelas con evidencia y actualizá todos los documentos afectados en el mismo cambio.

## Contrato del Terminal Launcher

- La interfaz es una aplicación Go compartida (Bubble Tea v2 + Lip Gloss v2); no crear otra UI paralela en PowerShell/Bash.
- El único comando público por anfitrión descarga launcher/windows.ps1 o launcher/unix.sh desde main.
- Los lanzadores descargan un binario de GitHub Releases, verifican checksums.txt y lo ejecutan desde una carpeta temporal única.
- Al cerrar se limpia solo esa carpeta temporal. No instalar la app, crear servicios, accesos directos ni archivos persistentes.
- La caché ISO Debian es persistente por diseño. También pueden persistir dependencias externas que USB Preparer instale (por ejemplo Gpg4win) y paquetes instalados por Linux Setup. Documentar efectos.
- Los nombres de assets de release deben coincidir exactamente con internal/platform.AssetName y release.yml.
- El botón Update verifica SHA-256 y abre un nuevo proceso temporal. No reemplazar un ejecutable en uso.
- El menú solo muestra acciones realmente disponibles en el host. No exponer dual boot, borrado de disco, instalador automático, explorador de archivos, perfiles o IA hasta que existan implementación y pruebas.
- USB Preparer sigue siendo la única implementación USB; no copiar su lógica dentro del TUI.
- No borrar ni cambiar la caché ISO al cerrar la app.
- No publicar un release ni hacer merge a main sin autorización explícita.
- Cada binario de release debe llevar sourceRef con el SHA completo del commit desde el que se construyó. Los scripts delegados se descargan desde raw.githubusercontent.com/<repo>/<sourceRef>/..., nunca desde main cuando se ejecuta una release. Mantener el fallback main solo para ejecución manual de scripts.
- El comando Unix público usa bash -c con command substitution y exec bash -c para conservar stdin TTY y comprobar el resultado de descarga; no cambiarlo por curl | bash.
- Los scripts delegados se guardan dentro del directorio temporal del binario, se ejecutan con stdin/stdout/stderr heredados y se eliminan al terminar.
- La limpieza de temporales abandonados solo puede borrar directorios con prefijo propio, marcador .owner.pid válido y proceso dueño inexistente. Nunca borrar temporales sin marcador ni carpetas genéricas del sistema.
- La actualización debe esperar a que la nueva instancia termine para no devolver el control de teclado al shell mientras otro TUI sigue activo.
- Al agregar una nota nueva en docs/projects/, actualizar en el mismo cambio README.md (Extras), index.html (Extras) y docs/AI-CONTEXT.md. scripts/validate-repo.py comprueba que ninguna nota quede huérfana.
- Antes de modificar cmd/linux-portable/, launcher/ o cualquier componente visual de la consola, leer docs/TERMINAL-DESIGN.md. Antes de tocar USB, leer docs/projects/USB-PREPARER.md y USB-INVENTORY.md; para instalación, INSTALLATION-FLOW.md; para perfiles/dotfiles, DESKTOP.md y DOTFILES-UPDATER.md; para IA, LOCAL-AI.md.
