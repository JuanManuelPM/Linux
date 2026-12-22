# Linux Portable · contexto canónico para humanos e IA

> Última revisión: 2026-12-22. Esta es la memoria central del proyecto. Actualizarla cuando cambien arquitectura, estado, comandos o decisiones.

## Propósito

Crear un entorno Linux portable, repetible, seguro y personalizable, gestionado desde un repositorio público. La experiencia pública debe ser mínima: un punto reservado para el comando del Launcher, un prompt universal y notas desplegables. La complejidad vive en la terminal y en la documentación temática.

La memoria del proyecto se divide en dos capas:
- **Historial de sesiones:** registro cronológico e inmutable de cada sesión significativa de IA en docs/sessions/.
- **Notas permanentes:** conocimiento técnico y decisiones actuales organizadas por tema en docs/notes/ y docs/projects/.

La IA que mantenga el proyecto debe leer esta memoria, detectar contradicciones y proteger decisiones anteriores. No debe asumir que una idea ya está implementada ni que una conversación nueva conserva contexto.

## Principios no negociables

1. Minimalismo primero: la portada muestra solo Comando, Prompt y Notas.
2. Un único punto de entrada lógico para el futuro Launcher; la sintaxis puede variar por shell/plataforma.
3. Una sola fuente de verdad: no mantener scripts duplicados ni documentación contradictoria.
4. Proyectos separados: USB, instalación/configuración del escritorio e IA local son módulos/proyectos distintos.
5. Sin automatismos destructivos ocultos: mostrar modelo, capacidad, serial, particiones y montajes; nunca elegir un disco automáticamente.
6. Revalidar identidad del destino justo antes de escribir y exigir confirmación inequívoca.
7. Privilegios mínimos: elevar solo para la operación que lo requiera.
8. Idempotencia y reversibilidad: diff, backup, instalación atómica y rollback.
9. No borrar archivos ajenos: solo limpiar archivos registrados como administrados por el proyecto.
10. No inventar compatibilidad: cada sistema operativo/distribución necesita implementación y pruebas.
11. Apariencia validada en sistema real: no confundir capturas, conceptos y software instalado.
12. IA local privada por defecto: sin telemetría, sin shell arbitrario y sin red implícita.
13. Cada decisión, error repetido o cambio de estado se registra junto con el cambio de código. Cada chat de trabajo sobre el repositorio deja un registro de sesión, incluso si no modificó código.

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

## Experiencia pública · README

README.md contiene solo tres bloques principales:
1. **Comando para descargar la aplicación de terminal:** reservado al futuro Launcher. Mientras no exista un entrypoint universal implementado y probado, mostrar claramente que no está disponible. No reemplazarlo con comandos de USB o Setup.
2. **Prompt para continuar:** prompt universal copiable que ordena leer la memoria y registrar la siguiente sesión.
3. **Notas:** toggles anidados que separan historial cronológico de conocimiento permanente.

GitHub README admite Markdown y details/summary, pero no CSS/JavaScript arbitrario. Mantener una columna y jerarquía legible en móvil.

## Comandos públicos actuales

Los siguientes comandos siguen existiendo para sus módulos especializados. No son el comando del Launcher y no deben presentarse como tal.

### Windows · USB Preparer

    [Net.ServicePointManager]::SecurityProtocol=[Net.SecurityProtocolType]::Tls12; irm https://raw.githubusercontent.com/JuanManuelPM/Linux/main/usb-preparer/windows/start.ps1 | iex

El lanzador descarga el preparador desde GitHub. El preparador solicita elevación de administrador, comprueba dependencias, verifica firma OpenPGP del manifiesto Debian y SHA-512 de la ISO, muestra discos y exige confirmación con serial. La primera instalación de Ventoy borra el pendrive elegido.

