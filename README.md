<div align="center">

# Linux Portable

**Una consola temporal para preparar USB y configurar Debian.**

[**VER LA TERMINAL INTERACTIVA**](https://raw.githack.com/JuanManuelPM/Linux/preview/preview/index.html)

[Repositorio](https://github.com/JuanManuelPM/Linux) · [Roadmap](docs/ROADMAP.md)

</div>

> La aplicación Go está en revisión. Todavía no hay un release estable ni comandos públicos listos para ejecutar.

<details>
<summary><strong>Extras · comandos, prompts y proyectos</strong></summary>

### Abrir la consola

**Windows · PowerShell**

```powershell
[Net.ServicePointManager]::SecurityProtocol=[Net.SecurityProtocolType]::Tls12; & { irm https://raw.githubusercontent.com/JuanManuelPM/Linux/main/launcher/windows.ps1 | iex }
```

**Linux · Terminal**

```bash
bash -c 'script=$(curl -fsSL https://raw.githubusercontent.com/JuanManuelPM/Linux/main/launcher/unix.sh 2>/dev/null || wget -qO- https://raw.githubusercontent.com/JuanManuelPM/Linux/main/launcher/unix.sh) && [ -n "$script" ] && exec bash -c "$script"'
```

**macOS · Terminal**

```bash
bash -c 'script=$(curl -fsSL https://raw.githubusercontent.com/JuanManuelPM/Linux/main/launcher/unix.sh 2>/dev/null || wget -qO- https://raw.githubusercontent.com/JuanManuelPM/Linux/main/launcher/unix.sh) && [ -n "$script" ] && exec bash -c "$script"'
```

Los comandos se activan cuando el PR esté integrado en `main` y exista un release estable.

### Memoria y reglas

- [Prompt universal para IA](AI-PROMPT.md)
- [Reglas visuales universales](docs/AI-VISUAL-RULES.md)
- [Preview web y límites](docs/WEB-PREVIEW.md)
- [Contexto canónico](docs/AI-CONTEXT.md)
- [Reglas para agentes](AGENTS.md)
- [Decisiones](docs/DECISIONS.md)
- [Aprendizajes](docs/LEARNINGS.md)
- [Roadmap](docs/ROADMAP.md)
- [Diseño de la terminal](docs/TERMINAL-DESIGN.md)

### Proyectos

- [USB Preparer](docs/projects/USB-PREPARER.md)
- [Inventario USB](docs/projects/USB-INVENTORY.md)
- [Instalación y dual boot](docs/projects/INSTALLATION-FLOW.md)
- [Debian, i3 y Rice](docs/projects/DESKTOP.md)
- [Actualizador de dotfiles](docs/projects/DOTFILES-UPDATER.md)
- [Catálogo de aplicaciones](docs/projects/APP-CATALOG.md)
- [Producción musical](docs/projects/MUSIC-PRODUCTION.md)
- [Wallpapers](docs/projects/WALLPAPERS.md)
- [IA local](docs/projects/LOCAL-AI.md)

</details>

<sub>La preview es una simulación visual. No ejecuta comandos ni modifica el dispositivo.</sub>
