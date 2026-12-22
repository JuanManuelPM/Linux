# Linux Portable

<sub>UN SOLO PUNTO DE ENTRADA · TERMINAL · NOTAS VIVAS</sub>

---

<details>
<summary><strong>01 · COMANDO PARA DESCARGAR LA APLICACIÓN DE TERMINAL</strong><br><sub>Un único punto de entrada · Windows / Linux / Android cuando esté implementado</sub></summary>

> **EN DESARROLLO · TODAVÍA NO DISPONIBLE**
>
> El Launcher universal todavía no tiene un comando de descarga funcional. No voy a poner un comando inventado ni a disfrazar el instalador USB como si fuera la aplicación completa.

**Así va a verse el bloque copiable cuando exista:**

```bash
# COMANDO UNIVERSAL PENDIENTE · NO EJECUTAR
```

El bloque usa el formato de código de GitHub y mantiene la misma experiencia de copiar que el prompt. Por ahora contiene solo un comentario, no un comando ejecutable.

</details>

<br>

<details>
<summary><strong>02 · PROMPT PARA CONTINUAR Y MEJORAR LAS NOTAS</strong><br><sub>Copialo al abrir un chat nuevo para recuperar el contexto del repositorio</sub></summary>

Usá el prompt universal completo. Le exige a cada IA leer el repositorio vivo, revisar el historial, separar hechos de propuestas y registrar el trabajo al cerrar el chat.

```text
Vas a continuar el trabajo en JuanManuelPM/Linux.

LECTURA OBLIGATORIA ANTES DE OPINAR O CAMBIAR:
1. https://raw.githubusercontent.com/JuanManuelPM/Linux/main/AGENTS.md
2. https://raw.githubusercontent.com/JuanManuelPM/Linux/main/docs/AI-CONTEXT.md
3. https://raw.githubusercontent.com/JuanManuelPM/Linux/main/AI-PROMPT.md
4. https://raw.githubusercontent.com/JuanManuelPM/Linux/main/docs/DECISIONS.md
5. https://raw.githubusercontent.com/JuanManuelPM/Linux/main/docs/LEARNINGS.md
6. https://raw.githubusercontent.com/JuanManuelPM/Linux/main/docs/ROADMAP.md
7. https://raw.githubusercontent.com/JuanManuelPM/Linux/main/docs/sessions/README.md
8. La nota permanente y la nota de sesión más recientes del área afectada.

Inspeccioná el código real y el historial reciente. Revalidá la rama y el commit actual. No confíes en recuerdos, resúmenes de chat ni documentación vieja si contradicen el estado real.

MEMORIA EN DOS CAPAS
A. HISTORIAL
- Cada chat que trabaje sobre este repositorio agrega una nota nueva en docs/sessions/, incluso si no modifica código.
- Usá fecha y hora local America/Argentina/Buenos_Aires.
- No sobrescribas sesiones anteriores.
- Registrá objetivo, cambios, decisiones, evidencia, pruebas no ejecutadas, pendientes, riesgos y commit.

B. NOTAS PERMANENTES
- Guardá conocimiento reutilizable en docs/notes/ o en la nota canónica del proyecto.
- Separá las notas por tema: Terminal, Debian, i3/Rice, USB, IA local y otros temas reales.
- No mezcles cronología con conocimiento técnico.
- Actualizá la nota temática cuando cambie una decisión o aparezca información reutilizable.

REGLAS
- Seguí AGENTS.md.
- Usá solo los estados IMPLEMENTADO, PROBADO, PENDIENTE, INVESTIGACIÓN o DESCARTADO.
- Separá hechos, decisiones, hipótesis y propuestas.
- Inspeccioná antes de cambiar; no dupliques funciones ni documentación.
- Priorizá cambios mínimos, seguros, reversibles y verificables.
- No inventes comandos, librerías, soporte, resultados, horarios ni compatibilidad.
- No presentes una idea, wireframe o referencia visual como función implementada.
- No ejecutes operaciones destructivas ni modifiques discos/dotfiles sin las confirmaciones y protecciones definidas.
- Ejecutá las pruebas disponibles. Si no se ejecutaron, escribí NO PROBADO.
- Actualizá en el mismo cambio la memoria central, las notas temáticas afectadas y el registro de sesión.
- Al cerrar, dejá un commit y un resumen con SHA, cambios, pruebas reales y pendientes.

La memoria durable vive en GitHub. No me hagas reconstruir el contexto manualmente.
```

