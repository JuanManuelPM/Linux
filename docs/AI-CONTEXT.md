# Linux Portable · contexto canónico para humanos e IA

> Última revisión: 2026-12-22. Esta es la memoria central del proyecto. Actualizarla cuando cambien arquitectura, estado, comandos o decisiones.

## Propósito

Crear un entorno Linux portable, repetible, seguro y personalizable, gestionado desde un repositorio público. La experiencia inicial debe ser tan simple que una persona sin conocimientos técnicos pueda elegir su sistema anfitrión, copiar un comando y responder las confirmaciones. La complejidad vive en la terminal y en las notas desplegables.

La IA que mantenga el proyecto debe leer esta memoria, detectar contradicciones y proteger decisiones anteriores. No debe asumir que una idea ya está implementada ni que una conversación nueva conserva contexto.

## Principios no negociables

1. Minimalismo primero: la portada muestra solo lo necesario; lo demás va en Extras.
2. Una entrada por sistema anfitrión: Windows, Linux y macOS requieren comandos propios por diferencias de shell/permisos. Después se busca un menú común.
3. Una sola fuente de verdad: no mantener scripts duplicados ni documentación contradictoria.
4. Proyectos separados: USB, instalación/configuración del escritorio e IA local son productos distintos.
5. Sin automatismos destructivos ocultos: mostrar modelo, capacidad, serial, particiones y montajes; nunca elegir un disco automáticamente.
6. Revalidar identidad del destino justo antes de escribir y exigir confirmación inequívoca.
7. Privilegios mínimos: elevar solo para la operación que lo requiera.
8. Idempotencia y reversibilidad: diff, backup, instalación atómica y rollback.
9. No borrar archivos ajenos: solo limpiar archivos registrados como administrados por el proyecto.
10. No inventar compatibilidad: cada sistema operativo/distribución necesita implementación y pruebas.
11. Apariencia validada en sistema real: no confundir capturas, conceptos y software instalado.
12. IA local privada por defecto: sin telemetría, sin shell arbitrario y sin red implícita.
13. Cada decisión, error repetido o cambio de estado se registra junto con el cambio de código.

## Mapa de proyectos y estado

| Proyecto | Objetivo | Estado |
|---|---|---|
| USB Preparer | Ventoy + ISO oficial Debian verificada | Windows/Linux implementados; falta prueba física |
| Linux Setup | Configurar Debian 13 ya instalado | Perfil i3 base implementado; falta prueba real |
| Terminal Launcher | Menú temporal universal que unifique tareas | Prototipo PowerShell de inventario/USB; menú pendiente |
| Desktop Profiles / Rice | Dotfiles y perfiles visuales modulares | i3 base; presets y selector pendientes |
| Local AI | IA autónoma local, segura, router y RAG | Planificación; no instalable hoy |
| Multi-distro | Ubuntu/Fedora/Arch | Diseño futuro; Debian primero |

No mezclar el proyecto Prometeo ni otros proyectos personales con este repositorio.

## Experiencia pública deseada

La primera pantalla debe mostrar:
1. Nombre y propósito en una línea.
2. Preparar pendrive con comandos separados por Windows y Linux. macOS debe decir que el flasheo automatizado no está soportado.
3. Instalar Debian normalmente desde el pendrive.
4. Configurar un Debian existente con el comando de Linux Setup.
5. Un solo bloque Extras con toggles anidados para proyectos, notas, referencias, decisiones y pendientes.
6. Un prompt corto para que otra IA lea este contexto.

README es una guía breve para principiantes. index.html es la página interactiva y debe mantener separación visual clara entre comandos, prompts y toggles de Extras. Los bloques copiables deben tener botón visible y fallback. No poner opciones técnicas ni una lista de pendientes en la portada.

## Comandos públicos actuales

No cambiar estos comandos sin actualizar README, index.html, documentación y pruebas.

### Windows · USB Preparer

Abrir PowerShell y ejecutar:

    [Net.ServicePointManager]::SecurityProtocol=[Net.SecurityProtocolType]::Tls12; irm https://raw.githubusercontent.com/JuanManuelPM/Linux/main/usb-preparer/windows/start.ps1 | iex

El lanzador descarga el preparador desde GitHub. El preparador solicita elevación de administrador, comprueba dependencias, verifica firma OpenPGP del manifiesto Debian y SHA-512 de la ISO, muestra discos y exige confirmación con serial. La primera instalación de Ventoy borra el pendrive elegido.

