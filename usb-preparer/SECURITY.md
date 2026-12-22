# Seguridad del USB Preparer

## Debian
El proyecto debe verificar primero la firma OpenPGP de `SHA512SUMS` y solo después confiar en el SHA-512 de la ISO. Un hash descargado por HTTPS sin validar la firma no prueba por sí solo que el archivo sea una publicación auténtica de Debian.

Clave Debian CD histórica fijada para verificación:
- Fingerprint: `DF9B9C49EAA929842584358D76DA87E80D6294BE9B`
- UID: Debian CD signing key

El verificador debe comparar la huella completa, no confiar solamente en el ID corto.

## Ventoy
Descargar únicamente desde el repositorio oficial `ventoy/Ventoy`. Seleccionar la versión release publicada y comprobar el archivo con el checksum incluido en el mismo release. Si falta el checksum o no coincide, abortar.

## Disco destino
- Requerir BusType USB en Windows.
- En Linux, exigir dispositivo removible o conexión USB identificada por sysfs/udev.
- Rechazar discos de sistema/arranque, discos internos y dispositivos montados que no sean USB.
- Mostrar modelo, serial, tamaño, identificador y volúmenes.
- No ofrecer selección automática.
- Exigir que el usuario escriba una frase de confirmación que incluya el serial o identificador.
- No ejecutar comandos de particionado manuales; delegar la instalación a Ventoy.
- Si la identificación es ambigua, abortar.

## No prometer seguridad absoluta
La verificación demuestra que la imagen coincide con una publicación firmada de Debian; no garantiza que el hardware o firmware del equipo esté libre de malware.
