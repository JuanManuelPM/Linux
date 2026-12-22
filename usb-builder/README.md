# Linux Portable USB Builder

Proyecto separado del instalador del sistema. Su función es preparar un USB reutilizable con Ventoy y almacenar una ISO oficial de Debian.

## Decisión de diseño

- **USB Builder:** crea/actualiza el medio de arranque y conserva ISO y datos.
- **Linux Setup:** el instalador de la raíz del repositorio configura Debian después de instalarlo.
- Se usa Ventoy en vez de escribir la ISO con `dd`: así la ISO queda como archivo en el pendrive y puede reutilizarse o reemplazarse.
- La primera instalación de Ventoy borra el dispositivo completo. El script exige selección explícita y confirmación escribiendo `BORRAR DISCO N`.
- Las actualizaciones de Ventoy no deben borrar la partición de datos; nunca se usa el modo force.
- La ISO se guarda en `ISO/Debian/`; los datos propios en `DATA/`. No guardar datos únicos sin otra copia.

## Compatibilidad

- Windows 10/11 x64: PowerShell 5.1 o 7, ejecución como administrador.
- Linux x86_64: Bash, curl, tar, lsblk, sha512sum, Ventoy ejecutado con sudo.
- macOS: no soportado todavía. Ventoy no publica un instalador nativo macOS equivalente. No ejecutar el script Linux en macOS.

## Debian

Se apunta a Debian 13 stable (Trixie), actualmente 13.8.0. Debian no es una distribución llamada LTS: cada versión stable tiene tres años de soporte Debian y dos años adicionales LTS. La versión/URL se actualiza deliberadamente en `config/debian.env`; no se sigue una URL flotante sin revisión.

El ISO se reutiliza si ya está en el pendrive o en la caché local y su SHA-512 coincide. Si falta, se descarga. Se verifica contra `SHA512SUMS` obtenido del servidor oficial Debian y se vuelve a verificar después de copiar.

**Nota de confianza:** la verificación de hash detecta corrupción y descargas incompletas. Para una cadena de confianza más fuerte también hay que verificar la firma OpenPGP de SHA512SUMS con la clave oficial Debian CD; esta primera versión no afirma haber completado esa verificación criptográfica de firma. No uses una ISO si el hash no coincide.

## Windows

Abrí PowerShell **como administrador**, descargá este repositorio y ejecutá:

```powershell
Set-ExecutionPolicy -Scope Process Bypass
.\usb-builder\windows\Prepare-USB.ps1
```

## Linux

```bash
chmod +x usb-builder/linux/prepare-usb.sh
sudo ./usb-builder/linux/prepare-usb.sh
```

El script muestra modelo, tamaño y particiones antes de tocar el USB. Seleccioná cuidadosamente el dispositivo correcto.

## Límites actuales

Esta versión prepara Ventoy e instala la ISO de Debian 13.8.0. No automatiza la instalación del sistema operativo ni particiona el disco interno de la computadora. No soporta macOS todavía. El instalador post-Debian vive en la raíz del repositorio y es un proyecto separado.

## Comando directo desde GitHub

Windows: abrí PowerShell **como administrador** y pegá esta línea. Descarga el script desde este repositorio, lo abre en Notepad para revisarlo y, al cerrar Notepad, lo ejecuta:

```powershell
$p="$env:TEMP\Prepare-USB.ps1"; Invoke-WebRequest "https://raw.githubusercontent.com/JuanManuelPM/Linux/main/usb-builder/windows/Prepare-USB.ps1" -OutFile $p; notepad $p; & $p
```

Linux: descargá, inspeccioná y ejecutá:

```bash
curl -fL https://raw.githubusercontent.com/JuanManuelPM/Linux/main/usb-builder/linux/prepare-usb.sh -o /tmp/prepare-usb.sh && less /tmp/prepare-usb.sh && sudo bash /tmp/prepare-usb.sh
```

El script busca primero la ISO en la carpeta actual, Descargas y su caché local; si ya está en el USB, la vuelve a verificar. Solo descarga la ISO cuando no encuentra una copia válida.
