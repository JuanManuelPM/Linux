<div align="center">
  <img src="docs/images/terminal-preview.svg" alt="Vista previa conceptual de Linux Portable" width="900">
  <h1>Linux Portable</h1>
  <p><strong>Un comando. Una consola temporal. Sin instalar una aplicación permanente.</strong></p>
  <p>Elegí tu sistema, copiá el comando y abrí el menú.</p>
</div>

## Abrir Linux Portable

<details open>
<summary><strong>Windows 10 / 11</strong></summary>

Abrí PowerShell y pegá:

```powershell
[Net.ServicePointManager]::SecurityProtocol=[Net.SecurityProtocolType]::Tls12; & { irm https://raw.githubusercontent.com/JuanManuelPM/Linux/main/launcher/windows.ps1 | iex }
```
</details>

<details>
<summary><strong>Linux</strong></summary>

Abrí una terminal y pegá:

```bash
bash -c 'script=$(curl -fsSL https://raw.githubusercontent.com/JuanManuelPM/Linux/main/launcher/unix.sh 2>/dev/null || wget -qO- https://raw.githubusercontent.com/JuanManuelPM/Linux/main/launcher/unix.sh) && [ -n "$script" ] && exec bash -c "$script"'
```
</details>

<details>
<summary><strong>macOS</strong></summary>

Abrí Terminal y pegá:

```bash
bash -c 'script=$(curl -fsSL https://raw.githubusercontent.com/JuanManuelPM/Linux/main/launcher/unix.sh 2>/dev/null || wget -qO- https://raw.githubusercontent.com/JuanManuelPM/Linux/main/launcher/unix.sh) && [ -n "$script" ] && exec bash -c "$script"'
```

La aplicación funciona en macOS; preparar pendrives desde macOS todavía no está soportado.
</details>

<sub>La aplicación se descarga desde GitHub Releases, verifica SHA-256 y se ejecuta desde una carpeta temporal. Al cerrarla, esa carpeta se elimina; si el proceso se fuerza a cerrar, el siguiente inicio limpia únicamente sus temporales abandonados. Requiere Internet. Si todavía no existe una release estable, el comando no podrá descargar el binario.</sub>

---

<details>
<summary><strong>Extras · prompts, proyectos, referencias y notas</strong></summary>

<details>
<summary><strong>Prompt para continuar con cualquier IA</strong></summary>

Copiá este prompt al iniciar un chat nuevo. La IA debe leer la memoria canónica y las reglas antes de proponer cambios.

```text
Vas a mantener y desarrollar JuanManuelPM/Linux.

Antes de responder o modificar algo, leé obligatoriamente:
https://raw.githubusercontent.com/JuanManuelPM/Linux/main/AGENTS.md
https://raw.githubusercontent.com/JuanManuelPM/Linux/main/docs/AI-CONTEXT.md

Después leé DECISIONS.md, LEARNINGS.md, ROADMAP.md y la nota del proyecto afectado. Inspeccioná el código y el historial reales. No confíes en recuerdos del chat ni en README antiguos.

Reglas:
- Diferenciá implementado, probado, pendiente y descartado.
- No dupliques implementaciones ni cambies la arquitectura por comodidad.
- No habilites opciones que no tengan código y pruebas.
- Priorizá seguridad, minimalismo, reversibilidad y compatibilidad.
- No ejecutes acciones destructivas ni borres datos sin confirmación específica.
- Antes de modificar archivos del usuario, mostrales el plan/diff y hacé backup.
- Escribí pruebas antes del código nuevo y verificá los resultados.
- Actualizá contexto, decisiones, aprendizajes y roadmap junto con cada cambio.
- No declares éxito si no ejecutaste la verificación.
- No mezcles este proyecto con otros repositorios o proyectos personales.
- Trabajá en una rama y prepará un PR; no hagas merge ni publiques un release sin autorización explícita.

Si mi pedido contradice una decisión documentada, explicá el conflicto, proponé la alternativa más segura y registrá el resultado. No me pidas repetir información que ya esté en los archivos. Si no podés acceder al repositorio o a esos archivos, decilo explícitamente y pedí el contenido; nunca finjas haberlo leído ni reconstruyas el proyecto de memoria.
```

