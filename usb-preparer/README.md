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

**Windows 10/11:** abrí PowerShell (el script solicita elevación automáticamente), inspeccioná el script y ejecutá:

```powershell
$p = "$env:TEMP\linux-usb-preparer.ps1"; Invoke-WebRequest -UseBasicParsing -Uri https://raw.githubusercontent.com/JuanManuelPM/Linux/main/usb-preparer/windows/prepare.ps1 -OutFile $p; notepad $p; & $p
```

**Linux:** abrí una terminal, inspeccioná el script y ejecutá:

```bash
curl -fsSL https://raw.githubusercontent.com/JuanManuelPM/Linux/main/usb-preparer/linux/prepare.sh -o prepare.sh
less prepare.sh
bash prepare.sh
```

## Compatibilidad

| Sistema anfitrión | Estado |
|---|---|
| Windows 10/11 x64 | Script PowerShell publicado; requiere administrador y Gpg4win |
| Linux x86_64 | Script Bash publicado; requiere curl, gpg, jq, lsblk, udisksctl (para montaje) y sudo |
| macOS | Sin flasheo automatizado en esta versión. Descargar/verificar y usar herramienta gráfica; Ventoy no publica instalador nativo oficial para macOS |

## Uso repetido

- El mismo pendrive conserva Ventoy y la ISO; no se vuelve a descargar ni flashear.
- Otro pendrive en la misma computadora reutiliza la caché local.
- En otra computadora, se puede usar directamente el USB ya preparado.
- Una actualización de Ventoy debe conservar los archivos de la partición principal.

## Seguridad y estado

La instalación inicial de Ventoy borra el dispositivo seleccionado. Hacé copia de seguridad. No uses un USB con datos únicos. La herramienta aborta ante firma/hash incorrectos, destino ambiguo, falta de serial o confirmación incorrecta.

Los scripts están publicados y tienen validación estática/sintáctica en CI. Todavía falta una prueba de escritura real en hardware físico Windows y Linux antes de declararlos certificados para distribución general. macOS no está soportado para flasheo automatizado.
