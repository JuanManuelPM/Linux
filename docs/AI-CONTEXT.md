# Linux Portable · contexto canónico

> Revisión: 2026-12-22. Esta es la memoria viva del proyecto. Actualizarla en el mismo cambio que altere código, comandos, arquitectura o estado.

## Propósito

Un repositorio público que ofrece una consola temporal para preparar medios de instalación, configurar Debian y, en el futuro, gestionar perfiles de escritorio y herramientas locales. La experiencia pública debe ser extremadamente sencilla: abrir GitHub, copiar un comando según el sistema anfitrión y entrar a una aplicación de terminal.

La memoria durable vive en GitHub, no en el historial de chat. Toda IA que continúe el proyecto debe leer AGENTS.md y este documento antes de proponer o modificar código.

## Principios no negociables

1. Minimalismo primero: README muestra solo tres comandos por sistema y un bloque Extras.
2. Una entrada por anfitrión: Windows, Linux y macOS necesitan comandos distintos por shell y permisos; luego se abre el mismo TUI.
3. Una sola fuente de verdad por función. No duplicar USB Preparer, Linux Setup ni el launcher.
4. Diferenciar preparado USB, instalación Debian, configuración de escritorio y futura IA.
5. Privilegios mínimos: no elevar al abrir la consola; pedir permisos justo antes de una acción que los requiere.
6. Nunca elegir un disco automáticamente ni borrar un disco interno por inferencia.
7. Revalidar identidad de un USB justo antes de escribir y exigir confirmación inequívoca.
8. Cambios idempotentes, reversibles y auditables.
9. No borrar archivos del usuario: solo retirar archivos que un manifiesto declare propiedad del proyecto.
10. No declarar compatibilidad sin implementación y pruebas en ese entorno.
11. No confundir maqueta visual con captura real o función disponible.
12. Sin telemetría. Sin ejecución remota arbitraria. Sin comandos de IA ejecutados directamente en shell.
13. Cada decisión, error repetido y cambio de estado se documenta junto al código.
14. Nunca afirmar que una prueba física pasó si no hay evidencia real.

## Estado de proyectos

| Proyecto | Estado real |
|---|---|
| USB Preparer | Windows y Linux implementados; falta prueba física |
| Linux Setup | Perfil i3 base para Debian 13; falta prueba VM/hardware |
| Terminal Launcher | TUI Go/Bubble Tea implementado en rama de trabajo; pendiente CI, release y prueba en Windows/Linux/macOS |
| Desktop Profiles / Rice | Base i3; presets e intercambios de componentes pendientes |
| Dotfiles updater | Diseño; no existe todavía un gestor declarativo completo |
| Local AI / RAG | Planificación; no instalar ni descargar modelos todavía |
| Multi-distro | Debian primero; Ubuntu/Fedora/Arch futuros |

No mezclar Prometeo ni otros proyectos personales en este repositorio.

## Entrada pública y comandos

El README solo debe mostrar:
- Windows PowerShell: `[Net.ServicePointManager]::SecurityProtocol=[Net.SecurityProtocolType]::Tls12; & { irm https://raw.githubusercontent.com/JuanManuelPM/Linux/main/launcher/windows.ps1 | iex }`
- Linux: `bash -c 'script=$(curl -fsSL https://raw.githubusercontent.com/JuanManuelPM/Linux/main/launcher/unix.sh 2>/dev/null || wget -qO- https://raw.githubusercontent.com/JuanManuelPM/Linux/main/launcher/unix.sh) && [ -n "$script" ] && exec bash -c "$script"'`
- macOS: el mismo launcher Unix.

La consola temporal se descarga desde GitHub Releases, verifica SHA-256, ejecuta el binario y limpia el directorio temporal al cerrar. No requiere Go, Python ni instalar una aplicación. El botón de actualización consulta el último release, muestra su fecha, descarga el binario nuevo con progreso Pac-Man basado en bytes reales, verifica SHA-256 y relanza la aplicación desde otro directorio temporal.

**Estado de publicación:** estos comandos son el contrato público previsto. En la rama feat/temporary-terminal-launcher están los scripts y el TUI; no considerar el comando operativo hasta que el PR esté integrado en main y exista al menos un release v0.1.0 con los cinco assets y checksums.txt. No inventar URL de descarga alternativa.

### Assets de release

- linux-portable-windows-amd64.exe
- linux-portable-linux-amd64
- linux-portable-linux-arm64
- linux-portable-darwin-amd64
- linux-portable-darwin-arm64
- checksums.txt

El workflow .github/workflows/release.yml publica al crear un tag v*. El CI normal valida Go, Bash, PowerShell, JSON, enlaces y HTML/JS.