[Prompt completo y mantenible](AI-PROMPT.md)
</details>

<details>
<summary><strong>Qué hace la aplicación hoy</strong></summary>

- **Preparar un pendrive:** reutiliza USB Preparer en Windows y Linux. La primera instalación de Ventoy borra el USB seleccionado y exige confirmación por serial.
- **Guía de instalación:** explica cómo arrancar desde el USB e instalar Debian. El particionado/dual boot automático todavía no existe.
- **Configurar este Debian:** aparece únicamente en Debian 13 y reutiliza Linux Setup.
- **Buscar actualizaciones:** consulta GitHub Releases, verifica SHA-256 y abre la versión nueva.
- **Notas y proyectos:** abre este repositorio.

La app no se instala en el sistema. La caché verificada de la ISO Debian sí se conserva intencionalmente para evitar volver a descargar varios gigabytes. La acción USB puede instalar Gpg4win en Windows si falta GnuPG y dependencias del sistema en Linux; esas dependencias sí permanecen.
</details>

<details>
<summary><strong>Proyectos y pendientes</strong></summary>

- [Contexto canónico para humanos e IA](docs/AI-CONTEXT.md)
- [Roadmap](docs/ROADMAP.md)
- [Decisiones](docs/DECISIONS.md)
- [Aprendizajes y errores que no se deben repetir](docs/LEARNINGS.md)
- [Terminal Launcher](docs/TERMINAL-DESIGN.md)
- [USB Preparer](docs/projects/USB-PREPARER.md)
- [Debian, i3 y perfiles visuales](docs/projects/DESKTOP.md)
- [IA local autónoma y segura](docs/projects/LOCAL-AI.md)
- [Inventario visual de USB](docs/projects/USB-INVENTORY.md)
- [Flujo de instalación y dual boot](docs/projects/INSTALLATION-FLOW.md)
- [Actualizador seguro de dotfiles](docs/projects/DOTFILES-UPDATER.md)
- [Catálogo de aplicaciones](docs/projects/APP-CATALOG.md)
- [Pack de producción musical](docs/projects/MUSIC-PRODUCTION.md)
- [Colección de wallpapers](docs/projects/WALLPAPERS.md)
- [Pruebas y estado real](docs/TESTING.md)

Pendientes principales: explorador de USB con nombres de archivos, instalador guiado con dual boot seguro, actualizador declarativo de dotfiles, perfiles Balanced/Ultra-light/Familiar, packs de producción musical, Obsidian y LLM locales con RAG. Ninguno se presenta como función disponible hasta implementarlo y probarlo.
</details>

<details>
<summary><strong>Referencias visuales</strong></summary>

- [Fastfetch](https://github.com/fastfetch-cli/fastfetch): identidad y resumen del sistema en terminal.
- [donut.c](https://github.com/arkorty/donut.c): referencia para el toroide 3D ASCII.
- [Bubble Tea](https://github.com/charmbracelet/bubbletea): motor de interfaz TUI.
- [Lip Gloss](https://github.com/charmbracelet/lipgloss): composición, bordes y color.
- [Awesome README examples](https://github.com/agnezi/awesome-readme-examples): ideas visuales para documentación.

La imagen de arriba es una vista previa conceptual del diseño, no una captura de una ejecución real.
</details>

<details>
<summary><strong>Seguridad y límites</strong></summary>

- Los lanzadores descargan binarios HTTPS y verifican su SHA-256 antes de ejecutarlos.
- Los checksums detectan corrupción, pero no protegen contra un repositorio o una cuenta de GitHub comprometidos.
- No hay telemetría.
- No se elevan permisos al abrir el menú.
- El preparador solicita permisos solo cuando necesita escribir el USB.
- El menú no particiona, formatea ni borra discos internos.
- El modo dual boot automático y el borrado total no están implementados.

[Modelo de seguridad USB](usb-preparer/SAFETY-MODEL.md) · [Política de seguridad](docs/SECURITY.md)
</details>

</details>

<div align="center">
  <sub>Hecho para ser simple de ejecutar y fácil de mantener.</sub>
</div>
