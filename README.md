# Linux Portable

Configuración reproducible para una instalación normal de **Debian 13 (Trixie)** con i3wm. El instalador no reemplaza la ISO ni particiona discos: se ejecuta después de instalar Debian.

## Instalación recomendada

1. Descargá la ISO oficial de Debian 13 y verificá su SHA-512.
2. Flasheala con Rufus (Windows) o balenaEtcher.
3. Instalá Debian normalmente. Para una instalación liviana, elegí **Xfce** o ninguna interfaz gráfica; el instalador agrega i3 y sus herramientas. No marques tareas de escritorio adicionales si querés mantenerlo mínimo.
4. Creá tu usuario normal y asegurate de que pueda usar `sudo`.
5. Abrí Firefox y visitá este repositorio.
6. Revisá el instalador y ejecutá:

```bash
curl -fsSL https://raw.githubusercontent.com/JuanManuelPM/Linux/main/install.sh -o linux-portable-install.sh && less linux-portable-install.sh && bash linux-portable-install.sh
```

El comando descarga el script, permite revisarlo y después lo ejecuta. No borra discos ni particiones.

## Qué instala

- i3wm, i3status, Rofi, Picom y utilidades gráficas.
- Firefox ESR, terminal Kitty, Thunar y herramientas habituales.
- Audio PipeWire, control de volumen, Bluetooth y NetworkManager (paquetes).
- Configuración inicial de i3, con copia de seguridad de la configuración anterior.

## Seguridad y límites

- No uses una ISO modificada de terceros.
- La verificación de la ISO está explicada en [docs/INSTALL.md](docs/INSTALL.md).
- No ejecutes scripts remotos a ciegas: descargá, inspeccioná y ejecutá.
- La primera versión no configura Tor/VPN, no cifra automáticamente el disco y no instala modelos de IA.
- El catálogo de IA es una especificación inicial, no un agente local terminado.
- No se ha validado todavía en hardware físico ni en una matriz de máquinas virtuales.

Documentación: [instalación](docs/INSTALL.md), [seguridad](docs/SECURITY.md), [estado y pruebas](docs/TESTING.md).
