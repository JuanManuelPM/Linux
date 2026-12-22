# Terminal Launcher · diseño y estado

## Decisión de arquitectura

La app usa un único TUI nativo escrito en Go 1.25:
- Bubble Tea v2.0.2 para entrada, eventos, alternate screen y render declarativo.
- Lip Gloss v2.0.2 para color, espaciado, bordes y composición.
- Builds sin CGO para Windows, Linux y macOS.
- Lanzadores PowerShell/Bash pequeños: descargan release, verifican SHA-256, ejecutan y limpian.

No mantener una interfaz distinta por sistema. No introducir Python/Textual ni PowerShell como segunda UI.

## Estado de implementación

En la rama feat/temporary-terminal-launcher:
- cmd/linux-portable/ contiene el TUI, menú, donut ASCII y actualización.
- internal/platform/ limita acciones por host y mapea assets.
- launcher/windows.ps1 y launcher/unix.sh crean directorio temporal único, descargan el binario y checksums.txt, verifican SHA-256, ejecutan y limpian.
- .github/workflows/release.yml compila Windows amd64/arm64? No: Windows amd64, Linux amd64/arm64 y macOS amd64/arm64.
- Cada binario incorpora sourceRef=GITHUB_SHA y delega scripts del mismo commit inmutable.
- La app delega USB en usb-preparer/ y setup en install.sh.
- El menú solo habilita USB Windows/Linux, guía Debian, Setup Debian 13, Update, Notes y Exit.
- El auto-updater compara la versión, muestra fecha de publicación, descarga el binario de release con barra Pac-Man basada en bytes reales, verifica checksum y lanza un nuevo proceso desde otra carpeta temporal.
- Todavía falta CI verde, release v0.1.0, prueba de comandos y validación visual en sistemas reales.

## Diseño visual elegido

- Fondo oscuro; acentos cian (#75D7E8), violeta (#B9A4F4) y verde (#9AD9B0).
- Encabezado LINUX / PORTABLE, host, arquitectura y versión.
- Donut 3D ASCII discreto, generado en Go y desactivable con A.
- Navegación ↑/↓ o J/K; Enter abre; Q/Esc cierra.
- Alternate screen: al cerrar, restaura el contenido previo de la terminal.
- Panel con borde redondeado, descripciones cortas y estados legibles.
- Terminal estrecha: esconder donut y priorizar menú; no depender de Nerd Fonts.
- No inventar porcentajes; solo spinner/etapa si no existe progreso medible.

## Preview web y paridad

La preview navegable vive en `preview/index.html`. Su función es acelerar la iteración visual desde móvil y desktop, no reemplazar el TUI Go.

- Reproduce los colores y la jerarquía de Lip Gloss.
- El menú se basa en `internal/platform.MenuItems`; si cambia Go, actualizar la preview en el mismo PR.
- Desktop muestra layout amplio; celular horizontal y vertical pasan a modo compacto.
- La preview acepta teclado y touch para mover selección y abrir acciones simuladas.
- Android es únicamente un diseño exploratorio; no existe build Android/Termux soportado.
- La preview nunca ejecuta scripts, toca discos ni afirma que una acción se realizó.
- Es un render HTML de una cuadrícula tipográfica, no una captura de una terminal real. La validación final requiere ejecutar el binario en los emuladores anfitriones reales.

Ver [WEB-PREVIEW.md](WEB-PREVIEW.md) y [AI-VISUAL-RULES.md](AI-VISUAL-RULES.md).

## Referencias de calidad

- Fastfetch: resumen de sistema y jerarquía de información. https://github.com/fastfetch-cli/fastfetch
- donut.c: referencia de toroide ASCII 3D. https://github.com/arkorty/donut.c
- Bubble Tea: framework TUI y ejemplos. https://github.com/charmbracelet/bubbletea
- Lip Gloss: layout, color y bordes. https://github.com/charmbracelet/lipgloss
- Awesome README examples: https://github.com/agnezi/awesome-readme-examples

La preview web no debe presentarse como captura real. Las capturas reales deben incluir versión, host y procedencia.

## Seguridad y ciclo de vida

- No elevar permisos al abrir.
- El binario de la app vive en una carpeta temporal única.
- El launcher limpia su carpeta al salir; el proceso de auto-update limpia su propia carpeta.
- Owner PID marker + limpieza conservadora de carpetas abandonadas en el siguiente arranque.
- Los scripts de USB y Setup usan el mismo temp root de la app.
- No borrar caches persistentes ni carpetas generales.
- La caché ISO Debian permanece para evitar descargas repetidas.
- USB Preparer puede instalar Gpg4win si falta; Linux USB puede instalar dependencias; Linux Setup instala paquetes. Esos cambios pertenecen a la acción elegida, no al TUI.
- SHA-256 de checksums.txt detecta corrupción, pero no es firma del publicador y no protege contra repositorio/cuenta comprometidos.
- El TUI nunca implementa lógica propia de particionado, formateo ni escritura de USB.

## Futuras funciones (no habilitar hasta implementar y probar)

- Inventario USB con capacidad, espacio usado/libre, serial, particiones, montajes y etiquetas.
- Vista de nombres de archivos/carpetas de primer nivel para ayudar a identificar pendrives, sin leer contenido.
- Preparar para esta PC vs otra PC.
- Instalador guiado, dual boot y borrado total con revisión de seguridad.
- Actualizador declarativo de dotfiles con manifiesto, diff, backup, atomicidad y rollback.
- Presets Balanced, Ultra-light, Familiar/Windows-like y Custom.
- Packs de aplicaciones, producción musical y plugins.
- Local AI, RAG, harness y diagnóstico.
- Fastfetch real opcional, después de verificar disponibilidad/licencia y decidir si aporta más que el resumen nativo.

No mostrar estas funciones como disponibles en el menú hasta que exista implementación, documentación y prueba.

## Microinteracciones
- El auto-updater muestra una barra Pac-Man (C comiendo puntos) basada en bytes descargados reales y Content-Length cuando el servidor lo informa.
- No mostrar porcentaje inventado si el servidor no informa tamaño; en ese caso animar el cursor sin porcentaje.
- El donut del encabezado es una animación ASCII 3D propia, de baja frecuencia, desactivable con A y oculta en terminales angostas.
- Fastfetch queda como referencia opcional para una futura pantalla de diagnóstico; no es dependencia de la app.
- Descarga de ISO: Windows muestra el progreso nativo de PowerShell durante el archivo grande; Linux conserva la barra de curl.

## Tamaño de letra y ventana

La TUI no cambia el perfil ni el tamaño de fuente del emulador. PowerShell, Windows Terminal, GNOME Terminal, Kitty y macOS Terminal controlan eso por separado. La app mejora jerarquía, contraste, espaciado y color sin modificar preferencias persistentes del usuario ni redimensionar ventanas de forma no portable.