### Tecnología elegida

- Go 1.25.0 para desarrollo/build.
- Bubble Tea v2.0.2 para TUI.
- Lip Gloss v2.0.2 para estilos y composición.
- Builds CGO_ENABLED=0.
- Un solo TUI compartido; lanzadores por OS solo descargan, verifican, ejecutan y limpian.

### Menú real previsto en esta primera versión

- Windows: Preparar un pendrive, Guía de instalación, Buscar actualizaciones, Notas y proyectos, Cerrar.
- Linux Debian 13: las opciones anteriores más Configurar este Debian.
- Linux de otra distribución: USB, guía, actualizaciones, notas y cerrar.
- macOS: guía, actualizaciones, notas y cerrar. No flashea USB.
- Opciones no implementadas no deben aparecer como activas.

El TUI usa alternate screen, navegación por teclado, panel oscuro, cian/violeta/verde y un donut ASCII 3D opcional. En terminales pequeñas se debe priorizar legibilidad y esconder adornos. No depender de Nerd Fonts.

## Temporales, cachés y efectos persistentes

La aplicación en sí:
- Binario descargado a una carpeta temporal única.
- Launcher Windows/Linux/macOS limpia esa carpeta al cerrar.
- El auto-updater usa otra carpeta temporal para el proceso nuevo; ese proceso limpia su carpeta al salir.
- No crea servicios, accesos directos ni carpetas de instalación.
- Si GitHub está caído o no hay conexión, el launcher no puede descargar/actualizar.

Datos que sí persisten intencionalmente:
- ISO Debian verificada: Windows en LOCALAPPDATA/LinuxPortable/ISO; Linux en XDG_CACHE_HOME o ~/.cache/linux-portable/usb/iso. Se conserva para no descargar varios GB otra vez.
- El USB ya preparado conserva Ventoy e ISO.
- Windows USB Preparer puede instalar Gpg4win si falta GnuPG; esa dependencia queda instalada en Windows. No confundir con la app temporal.
- Linux USB Preparer instala dependencias faltantes mediante el gestor de paquetes.
- Linux Setup instala paquetes del sistema y conserva backups de configuración i3.

Temporales de trabajo del USB:
- Windows: carpeta temporal única, eliminada en finally.
- Linux: mktemp con trap de limpieza.
- No borrar la caché ISO al cerrar la app.

## USB Preparer

Implementación única:
- Windows: usb-preparer/windows/start.ps1 → prepare.ps1.
- Linux: usb-preparer/linux/prepare.sh.

Flujo:
1. Detectar dependencias y host.
2. Resolver Debian Stable DVD-1 amd64 desde el índice oficial.
3. Verificar firma OpenPGP de SHA512SUMS con huella completa.
4. Verificar SHA-512 de ISO.
5. Descargar Ventoy oficial y verificar checksum del release.
6. Mostrar dispositivos y sus datos de identificación.
7. Elegir el USB manualmente.
8. Confirmar con serial.
9. Instalar Ventoy por primera vez (destructivo) o actualizar Ventoy existente preservando datos.
10. Copiar ISO y verificarla de nuevo desde el USB.
11. Escribir manifest.

No hace hoy:
- instalar Debian en disco interno;
- automatizar dual boot;
- borrar el disco actual;
- reducir NTFS;
- elegir automáticamente un USB;
- flashear desde macOS;
- mostrar una galería completa de nombres/archivos de cada USB.

Pendientes: pruebas físicas Windows/Linux, múltiples discos, serial ausente, USB con datos, Ventoy existente, interrupciones, hash/firma inválidos y recuperación.

La futura vista de USB debe ser de solo lectura antes de elegir destino y mostrar modelo, serial, bus, capacidad, espacio usado/libre, particiones, etiquetas, montajes y nombres de archivos/carpetas de primer nivel bajo acción explícita. No leer contenido de archivos ni escanear todo el dispositivo automáticamente.

Ver docs/projects/USB-PREPARER.md y usb-preparer/.

## Instalación de Debian

Preparar un USB no instala Debian. Hoy se arranca Ventoy, se elige la ISO y se usa el instalador oficial de Debian normalmente.

Futuro menú:
- instalación guiada simple;
- preparar USB para esta PC o para otra;
- modo automático solo con hardware/particionado inequívocos y vista previa;
- dual boot solo con espacio no asignado real y comprobaciones de EFI, Windows, BitLocker y hibernación;
- modo avanzado/manual.

El borrado total solo podría existir como opción avanzada, con identificación inequívoca del disco y confirmación de texto específico. No se implementa en esta versión.

## Linux Setup y escritorio

