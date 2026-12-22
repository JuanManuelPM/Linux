# USB Preparer (proyecto separado)

Este subproyecto prepara un pendrive multiboot con **Ventoy + Debian Stable netinst**. El proyecto de escritorio está en la raíz del repositorio y se ejecuta después de instalar Debian.

## Decisiones

- Debian-only en la primera versión; la estructura deja adaptadores para otras distribuciones a futuro.
- La ISO oficial se descarga una vez, se verifica criptográficamente y se conserva como archivo en la partición de datos de Ventoy, dentro de `ISO/`.
- Ventoy permite arrancar el ISO directamente desde el pendrive. No hace falta volver a flashear el ISO cada vez que se instala Debian.
- También se mantiene una caché local del ISO verificado para preparar otro pendrive sin volver a descargarlo en la misma computadora.
- Si el pendrive ya tiene Ventoy, se usa el modo de actualización, que conserva los archivos de la partición principal. Si no tiene Ventoy, la instalación inicial es destructiva y requiere confirmación reforzada.
- La ISO se valida con SHA-512 y firma OpenPGP del archivo de checksums, usando una huella de clave Debian fijada. Si la firma, clave o hash no valida, se aborta.
- El instalador nunca elige un disco por su cuenta, nunca selecciona discos internos y nunca empieza a escribir sin mostrar modelo, serie, capacidad, número y volúmenes.

## Compatibilidad real

| Sistema anfitrión | Estado |
|---|---|
| Windows 10/11 x64 | objetivo primario; Ventoy CLI oficial |
| Linux x86_64 | objetivo primario; Ventoy2Disk.sh oficial |
| macOS | descarga/verificación documentada; flasheo automatizado no habilitado porque Ventoy no publica instalador nativo oficial para macOS |

No se promete una única línea de comandos idéntica en PowerShell y shells Unix: son intérpretes diferentes. La página de inicio muestra el comando correcto para cada sistema.

## Requisitos

- Conexión a Internet la primera vez.
- Permisos de administrador para instalar Ventoy.
- Pendrive de al menos 8 GB; se recomienda 16 GB o más.
- Copia de seguridad: la instalación inicial de Ventoy borra el dispositivo.
- Windows: PowerShell como administrador y GnuPG instalado.
- Linux: bash, curl, gpg, lsblk, udev y sudo.

## Ciclo de uso

1. Descargar metadatos oficiales de Debian Stable.
2. Descargar `SHA512SUMS` y su firma.
3. Validar la firma contra la clave Debian fijada.
4. Descargar o reutilizar ISO desde caché.
5. Verificar SHA-512.
6. Descargar la versión estable más reciente de Ventoy desde su GitHub oficial y validar su `sha256.txt`.
7. Enumerar pendrives y mostrar identificadores y contenido.
8. Pedir selección y confirmación exacta.
9. Instalar Ventoy (o actualizar Ventoy existente sin formatear la partición de datos).
10. Copiar ISO y documentación a `ISO/` y `LINUX-PORTABLE/`.
11. Volver a leer el ISO desde el USB y verificar SHA-512.
12. Informar PASS/FAIL y guardar log.

## Estado honesto

La arquitectura y el protocolo están definidos. Los scripts de escritura de disco deben pasar revisión y pruebas en Windows/Linux antes de considerarse listos para uso general. No usar en un USB con datos únicos. No se ha certificado compatibilidad macOS.
