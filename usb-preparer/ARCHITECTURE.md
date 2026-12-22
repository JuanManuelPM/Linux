# Arquitectura

Dos productos independientes dentro del mismo repositorio:

1. **USB Preparer** (`usb-preparer/`): prepara un dispositivo de instalación.
2. **Linux Setup** (raíz del repositorio): configura Debian después de instalarlo.

## Por qué Ventoy

Un flasheo raw tradicional reemplaza el contenido del USB con los bloques de la ISO y no deja una partición normal para conservar archivos. Ventoy instala su cargador una vez y permite copiar múltiples ISO como archivos a una partición de datos. Así la ISO Debian DVD-1 queda guardada en el USB y se puede reutilizar sin descargarla otra vez. Las actualizaciones de Ventoy conservan los archivos de la partición principal.

## Reutilización de ISO

- ISO verificada en caché local del host.
- ISO verificada guardada en `/ISO/debian-stable-amd64-DVD-1.iso` del pendrive.
- Si se reutiliza el mismo pendrive, no se vuelve a descargar ni flashear la ISO.
- Si se prepara otro USB en la misma computadora, se reutiliza la caché local.
- En otra computadora, el USB preparado puede arrancar directamente; no hace falta volver a ejecutar el preparador.

## Debian Stable y modo offline

El preparador resuelve la ISO DVD-1 de Debian Stable desde el directorio oficial. DVD-1 es más grande que netinst, pero contiene paquetes suficientes para realizar la instalación base sin conexión a Internet. La instalación posterior de actualizaciones seguirá requiriendo conexión. La versión estable cambia con el tiempo: el preparador no debe hardcodear 13.8.

A fecha del 22 de diciembre de 2026, Debian 13.8 Trixie es Stable. El ciclo de Debian 13 se extiende hasta junio de 2030, con soporte LTS durante los dos años finales.

## Futuras distribuciones

Crear adaptadores separados:
- `providers/debian/`
- `providers/ubuntu/`
- `providers/fedora/`
- `providers/arch/`

Cada proveedor implementará su propia resolución de release, arquitectura, URL de imagen, cadena de confianza, checksum y notas de soporte. i3wm puede ejecutarse en varias distribuciones que usen X11, pero los nombres de paquetes, dependencias, display managers y métodos de instalación no son iguales. No ejecutar el mismo instalador APT en todas.