Perfil base actual:
- Debian 13.
- i3wm sobre X11.
- i3bar + i3status.
- Rofi.
- Kitty.
- Picom.
- Firefox ESR.

i3 es tiling: organiza ventanas en contenedores/workspaces. No simular botones minimizar/maximizar/cerrar como un escritorio tradicional.

`install.sh` solo funciona en Debian 13, requiere usuario normal y sudo, instala paquetes, respalda configuración i3 anterior y descarga la configuración actual. No particiona ni formatea. No es todavía un actualizador declarativo: no tiene manifiesto de propiedad, diff, rollback transaccional ni limpieza de componentes retirados.

Futuros perfiles:
- Balanced/default.
- Ultra-light.
- Familiar/Windows-like.
- Custom por componentes: WM, barra, launcher, terminal, compositor, shell, prompt, fuentes, iconos, cursor, tema, wallpaper y utilidades.

Cada perfil requiere preview real, lista exacta de paquetes/dotfiles, compatibilidad, conflictos y plan antes de aplicar.

## Actualizador declarativo de dotfiles

Objetivo futuro:
1. Manifiesto de archivos administrados.
2. Detectar SO, versión y usuario.
3. Comparar estado actual con el deseado.
4. Mostrar diff y lista de crear/cambiar/retirar.
5. Backup.
6. Instalación atómica.
7. Retirar solo archivos propios registrados que desaparecen del manifiesto.
8. Validar sintaxis/servicios.
9. Rollback si falla.
10. Registrar versión instalada y resultado.

Nunca borrar ~/.config entero ni carpetas por coincidencia de nombre. No tocar archivos desconocidos.

## Packs de aplicaciones y producción

Pendiente de investigar y catalogar, no instalar aún:
- Navegador: Firefox.
- Comunicación: Discord.
- Notas/conocimiento: Obsidian.
- Producción musical: DAW, plugins, instrumentos, efectos y dependencias libres.
- Fuentes, iconos, wallpapers y utilidades.
- Cada ficha futura debe incluir imagen real, licencia, repositorio oficial, método de instalación, compatibilidad, tamaño y estado (investigando/listo/instalable).

Los packs deben ser modulares, actualizables y capaces de retirar solo componentes administrados por manifiesto.

## IA local autónoma y segura

Estado: planificación. No descargar modelos en la instalación base.

Objetivos:
- inventario de hardware;
- selección de modelos por RAM/VRAM, licencia, tamaño, velocidad y cuantización;
- evaluar llama.cpp y GGUF;
- router determinista;
- RAG local, primero evaluar SQLite FTS5;
- documentos Markdown/Obsidian y memoria editable;
- modo offline/online explícito;
- harness con herramientas limitadas y permisos granulares.

Seguridad:
- el modelo no es una política de seguridad;
- no ejecutar texto generado directamente en shell;
- separar planner, policy gate y executor;
- allowlist de herramientas y argumentos tipados;
- usuario sin privilegios y sandbox;
- red desactivada por defecto en modo offline;
- aprobación humana para acciones sensibles;
- defensa contra prompt injection;
- límites de recursos y logs sin secretos;
- mostrar origen/licencia/checksum/espacio antes de descargar modelos.

Ver docs/projects/LOCAL-AI.md.

## Multi-distro

Debian es la única distro soportada por Linux Setup hoy. Futuro: Ubuntu, Fedora y Arch con adaptadores separados para paquetes, versiones, servicios, cadena de confianza y pruebas. No reutilizar APT para todas.

## README, web y memoria

- README.md: comandos por anfitrión + Extras plegable; no mostrar tres operaciones separadas.
- index.html: misma experiencia de una columna, comandos copiables y Extras anidado.
- docs/images/terminal-preview.svg: preview conceptual, no captura real.
- AI-PROMPT.md: prompt para chats nuevos.
- AGENTS.md: protocolo obligatorio.
- docs/DECISIONS.md: decisiones vigentes.
- docs/LEARNINGS.md: errores y prevención.
- docs/ROADMAP.md: pendientes.
- docs/TESTING.md: pruebas reales/CI.
- docs/projects/: notas específicas: USB Preparer, USB inventory, instalación, escritorio, dotfiles updater, app catalog, music production, wallpapers y Local AI.
- usb-preparer/: única implementación USB.
- cmd/linux-portable/: TUI y actualización.
- launcher/: bootstrap temporal por sistema.
- .github/workflows/release.yml: releases por tag.

## Cierre obligatorio de cada sesión

Leer memoria antes de empezar. Actualizar estado, decisiones, aprendizajes y pendientes junto con el código. Ejecutar pruebas y citar resultados exactos. Verificar enlaces, comandos y compatibilidad. Separar lo que está en rama, mergeado, publicado y probado. El siguiente agente no debe pedirle al usuario que reconstruya el contexto.