### Linux · USB Preparer

    bash <(curl -fsSL https://raw.githubusercontent.com/JuanManuelPM/Linux/main/usb-preparer/linux/prepare.sh)

El script admite APT, DNF, Pacman y Zypper para dependencias. El flujo requiere Linux, sudo, disco USB identificable y serial. Verifica firma Debian/SHA-512 y checksum SHA-256 de Ventoy.

### macOS

No existe preparador de flasheo automatizado. No presentar el script Linux como compatible con macOS.

### Debian 13 · Linux Setup

    curl -fsSL https://raw.githubusercontent.com/JuanManuelPM/Linux/main/install.sh -o linux-portable-install.sh && less linux-portable-install.sh && bash linux-portable-install.sh

Se ejecuta después de instalar Debian 13, desde el usuario normal con sudo. Comprueba distribución/versión, pide confirmación, instala paquetes y respalda la configuración i3 existente antes de descargar la configuración del repositorio. No particiona ni formatea discos.

**Importante:** install.sh todavía no es un gestor declarativo completo de dotfiles. No tiene manifiesto de propiedad, diff, rollback transaccional ni limpieza segura de componentes retirados.

## Terminal Launcher

La UI PowerShell actual muestra banner, host/CPU/memoria y discos. No existe menú universal ni comando de descarga. El objetivo es un único punto de entrada lógico que detecte la plataforma y abra un menú de módulos compatibles. La implementación debe definir adaptadores por shell/plataforma sin duplicar la experiencia.

No declarar soporte Android/Termux, Linux o macOS para el Launcher hasta tener implementación y pruebas en cada entorno. Ver docs/notes/TERMINAL.md y docs/TERMINAL-DESIGN.md.

## Debian, desktop e i3

- Debian 13 es la única distribución objetivo del Linux Setup actual.
- Perfil base: i3wm sobre X11, i3bar+i3status, Rofi, Kitty, Picom y Firefox ESR.
- Polybar no forma parte del perfil instalado actual.
- Los presets Balanced, Ultra-light, Familiar/Windows-like y Custom siguen pendientes.
- El actualizador declarativo requiere manifiesto de propiedad, diff, backup, instalación atómica y rollback.

Ver docs/notes/DEBIAN.md, docs/notes/I3-RICE.md y docs/projects/DESKTOP.md.

## USB Preparer

Ventoy + Debian Stable DVD-1 amd64. Verifica firma OpenPGP de SHA512SUMS antes de confiar en SHA-512 de ISO y verifica checksum de Ventoy. Windows/Linux implementados; falta prueba física. macOS no soportado para flasheo automatizado.

Ver docs/projects/USB-PREPARER.md, usb-preparer/ARCHITECTURE.md y usb-preparer/SAFETY-MODEL.md.

## IA local autónoma y segura

Estado: planificación. No descargar modelos en la instalación base. Evaluar llama.cpp/GGUF, router determinista, RAG, Markdown/Obsidian y memoria editable. Separar planner, policy gate y executor; allowlist tipada, sandbox, privilegios mínimos, red explícita y aprobación humana para acciones sensibles.

Ver docs/projects/LOCAL-AI.md.

## Memoria y continuidad entre chats

- Prompt único: AI-PROMPT.md.
- Reglas para agentes: AGENTS.md.
- Historial cronológico: docs/sessions/README.md y un archivo por sesión significativa.
- Notas permanentes: docs/notes/README.md y archivos temáticos; las notas de proyectos siguen en docs/projects/.
- Código, documentación y registro de sesión deben quedar en el mismo commit.
- No inventar horas de inicio/cierre: registrar hora local cuando esté disponible y marcar los datos desconocidos como no registrados.

## Archivos clave

README.md, AI-PROMPT.md, AGENTS.md, docs/AI-CONTEXT.md, docs/DECISIONS.md, docs/LEARNINGS.md, docs/ROADMAP.md, docs/notes/, docs/sessions/, docs/projects/, usb-preparer/, install.sh y ui/powershell/.

## Cierre obligatorio de cada sesión

Actualizar estado y pendientes; registrar decisiones/aprendizajes; actualizar notas permanentes afectadas; crear una nota de sesión; ejecutar pruebas; comprobar enlaces; dejar commit y limitaciones. El siguiente agente debe continuar desde estos archivos, no pedir al usuario que reconstruya la historia.
