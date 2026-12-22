# Instalar y configurar

Linux Portable separa tres operaciones. No son intercambiables.

## 1. Preparar el pendrive

Usá el comando correspondiente al sistema anfitrión en el [README principal](../README.md). El preparador usa Ventoy y una ISO oficial Debian Stable DVD-1 amd64. Verifica firma OpenPGP del manifiesto, SHA-512 de la ISO y checksum del paquete Ventoy.

La primera instalación de Ventoy borra el USB. El programa muestra los discos y exige confirmación exacta con el serial. No instala Debian en el disco interno.

## 2. Instalar Debian normalmente

1. Arrancá desde el pendrive.
2. Elegí la ISO Debian en el menú de Ventoy.
3. Instalá Debian normalmente en la PC de destino.
4. Elegí arquitectura compatible y particionado con atención.
5. Creá un usuario normal.
6. Activá cifrado durante la instalación si lo necesitás. No se agrega retroactivamente con el script de Linux Portable.

El modo de instalación automática/dual-boot desde el propio proyecto todavía no existe. No asumir que el USB Preparer puede reducir NTFS o instalar en discos internos.

## 3. Configurar Debian existente

Después del primer inicio, conectate a Internet, comprobá que tu usuario tenga sudo y revisá el script. Ejecutá:

```bash
curl -fsSL https://raw.githubusercontent.com/JuanManuelPM/Linux/main/install.sh -o linux-portable-install.sh && less linux-portable-install.sh && bash linux-portable-install.sh
```

El script actual:
- acepta Debian 13;
- exige usuario normal y confirmación;
- instala paquetes desde los repositorios APT configurados;
- respalda la configuración i3 anterior;
- descarga la configuración i3 versionada desde GitHub;
- no particiona ni formatea discos.

Todavía no es un actualizador declarativo completo: no muestra diff, no administra propiedad de todos los archivos, no limpia componentes retirados ni ofrece rollback transaccional.

## Seguridad y red

Tor o VPN no son requisitos de instalación. Usá HTTPS, firmas, checksums y actualizaciones del sistema. No ejecutes scripts remotos sin entender qué hacen.

## Estado

La validación sintáctica/CI no sustituye pruebas en VM ni hardware físico. Consultá [TESTING.md](TESTING.md), [SECURITY.md](SECURITY.md) y el [roadmap](ROADMAP.md) para conocer qué falta.
