# Linux Portable

<sub>DEBIAN 13 · i3wm · ROFI · KITTY · FIREFOX ESR</sub>

**Un comando para instalar el sistema. Una configuración versionada para repetirla.**

Linux Portable tiene dos proyectos independientes:

1. **USB Preparer:** prepara un pendrive reutilizable con Ventoy y una ISO oficial de Debian verificada.
2. **Linux Setup:** configura Debian después de la instalación, con i3wm y herramientas de escritorio.

> [!IMPORTANT]
> El perfil predeterminado es el único perfil de escritorio implementado actualmente. Las opciones Polybar, otros temas y combinaciones personalizadas se muestran como ideas de configuración, no como funciones instalables todavía.

## Explorador visual

La [página principal](index.html) ahora usa **capturas reales de r/unixporn**, con enlaces al post original y a los componentes usados por cada autor. No son renders inventados.

<details open>
<summary><strong>01 · i3 retro en ThinkPad</strong></summary>

![i3 retro rice de r/unixporn](https://preview.redd.it/i3-basic-retro-theme-for-an-old-thinkpad-v0-k6zho1moe21g1.png?auto=webp&crop=smart&s=6000f74e330f50d5584deb35da8d0dfdd97cba14&width=1200)

Debian 12 · i3wm · Polybar · Rofi · FiraMono Nerd · qutebrowser · Yazi.

[Publicación original](https://www.reddit.com/r/unixporn/comments/1ow8i5j/i3_basic_retro_theme_for_an_old_thinkpad/)

</details>

<details>
<summary><strong>02 · i3 Nord / Dracula</strong></summary>

![i3 Nord Dracula rice de r/unixporn](https://preview.redd.it/i3-simple-man-rice-one-dark-nord-dracula-mixture-v0-wfu8rnvgi9h71.png?auto=webp&crop=smart&s=5833c0d98ec68746d44738220ad73d1c50a82ef7&width=1200)

i3-gaps · Polybar · Rofi · Alacritty · Picom · Papirus · Dunst · Zsh.

[Publicación original y dotfiles](https://www.reddit.com/r/unixporn/comments/p42g3l/i3_simple_man_rice_one_dark_nord_dracula_mixture/)

</details>

### Cómo leer estos ejemplos

- **i3:** organiza ventanas en contenedores y workspaces. No tiene por defecto los botones clásicos de minimizar/maximizar/cerrar.
- **Polybar:** barra modular con workspaces, reloj, red, audio, batería y otros módulos.
- **Rofi:** launcher, selector de ventanas y menús.
- **Picom:** sombras, transparencia y efectos opcionales en X11.
- **Dotfiles:** configuraciones reales que permiten reproducir el aspecto.

La página tiene toggles anidados para abrir cada categoría y explorar las herramientas. El perfil instalable actual sigue siendo i3bar + i3status, Rofi, Kitty, Picom y Firefox ESR; Polybar se mantiene como alternativa hasta preparar y probar su configuración.

## 01 · Preparar el pendrive

<details open>
<summary><strong>Windows · comando único</strong></summary>

Abrí PowerShell y pegá:

```powershell
[Net.ServicePointManager]::SecurityProtocol=[Net.SecurityProtocolType]::Tls12; irm https://raw.githubusercontent.com/JuanManuelPM/Linux/main/usb-preparer/windows/start.ps1 | iex
```

El programa detecta unidades USB, descarga Debian Stable, verifica la firma OpenPGP y el SHA-512, y prepara Ventoy.

La primera instalación de Ventoy borra el pendrive seleccionado. Revisá modelo, capacidad y número de serie antes de confirmar.

[Documentación del USB Preparer](usb-preparer/README.md)

</details>

<details>
<summary><strong>Linux · comando único</strong></summary>

```bash
bash <(curl -fsSL https://raw.githubusercontent.com/JuanManuelPM/Linux/main/usb-preparer/linux/prepare.sh)
```

[Ver implementación Linux](usb-preparer/linux/prepare.sh)

</details>

<details>
<summary><strong>macOS · estado</strong></summary>

El preparador macOS todavía no está implementado. No ejecutes comandos de flasheo alternativos sin validación.

</details>

## 02 · Instalar Debian y configurar el escritorio

Instalá Debian normalmente desde el pendrive. Después iniciá sesión con tu usuario normal, con permisos sudo, abrí una terminal y ejecutá:

```bash
curl -fsSL https://raw.githubusercontent.com/JuanManuelPM/Linux/main/install.sh -o linux-portable-install.sh && less linux-portable-install.sh && bash linux-portable-install.sh
```

El script comprueba que sea Debian 13, muestra una confirmación antes de instalar paquetes, crea una copia de seguridad de la configuración anterior de i3 y descarga la configuración desde este repositorio.

[Ver install.sh](install.sh) · [Ver configuración i3](config/i3/config)

## 03 · Personalizar por módulos

La página HTML del repositorio también incluye un selector interactivo para probar combinaciones visuales. En el README, los bloques desplegables de abajo sirven como guía rápida. El selector sólo habilita el comando cuando elegís exactamente los componentes que el instalador ya soporta.

La idea es que puedas elegir cada capa sin tener que reemplazar todo el escritorio. Por ahora, el comando anterior instala el perfil predeterminado completo. Esta tabla distingue lo que existe de lo que todavía está en diseño.

<details>
<summary><strong>Paso A · Sistema operativo</strong></summary>

- **Disponible:** Debian 13.
- **Futuro:** perfiles para otras distribuciones, con gestores de paquetes y dependencias propios.

</details>

<details>
<summary><strong>Paso B · Gestor de ventanas</strong></summary>

- **Disponible:** i3wm.
- **Futuro:** comparar i3 con alternativas como bspwm o Sway. Sway es Wayland, por lo que no es un reemplazo binario de i3/X11.

</details>

<details>
<summary><strong>Paso C · Barra de estado</strong></summary>

- **Actual:** i3bar + i3status.
- **Alternativa futura:** Polybar, con más control visual y módulos.

  ![Referencia conceptual de Polybar](docs/images/polybar-concept.svg)
- **Decisión pendiente:** publicar un perfil Polybar completo, probarlo y recién entonces ofrecerlo como comando instalable.

</details>

<details>
<summary><strong>Paso D · Launcher</strong></summary>

- **Actual:** Rofi.
- **Alternativas para evaluar:** j4-dmenu-desktop y Ulauncher. No están incluidas en el instalador actual.

</details>

<details>
<summary><strong>Paso E · Terminal</strong></summary>

- **Actual:** Kitty.
- **Alternativas para evaluar:** Alacritty y foot. foot es principalmente una opción Wayland.

  ![Vista conceptual de Kitty, Rofi y Firefox](docs/images/applications-concept.svg)

</details>

<details>
<summary><strong>Paso F · Navegador</strong></summary>

- **Actual:** Firefox ESR.
- **Alternativas:** Firefox estándar o Chromium, según disponibilidad en Debian y preferencia.

</details>

<details>
<summary><strong>Paso G · Apariencia</strong></summary>

- **Actual:** configuración oscura sencilla, Picom, Feh y fuentes DejaVu/Noto.
- **Futuro:** perfiles de colores, iconos, cursores, wallpapers y temas coordinados.

</details>

## 04 · Perfiles visuales de referencia

Estas publicaciones sirven para comparar estilos reales de i3. Son referencias de terceros, no configuraciones incluidas en este repositorio.

- [i3 minimalista blanco y negro](https://www.reddit.com/r/unixporn/comments/1200h9o) · i3, i3bar, Kitty y Picom.
- [i3 + Polybar + Rofi](https://www.reddit.com/r/unixporn/comments/1dl5jbc) · Ubuntu, Polybar, Rofi, Picom y Kitty.
- [i3 + Polybar + Kitty, estilo oscuro](https://www.reddit.com/r/unixporn/comments/1t13x3q) · Gentoo, Polybar, Rofi y Kitty.
- [Catppuccin i3 + Polybar](https://github.com/VoidKeishi/dotfiles) · dotfiles y capturas del proyecto.

<details>
<summary><strong>¿Qué significa cada parte del rice?</strong></summary>

- **Rice:** conjunto de personalizaciones visuales y funcionales del escritorio.
- **Dotfiles:** archivos de configuración que guardan esas personalizaciones.
- **Launcher:** buscador/menú para abrir aplicaciones.
- **Bar:** barra con espacios de trabajo, reloj y estado del sistema.
- **Compositor:** gestiona transparencias, sombras y efectos de ventanas.
- **Terminal:** emulador de terminal, independiente del shell.

</details>

## 05 · Seguridad y límites

- La ISO se verifica mediante firma OpenPGP del manifiesto oficial y SHA-512.
- Ventoy se verifica con el checksum publicado por su proyecto.
- El USB Preparer modifica el pendrive elegido, no instala Debian en discos internos.
- Linux Setup instala paquetes y archivos de configuración; no particiona ni formatea discos.
- El instalador de escritorio todavía no ofrece selección modular real por argumentos.
- Las pruebas de escritura y arranque deben realizarse en hardware físico antes de considerar certificada una versión.

## Estado del proyecto

| Componente | Estado |
|---|---|
| USB Preparer Windows | Implementado; falta validación física |
| USB Preparer Linux | Implementado; falta validación física |
| Debian 13 como objetivo | Implementado |
| Linux Setup i3 predeterminado | Implementado; falta validar en máquina real |
| Rofi / Kitty / Firefox ESR | Incluidos |
| Polybar | No incluido todavía |
| Perfiles modulares por CLI | Pendiente |
| macOS USB Preparer | Pendiente |
| IA local / RAG | Proyecto separado, pendiente |

**Repositorio:** [JuanManuelPM/Linux](https://github.com/JuanManuelPM/Linux)
