# USB Preparer (proyecto separado)

Este subproyecto prepara un pendrive multiboot con **Ventoy + Debian Stable DVD-1**. El proyecto de escritorio está en la raíz del repositorio y se ejecuta después de instalar Debian.

## Decisiones definitivas

- Debian-only inicialmente; providers separados permiten agregar otras distribuciones después.
- Ventoy se instala una sola vez en el pendrive.
- La ISO oficial se descarga una vez, se verifica criptográficamente y queda como archivo en la partición de datos de Ventoy, dentro de `ISO/`.
- La caché local evita volver a descargar el ISO al preparar otro USB desde la misma computadora.
- Si el pendrive ya tiene Ventoy, se actualiza sin reinstalar/limpiar la partición de datos. Si no tiene Ventoy, la instalación inicial es destructiva y exige confirmación por serial.
- La firma OpenPGP de `SHA512SUMS` se verifica antes de confiar en el SHA-512 de la ISO.
- El script valida también el paquete de Ventoy contra el `sha256.txt` publicado en su release oficial.
- El destino nunca se elige automáticamente. Se muestran los discos detectados y se exige confirmación exacta.

## Comandos

**Windows 10/11 x64:** no instales nada manualmente. Abrí PowerShell y pegá esta única línea. El lanzador descarga el script desde este repositorio y lo ejecuta con la política de ejecución limitada a ese proceso:

```powershell
$p="$env:TEMP\LinuxPortable-USB.ps1"; Invoke-WebRequest -UseBasicParsing -Uri https://raw.githubusercontent.com/JuanManuelPM/Linux/main/usb-preparer/windows/prepare.ps1 -OutFile $p; powershell.exe -NoProfile -ExecutionPolicy Bypass -File $p
```

El lanzador descarga el preparador desde este repositorio. El preparador solicita elevación cuando la necesita, instala Gpg4win automáticamente si falta y luego verifica la firma de Debian. Requiere Windows 10 versión 1809 o posterior, 64 bits e Internet. No requiere que instales Gpg4win ni descargues archivos manualmente.

**Linux:** abrí una terminal y pegá esta única línea. El script instala dependencias faltantes con el gestor de paquetes compatible (APT, DNF, Pacman o Zypper):

```bash
bash <(curl -fsSL https://raw.githubusercontent.com/JuanManuelPM/Linux/main/usb-preparer/linux/prepare.sh)
```

## Compatibilidad

| Sistema anfitrión | Estado |
|---|---|
| Windows 10 (1809+) / 11 x64 | Automatizado; instala Gpg4win si falta y solicita administrador |
| Linux x86_64 | Automatizado; instala dependencias con APT, DNF, Pacman o Zypper; requiere sudo |
| macOS | No soportado todavía. No hay un instalador oficial de Ventoy para macOS en este flujo; no se ejecuta un flasheo alternativo a ciegas |

## Uso repetido

- El mismo pendrive conserva Ventoy y la ISO; no se vuelve a descargar ni flashear.
- Otro pendrive en la misma computadora reutiliza la caché local.
- En otra computadora, se puede usar directamente el USB ya preparado.
- Una actualización de Ventoy debe conservar los archivos de la partición principal.

## Seguridad y estado

La instalación inicial de Ventoy borra el dispositivo seleccionado. Hacé copia de seguridad. No uses un USB con datos únicos. La herramienta aborta ante firma/hash incorrectos, destino ambiguo, falta de serial o confirmación incorrecta.

Los scripts están publicados y tienen validación estática/sintáctica en CI. Todavía falta una prueba de escritura real en hardware físico Windows y Linux antes de declararlos certificados para distribución general. macOS no está soportado para flasheo automatizado.
