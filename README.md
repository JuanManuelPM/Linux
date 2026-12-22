# Linux Portable

Dos proyectos separados y complementarios, sin dependencias entre sus etapas:

1. **USB Preparer** (`usb-preparer/`): convierte un pendrive en un instalador multiboot Ventoy y guarda dentro la ISO oficial de Debian ya verificada.
2. **Linux Post-Install** (raíz del repositorio): se ejecuta después de instalar Debian y configura i3wm y las herramientas de escritorio.

## Proyecto 1: preparar el pendrive

Documentación: [USB Preparer](usb-preparer/README.md).

Decisión: usar Ventoy en vez de flashear la ISO directamente. Ventoy crea un USB arrancable con una partición de datos normal. La ISO Debian se copia como archivo a `ISO/`, por lo que permanece guardada y se puede volver a arrancar sin descargarla otra vez ni re-flashear el dispositivo.

- Debian Stable se resuelve dinámicamente desde el directorio oficial; no se congela un número de versión.
- Se valida la firma OpenPGP de `SHA512SUMS` y luego el SHA-512 de la ISO.
- El USB conserva la ISO y el manifiesto de verificación.
- La computadora conserva una caché local para preparar otro pendrive sin volver a descargar.
- Instalar Ventoy por primera vez borra el USB. Actualizar Ventoy en un USB que ya lo tiene conserva la partición de datos.
- Windows y Linux son las plataformas objetivo de automatización; macOS queda en modo descarga/verificación + flasheo manual por ahora.

## Proyecto 2: instalar el escritorio después de Debian

1. Instalá Debian 13 normalmente desde el USB.
2. Creá un usuario normal con `sudo`.
3. Abrí una terminal y revisá el instalador.
4. Ejecutá:

```bash
curl -fsSL https://raw.githubusercontent.com/JuanManuelPM/Linux/main/install.sh -o linux-portable-install.sh && less linux-portable-install.sh && bash linux-portable-install.sh
```

Este instalador es Debian 13-only. Instala Xorg, LightDM, i3wm, Rofi, Kitty, Firefox ESR y utilidades. No particiona ni formatea discos.

## Debian Stable y LTS

Debian no ofrece una ISO separada llamada “Debian LTS”. Se instala la versión Stable vigente. A fecha de esta actualización, Debian 13.8 Trixie es Stable y su ciclo de soporte previsto se extiende hasta junio de 2030, incluyendo dos años de LTS al final. El preparador sigue el alias Stable y verifica los metadatos de cada publicación.

## Compatibilidad futura con otras distribuciones

i3wm puede ejecutarse en muchas distribuciones que usen X11, pero los paquetes, dependencias, gestores de sesión y métodos de instalación varían. El proyecto empieza con Debian y deja una arquitectura de providers para agregar otras distros sin mezclar comandos APT con otros gestores.

## Estado

La configuración post-instalación tiene un instalador inicial publicado. USB Preparer tiene arquitectura, política de seguridad y documentación publicadas; la automatización destructiva debe pasar pruebas reales en Windows y Linux antes de etiquetarse como lista para uso general. No se afirma que exista soporte automatizado macOS ni que IA local/RAG esté implementada.

## Dos proyectos separados

### 1. USB Builder
Preparador de pendrives reutilizables: [usb-builder/README.md](usb-builder/README.md). Usa Ventoy para conservar la ISO de Debian como archivo y no descargarla cada vez. Windows y Linux tienen scripts iniciales; macOS aún no está soportado.

### 2. Linux Setup
El instalador de la raíz (`install.sh`) se ejecuta después de instalar Debian. Configura i3 y herramientas del escritorio. No prepara USB ni particiona discos internos.

## Comando de instalación en Debian
```bash
curl -fsSL https://raw.githubusercontent.com/JuanManuelPM/Linux/main/install.sh -o linux-portable-install.sh && less linux-portable-install.sh && bash linux-portable-install.sh
```

## Comando USB Builder
En Windows, descargá el repositorio como ZIP desde GitHub, extraelo y abrí PowerShell como administrador en la carpeta extraída:
```powershell
Set-ExecutionPolicy -Scope Process Bypass
.\\usb-builder\\windows\\Prepare-USB.ps1
```
En Linux:
```bash
sudo ./usb-builder/linux/prepare-usb.sh
```

El USB Builder instala Ventoy y almacena Debian 13.8.0. La verificación SHA-512 detecta corrupción; la validación OpenPGP de SHA512SUMS aún está pendiente. Revisá siempre el script antes de ejecutarlo.