- [Prompt universal completo](AI-PROMPT.md)
- [Reglas para agentes](AGENTS.md)

</details>

<br>

<details>
<summary><strong>03 · NOTAS</strong><br><sub>Historial cronológico + conocimiento permanente, organizados por tema</sub></summary>

<details>
<summary><strong>01 · Historial de sesiones</strong><br><sub>Qué hizo cada chat, cuándo, por qué y qué quedó pendiente</sub></summary>

Cada chat que trabaje sobre este repositorio deja su propio registro. El historial es cronológico: se agrega una nota nueva y no se reescriben las anteriores.

- [Índice del historial](docs/sessions/README.md)
- [Carpeta de sesiones](docs/sessions/)

</details>

<br>

<details>
<summary><strong>02 · Terminal y Launcher</strong><br><sub>Interfaz, tecnologías, arquitectura y comandos</sub></summary>

- [Nota permanente de Terminal](docs/notes/TERMINAL.md)
- [Diseño detallado del Launcher](docs/TERMINAL-DESIGN.md)

Estado: existe un prototipo de presentación en PowerShell. El menú universal y su comando de descarga siguen pendientes.

</details>

<br>

<details>
<summary><strong>03 · Debian y Linux Setup</strong><br><sub>Distribución base, instalación, paquetes y seguridad</sub></summary>

- [Nota permanente de Debian](docs/notes/DEBIAN.md)
- [Proyecto Linux Setup y desktop](docs/projects/DESKTOP.md)

Debian 13 es el objetivo actual del instalador. El script configura un perfil inicial; todavía no es un actualizador declarativo de dotfiles.

</details>

<br>

<details>
<summary><strong>04 · i3 / RICE · EXPLORADOR DE COMPONENTES</strong><br><sub>Perfil actual, capturas, GIFs y alternativas de cada parte</sub></summary>

**Dirección visual:** escritorio oscuro, sobrio y minimalista. La idea previa de estilo **Black Mesa** queda como referencia estética, con fondos simples y sin estética anime/otaku. No se presenta como un tema terminado: faltan assets propios y pruebas en hardware.

**Cómo leer esta sección**
- **SELECCIÓN ACTUAL:** componente incluido en el perfil del repositorio.
- **PAQUETE INSTALADO:** está en el instalador, pero no necesariamente activo/configurado.
- **REFERENCIA EXTERNA:** captura o GIF de otro autor, enlazado a su fuente.
- **ALTERNATIVAS:** opciones para evaluar; no significa que estén instaladas.
- **CAPTURA PROPIA PENDIENTE:** todavía no existe una captura del perfil Linux Portable ejecutándose en hardware.

### Galería de escritorios completos

<details>
<summary><strong>01 · Retro / ThinkPad</strong><br><sub>Referencia real de i3 · Polybar · Rofi</sub></summary>