### Linux · USB Preparer

    bash <(curl -fsSL https://raw.githubusercontent.com/JuanManuelPM/Linux/main/usb-preparer/linux/prepare.sh)

El script admite APT, DNF, Pacman y Zypper para dependencias. El flujo requiere Linux, sudo, disco USB identificable y serial. Verifica firma Debian/SHA-512 y checksum SHA-256 de Ventoy.

### macOS

No existe preparador de flasheo automatizado. No presentar el script Linux como compatible con macOS. Una herramienta gráfica externa puede usarse manualmente, pero no forma parte del flujo automatizado.

### Debian 13 · Linux Setup

    curl -fsSL https://raw.githubusercontent.com/JuanManuelPM/Linux/main/install.sh -o linux-portable-install.sh && less linux-portable-install.sh && bash linux-portable-install.sh

Se ejecuta después de instalar Debian 13, desde el usuario normal con sudo. Comprueba distribución/versión, pide confirmación, instala paquetes y respalda la configuración i3 existente antes de descargar la configuración del repositorio. No particiona ni formatea discos.

**Importante:** install.sh todavía no es un gestor declarativo completo de dotfiles. No tiene manifiesto de propiedad, diff, rollback transaccional ni limpieza segura de componentes retirados.

## USB Preparer

- Ventoy, no flasheo raw de la ISO, para guardar varias imágenes y reutilizar el USB.
- Resolver Debian Stable DVD-1 amd64 desde el directorio oficial; no hardcodear versión puntual.
- Verificar firma OpenPGP de SHA512SUMS antes de confiar en SHA-512 de ISO.
- Verificar paquete Ventoy con checksum del release.
- Reutilizar ISO verificada desde caché local/USB y comprobarla antes de usar.
- Instalar Ventoy por primera vez es destructivo. Actualizar Ventoy existente debe preservar datos.
- Mostrar modelo, capacidad, serial, bus, particiones, volúmenes y montajes.
- No reducir NTFS, particionar discos internos ni instalar Debian en el disco de la PC.
- DVD-1 permite una instalación base más útil sin red; paquetes/actualizaciones fuera del medio requieren Internet.

Pendientes: pruebas físicas Windows/Linux; escenarios con varios discos, serial ausente, USB con datos, Ventoy existente, desconexión y hash incorrecto; revalidación Linux; macOS sin soporte de flasheo.

Ver docs/projects/USB-PREPARER.md y usb-preparer/ para la implementación.

## Instalación del sistema operativo

Preparar USB no es instalar Debian. Hoy el usuario arranca Ventoy e instala Debian normalmente. La instalación automatizada futura puede tener modo guiado, automático con comprobaciones fuertes y modo manual. No reducir ni borrar particiones por inferencia. Disk 0, /dev/sda, etiquetas de volumen o espacio libre dentro de NTFS no identifican por sí solos un destino seguro.

## Linux Setup y desktop

### Perfil real actual

- Debian 13.
- i3wm sobre X11.
- i3bar + i3status.
- Rofi.
- Kitty.
- Picom.
- Firefox ESR.

i3 es tiling: organiza ventanas en contenedores y workspaces. No simular controles de minimizar/maximizar/cerrar de un escritorio tradicional.

### Personalización futura

Perfiles: Balanced/default, Ultra-light, Familiar/Windows-like y Custom. Cada preset requiere previews reales, componentes exactos, impacto/compatibilidad y qué instalará/retirará. Debe poder editarse antes de generar plan. No ofrecer combinaciones sin dotfiles, dependencias y pruebas.

### Actualizador declarativo deseado

Descargar manifiesto y archivos versionados; detectar sistema/versión/usuario; comparar estado; mostrar diff; respaldar archivos administrados; instalar atómicamente; retirar solo archivos registrados como propiedad del proyecto; validar; rollback; registrar resultado. Nunca borrar ~/.config entero ni carpetas por coincidencia de nombre.

Ver docs/projects/DESKTOP.md.

## Terminal Launcher

La UI PowerShell actual muestra banner, host/CPU/memoria y discos. No existe menú universal. El menú futuro debe detectar host, mostrar solo acciones compatibles, pedir permisos justo antes de necesitarlos y no descargar modelos ni flashear discos al abrirlo. Ver docs/TERMINAL-DESIGN.md.

## IA local autónoma y segura

Estado: planificación. No descargar modelos en la instalación base. Objetivos: inventario hardware, selección de modelos por RAM/VRAM/licencia/tamaño/latencia, llama.cpp/GGUF, router determinista, RAG local, documentos Markdown/Obsidian y memoria editable. El modelo no es una política de seguridad: separar planner, policy gate y executor; allowlist tipada, usuario sin privilegios, sandbox, red desactivada por defecto en modo offline, aprobación humana, límites de recursos y logs sin secretos. Ver docs/projects/LOCAL-AI.md.

## Multi-distro

Debian es la primera y única distro soportada por Linux Setup hoy. Ubuntu/Fedora/Arch requieren adaptadores separados y pruebas propias.

## README y GitHub

README breve con comandos por sistema y pasos esenciales. index.html es la página interactiva. Extras usa details/summary con separación visual, enlaces agrupados y bloques copiables. GitHub README no admite CSS/JS arbitrario. No usar columnas para instrucciones críticas en móvil. GIF solo si muestra una función real.

## Archivos clave

README.md, index.html, AI-PROMPT.md, AGENTS.md, .github/copilot-instructions.md, docs/AI-CONTEXT.md, docs/DECISIONS.md, docs/LEARNINGS.md, docs/ROADMAP.md, docs/projects/, usb-preparer/, install.sh, config/i3/ y ui/powershell/.

## Cierre obligatorio de cada sesión

Actualizar estado y pendientes; registrar decisiones/aprendizajes; actualizar comandos/rutas si cambian; ejecutar pruebas; comprobar enlaces; dejar commit y limitaciones. Seguir el estándar de notas de AGENTS.md. El siguiente agente debe continuar desde estos archivos, no pedirle al usuario que reconstruya la historia.