### Pinning de scripts y TTY

Los binarios release reciben dos variables por linker: version y sourceRef=GITHUB_SHA. USB Windows, USB Linux y install.sh se descargan desde raw.githubusercontent.com/<repo>/<sourceRef>/<path>. Así el script que se ejecuta corresponde al código exacto con el que se compiló el binario, incluso si main cambia después.

Los scripts se guardan dentro del directorio temporal del ejecutable y se eliminan al volver al menú. El stdin/stdout/stderr se hereda para que Read-Host, read, sudo y las confirmaciones funcionen en la terminal original.

El comando Unix usa un bash -c con command substitution y luego exec bash -c; conserva stdin de terminal y permite comprobar el código de descarga. No usar curl | bash ni process substitution sin validar el estado de curl.

### Microinteracciones del TUI
- Donut ASCII 3D propio, animación desactivable con A y oculta en terminales angostas.
- Primer launcher: progreso nativo de curl/wget en Unix y PowerShell en Windows.
- Auto-update: barra Pac-Man basada en bytes reales y Content-Length. Si no hay Content-Length, no mostrar porcentaje inventado.
- Descarga ISO: Windows muestra progreso nativo de PowerShell; Linux conserva la barra de curl.
- Fastfetch es una referencia para un futuro diagnóstico, no una dependencia instalada por la app.

### Limpieza ante cierres forzados

El launcher escribe .owner.pid en su directorio temporal. El actualizador hace lo mismo en el directorio de la nueva versión y espera a que termine, evitando que el shell recupere el prompt mientras el TUI nuevo sigue leyendo el teclado. En el siguiente arranque, el launcher elimina solo directorios con prefijo propio, marcador PID válido y proceso dueño inexistente. Nunca limpia carpetas sin marcador. Los temporales de USB/Linux Setup se colocan dentro del directorio de la app.

## Índice obligatorio de notas por proyecto

Antes de tocar una parte, abrir su documento específico:
- USB y escritura de medios: docs/projects/USB-PREPARER.md
- Inventario de dispositivos y vista de archivos: docs/projects/USB-INVENTORY.md
- Instalación, equipo anfitrión/destino y dual boot: docs/projects/INSTALLATION-FLOW.md
- Escritorio, rice y perfiles: docs/projects/DESKTOP.md
- Actualizador declarativo y rollback de dotfiles: docs/projects/DOTFILES-UPDATER.md
- Catálogo de aplicaciones y licencias: docs/projects/APP-CATALOG.md
- Producción musical y plugins: docs/projects/MUSIC-PRODUCTION.md
- Wallpapers: docs/projects/WALLPAPERS.md
- IA local, harness, RAG y policy gate: docs/projects/LOCAL-AI.md

El índice no sustituye el código real. Leer la nota, inspeccionar implementación y verificar qué está efectivamente disponible.

- Diseño y evolución de la TUI: docs/TERMINAL-DESIGN.md.


## Web preview y sistema visual (2026-12-22)

- `preview/index.html` es una preview interactiva de la TUI para iterar desde celular y desktop.
- Reproduce los tokens y la jerarquía de Bubble Tea/Lip Gloss, y refleja las opciones reales de `internal/platform.MenuItems`.
- Hosts disponibles en la preview: Windows, Linux, macOS y Android. Android es solo exploración visual; no existe binario Android/Termux soportado.
- Tamaños de prueba: desktop, 738×332 landscape y 332×738 portrait. Son marcos visuales, no una promesa sobre la densidad real de un terminal móvil.
- Los controles simulan navegación. No ejecutan scripts, no instalan Termux y no acceden a discos ni archivos.
- La preview no sustituye la TUI Go ni se considera captura real. La validación final requiere ejecutar el binario en Windows Terminal, GNOME Terminal y macOS Terminal.
- Contrato visual universal: `docs/AI-VISUAL-RULES.md`. Antes de cualquier trabajo UI, cada IA debe leerlo y seguir la escala 4/8/12/16/24/32/48 px, dejar 12 px bajo cada control y 16–24 px bajo grupos, probar portrait/landscape/desktop y atribuir GIFs/imágenes.
- README y landing page se mantienen deliberadamente mínimos; los detalles viven en Extras y documentos especializados.
- La URL canónica prevista de Pages es `https://juanmanuelpm.github.io/Linux/preview/`, pero Pages no está habilitado todavía. No presentarla como activa hasta comprobar un deployment exitoso. Para revisión inmediata se usa un visor externo apuntando a la rama de preview.