![Escritorio i3 retro en ThinkPad](https://preview.redd.it/i3-basic-retro-theme-for-an-old-thinkpad-v0-k6zho1moe21g1.png?auto=webp&crop=smart&s=6000f74e330f50d5584deb35da8d0dfdd97cba14&width=1600)

Debian 12 · i3wm · Polybar · Rofi · FiraMono Nerd · qutebrowser · Yazi.

[Ver publicación original y autor](https://www.reddit.com/r/unixporn/comments/1ow8i5j/i3_basic_retro_theme_for_an_old_thinkpad/)

</details>

<br>

<details>
<summary><strong>02 · Nord / Dracula</strong><br><sub>Referencia real de i3 · Polybar · Alacritty</sub></summary>

![Escritorio i3 Nord Dracula](https://preview.redd.it/i3-simple-man-rice-one-dark-nord-dracula-mixture-v0-wfu8rnvgi9h71.png?auto=webp&crop=smart&s=5833c0d98ec68746d44738220ad73d1c50a82ef7&width=1600)

i3-gaps · Polybar · Rofi · Alacritty · Picom · Papirus · Dunst · Zsh.

[Ver publicación original y autor](https://www.reddit.com/r/unixporn/comments/p42g3l/i3_simple_man_rice_one_dark_nord_dracula_mixture/)

</details>

<br>

### Componentes del perfil

<details>
<summary><strong>01 · Sistema gráfico y gestor de ventanas</strong><br><sub>Debian 13 · Xorg · LightDM · i3wm</sub></summary>

**SELECCIÓN ACTUAL**

- Sistema: Debian 13 (Trixie).
- Servidor gráfico: Xorg.
- Display manager: LightDM + lightdm-gtk-greeter.
- Window manager: i3wm.
- Configuración: [config/i3/config](config/i3/config).

i3 organiza las ventanas en mosaicos, contenedores y workspaces. No es un escritorio tradicional con botones de minimizar/maximizar/cerrar.

<details>
<summary><strong>Alternativas</strong><br><sub>Otras formas de organizar ventanas</sub></summary>

- **Sway:** alternativa Wayland inspirada en i3. No es un reemplazo directo de X11.
- **bspwm:** alternativa X11 con un modelo de configuración diferente.

Estado: INVESTIGACIÓN. No forman parte del instalador actual.

</details>

[Documentación oficial de i3](https://i3wm.org/docs/userguide.html)

</details>

<br>

<details>
<summary><strong>02 · Barra de estado</strong><br><sub>i3bar + i3status · posición superior · paleta oscura</sub></summary>

**SELECCIÓN ACTUAL**

i3bar + i3status es la barra configurada por el perfil actual. En el archivo de i3 aparece arriba (<code>position top</code>) y usa estos colores:

```text
background  #171717
statusline  #eeeeee
separator   #666666
```

**Referencia visual de i3bar:** captura real de otro escritorio i3. No es una captura de nuestro perfil.

![Referencia externa de i3 con barra de estado minimalista](https://jotalea.com.ar/misc/i3/i3-0.png)

[Fuente de la captura](https://jotalea.com.ar/misc/i3/) · [Documentación de i3bar](https://i3wm.org/i3bar/) · [Documentación de i3status](https://i3wm.org/i3status/)

**CAPTURA PROPIA PENDIENTE:** falta ejecutar el perfil en Debian y fotografiar la barra exacta del proyecto.

<details>
<summary><strong>Alternativas</strong><br><sub>Más módulos, personalización y estilos</sub></summary>

**Polybar · alternativa investigada**

![Ejemplo de escritorio con Polybar](https://polybar.github.io/assets/img/example-3.png)

Vista animada de módulos y barras de un paquete de temas comunitario:

![GIF de módulos Polybar](https://raw.githubusercontent.com/adi1090x/files/master/polybar-themes/previews/bitmap/blocks/modules.gif)

- [Proyecto Polybar](https://github.com/polybar/polybar)
- [Colección de temas y previews GIF](https://github.com/adi1090x/polybar-themes)

**i3blocks · alternativa para investigar**

Genera bloques de estado mediante scripts y puede trabajar con i3bar. Todavía no está seleccionado ni configurado en este proyecto.

- [Proyecto i3blocks](https://github.com/vivien/i3blocks)

</details>

</details>

<br>

<details>
<summary><strong>03 · Launcher de aplicaciones</strong><br><sub>Rofi · abrir aplicaciones, buscar y cambiar ventanas</sub></summary>

**SELECCIÓN ACTUAL**

Rofi está instalado y se abre con <code>Mod + D</code> (<code>rofi -show drun</code>). La configuración de atajos está en [config/i3/config](config/i3/config).

- [Proyecto Rofi](https://github.com/davatorium/rofi)
- [Colección de temas Rofi](https://github.com/newmanls/rofi-themes-collection)

**CAPTURA PROPIA PENDIENTE:** todavía no hay screenshot del tema exacto que va a usar Linux Portable.

<details>
<summary><strong>Alternativas</strong><br><sub>Otros launchers</sub></summary>

- **j4-dmenu-desktop:** lanzador sencillo basado en dmenu.
- **Ulauncher:** lanzador gráfico extensible.

Estado: INVESTIGACIÓN. Ninguno reemplaza a Rofi en el instalador actual.

</details>

</details>

<br>

<details>
<summary><strong>04 · Terminal</strong><br><sub>Kitty · terminal principal del perfil</sub></summary>

**SELECCIÓN ACTUAL**

Kitty está instalado y es la terminal del atajo <code>Mod + Enter</code>.

- [Sitio oficial de Kitty](https://sw.kovidgoyal.net/kitty/)
- [Configuración de i3](config/i3/config)

<details>
<summary><strong>Alternativas</strong><br><sub>Emuladores de terminal</sub></summary>

- **Alacritty:** alternativa minimalista y acelerada por GPU.
- **foot:** terminal ligera orientada a Wayland; no es la opción directa para el perfil X11 actual.

Estado: INVESTIGACIÓN. Kitty sigue siendo la selección.

</details>

</details>

<br>

<details>
<summary><strong>05 · Compositor</strong><br><sub>Picom · sombras, transparencia y efectos X11</sub></summary>

**PAQUETE INSTALADO**

Picom forma parte de los paquetes de Linux Setup. La configuración actual de i3 no contiene una línea de inicio explícita para Picom, así que no afirmamos que esté arrancando automáticamente.

- [Proyecto Picom](https://github.com/yshui/picom)
- [Instalador](install.sh)

<details>
<summary><strong>Alternativas</strong><br><sub>Estado de evaluación</sub></summary>

No hay un reemplazo seleccionado. Mantener Picom hasta probar el perfil y medir si hace falta cambiarlo.

</details>

</details>

<br>

<details>
<summary><strong>06 · Notificaciones</strong><br><sub>Dunst · notificaciones de escritorio</sub></summary>

**PAQUETE INSTALADO**

Dunst está incluido en los paquetes del instalador. Todavía no hay una configuración visual propia versionada.

- [Proyecto Dunst](https://github.com/dunst-project/dunst)

<details>
<summary><strong>Alternativas</strong><br><sub>Estado de evaluación</sub></summary>

No hay una alternativa seleccionada ni configurada. Primero definir y probar el estilo de notificaciones.

</details>

</details>

<br>

<details>
<summary><strong>07 · Fondo de pantalla</strong><br><sub>Feh instalado · wallpaper propio pendiente</sub></summary>

**PAQUETE INSTALADO**

Feh está instalado, pero el archivo de configuración actual no define un wallpaper ni incluye una colección versionada.

La dirección visual acordada es simple, sobria y no anime/otaku. La referencia Black Mesa es una inspiración, no un tema ya implementado.

<details>
<summary><strong>Alternativas</strong><br><sub>Gestión y selección de fondos</sub></summary>

La herramienta y la colección de fondos todavía necesitan revisión. No hay una segunda opción seleccionada.

</details>

</details>

<br>

<details>
<summary><strong>08 · Explorador de archivos</strong><br><sub>Thunar · gestor de archivos</sub></summary>

**PAQUETE INSTALADO**

Thunar forma parte del instalador y se abre con <code>Mod + E</code>.

- [Proyecto Thunar](https://docs.xfce.org/xfce/thunar/start)

<details>
<summary><strong>Alternativas</strong><br><sub>Estado de evaluación</sub></summary>

PCManFM puede evaluarse como alternativa ligera. No está seleccionado ni instalado por este perfil.

</details>

</details>

<br>

<details>
<summary><strong>09 · Navegador</strong><br><sub>Firefox ESR · navegador del perfil</sub></summary>

**SELECCIÓN ACTUAL**

Firefox ESR está incluido en el instalador y se abre con <code>Mod + W</code>.

<details>
<summary><strong>Alternativas</strong><br><sub>Otros navegadores</sub></summary>

- Firefox estándar.
- Chromium.

Estado: INVESTIGACIÓN. Firefox ESR sigue siendo la selección del instalador.

</details>

</details>

<br>

<details>
<summary><strong>10 · Audio, red y Bluetooth</strong><br><sub>PipeWire · WirePlumber · NetworkManager · Blueman</sub></summary>

**PAQUETES INSTALADOS**

- Audio: PipeWire, WirePlumber y pavucontrol.
- Red: NetworkManager + NetworkManager GNOME.
- Bluetooth: Blueman.
- Atajos: controles de volumen con <code>pactl</code>.

**NO PROBADO EN HARDWARE:** salida de audio, micrófono, Bluetooth, suspensión y reconexión.

<details>
<summary><strong>Alternativas</strong><br><sub>Estado de evaluación</sub></summary>

No se seleccionó otro stack de audio o red. Mantener los paquetes actuales hasta validar el funcionamiento real.

</details>

</details>

<br>

<details>
<summary><strong>11 · Fuentes, iconos y apariencia</strong><br><sub>DejaVu · Noto · Font Awesome</sub></summary>

**PAQUETES INSTALADOS**

El instalador incluye DejaVu, Noto Core, Noto Emoji y Font Awesome.

<details>
<summary><strong>Alternativas</strong><br><sub>Opciones visuales para evaluar</sub></summary>

- **Nerd Fonts / FiraMono Nerd:** referencias para glifos e iconos en terminal.
- **Papirus:** paquete de iconos usado en una de las referencias de rice.

No están instalados por el perfil actual. Hay que elegir versiones y comprobar cobertura de glifos antes de adoptarlos.

</details>

</details>

<br>

<details>
<summary><strong>12 · Shell y prompt</strong><br><sub>Bash · Zsh · Starship</sub></summary>

La shell y el emulador de terminal son piezas distintas. Kitty es la terminal; Linux Setup no cambia la shell de inicio de sesión del usuario. Los scripts del proyecto están escritos en Bash.

<details>
<summary><strong>Alternativas</strong><br><sub>Personalización del prompt</sub></summary>

- **Zsh:** shell alternativa.
- **Starship:** prompt configurable que puede funcionar con distintas shells.

No forman parte de la selección instalada actual.

</details>

</details>

<br>

<details>
<summary><strong>13 · Utilidades</strong><br><sub>Capturas, diagnóstico y herramientas de trabajo</sub></summary>

**PAQUETES INCLUIDOS POR EL INSTALADOR:** Flameshot, Fastfetch, Btop, Htop, FZF, ripgrep, fd-find, jq, Git y herramientas de red/sistema.

- [Instalador y lista completa de paquetes](install.sh)
- [Doctor / diagnóstico](scripts/doctor.sh)

<details>
<summary><strong>Alternativas</strong><br><sub>Herramientas adicionales</sub></summary>

No hay reemplazos seleccionados. Las herramientas adicionales se agregan solo si resuelven una necesidad concreta y tienen configuración/mantenimiento definidos.

</details>

</details>

<br>

**Notas permanentes y evidencia técnica**
- [Nota completa de i3 / Rice](docs/notes/I3-RICE.md)
- [Especificación de Linux Setup](docs/projects/DESKTOP.md)
- [Configuración i3 actual](config/i3/config)
- [Instalador actual](install.sh)
- [Convención visual y sintaxis de notas](docs/notes/README-STYLE.md)

</details>

<br>

<details>
<summary><strong>05 · USB Preparer</strong><br><sub>Ventoy, ISO Debian y seguridad de discos</sub></summary>

- [Nota del proyecto USB Preparer](docs/projects/USB-PREPARER.md)
- [Guía técnica](usb-preparer/README.md)
- [Modelo de seguridad](usb-preparer/SAFETY-MODEL.md)

Es un módulo independiente. Preparar el pendrive no instala Debian en el disco interno.

</details>

<br>

<details>
<summary><strong>06 · IA local</strong><br><sub>Modelos, RAG, memoria y ejecución segura</sub></summary>

- [Nota del proyecto IA local](docs/projects/LOCAL-AI.md)

Estado: planificación. No existe todavía un agente local instalable.

</details>

<br>

<details>
<summary><strong>07 · Decisiones, aprendizajes y roadmap</strong><br><sub>Reglas compartidas y trabajo pendiente</sub></summary>

- [Contexto canónico](docs/AI-CONTEXT.md)
- [Decisiones](docs/DECISIONS.md)
- [Aprendizajes](docs/LEARNINGS.md)
- [Roadmap](docs/ROADMAP.md)
- [Índice de notas permanentes](docs/notes/README.md)

</details>

</details>

---

[Repositorio en GitHub](https://github.com/JuanManuelPM/Linux)
