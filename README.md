# Linux Portable

<sub>DEBIAN 13 · USB PREPARER · i3 DESKTOP · LOCAL AI (PLANNED)</sub>

**Prepará un USB, instalá Debian y configurá tu escritorio.**

[![CI](https://github.com/JuanManuelPM/Linux/actions/workflows/ci.yml/badge.svg)](https://github.com/JuanManuelPM/Linux/actions/workflows/ci.yml)

## 1. Preparar el pendrive

Elegí el sistema operativo de la computadora desde la que vas a preparar el USB.

<details open>
<summary><strong>Windows 10 / 11</strong></summary>

Abrí PowerShell y pegá este único comando:

```powershell
[Net.ServicePointManager]::SecurityProtocol=[Net.SecurityProtocolType]::Tls12; irm https://raw.githubusercontent.com/JuanManuelPM/Linux/main/usb-preparer/windows/start.ps1 | iex
```

El preparador solicita permisos de administrador cuando los necesita, verifica Debian y Ventoy, muestra los discos y pide confirmar el pendrive por número de serie.

</details>

<details>
<summary><strong>Linux</strong></summary>

Abrí una terminal y pegá:

```bash
bash <(curl -fsSL https://raw.githubusercontent.com/JuanManuelPM/Linux/main/usb-preparer/linux/prepare.sh)
```

Compatible con flujos de dependencias APT, DNF, Pacman y Zypper.

</details>

<details>
<summary><strong>macOS</strong></summary>

El flasheo automatizado desde macOS todavía no está implementado. No ejecutes el script de Linux en macOS.

</details>

> **Importante:** la primera instalación de Ventoy borra el pendrive seleccionado. Revisá modelo, capacidad y serial. El preparador actual no instala Debian ni modifica discos internos.

## 2. Instalar Debian

Arrancá la PC desde el USB y realizá la instalación normal de Debian. El proyecto todavía no automatiza el particionado ni la instalación en discos internos.

## 3. Configurar Debian

En Debian 13, abrí una terminal con tu usuario normal y permisos sudo:

```bash
curl -fsSL https://raw.githubusercontent.com/JuanManuelPM/Linux/main/install.sh -o linux-portable-install.sh && less linux-portable-install.sh && bash linux-portable-install.sh
```

Instala el perfil inicial i3 y herramientas de escritorio. No formatea discos ni instala modelos de IA.

---

<details>
<summary><strong>Extras · proyectos, notas, personalización y próximos pasos</strong></summary>

- [Código de la página interactiva (requiere activar Pages)](index.html) · [Cómo publicarla](docs/PUBLISHING.md)
- [Prompt corto para iniciar otro chat con una IA](AI-PROMPT.md)
- [Contexto completo y memoria canónica](docs/AI-CONTEXT.md)
- [Decisiones del proyecto](docs/DECISIONS.md)
- [Errores y aprendizajes que no se deben repetir](docs/LEARNINGS.md)
- [Roadmap y pendientes](docs/ROADMAP.md)
- [Diseño de la terminal](docs/TERMINAL-DESIGN.md)
- [USB Preparer](docs/projects/USB-PREPARER.md)
- [Linux Setup y perfiles de escritorio](docs/projects/DESKTOP.md)
- [IA local autónoma y segura](docs/projects/LOCAL-AI.md)
- [Arquitectura y seguridad del USB](usb-preparer/ARCHITECTURE.md) · [modelo de seguridad](usb-preparer/SAFETY-MODEL.md)

### Estado real

| Módulo | Estado |
|---|---|
| USB Windows | Implementado; falta prueba física |
| USB Linux | Implementado; falta prueba física |
| USB macOS | No implementado |
| Debian 13 + i3 base | Implementado; falta prueba en hardware |
| Terminal universal con menú | Pendiente |
| Actualizador declarativo de dotfiles | Pendiente |
| Presets visuales editables | Pendiente |
| IA local / RAG | Planificación |
| Ubuntu / Fedora / Arch | Futuro |

**Regla para cualquier IA:** antes de modificar el repositorio, leer [AGENTS.md](AGENTS.md) y [docs/AI-CONTEXT.md](docs/AI-CONTEXT.md). La memoria vive en GitHub, no en el chat.

</details>

---

[Repositorio JuanManuelPM/Linux](https://github.com/JuanManuelPM/Linux)
