# Arquitectura

Dos productos independientes dentro del mismo repositorio:

1. **USB Preparer** (`usb-preparer/`): prepara un dispositivo de instalación.
2. **Linux Post-Install** (raíz del repo): configura Debian después de instalarlo.

## Por qué Ventoy

Un flasheo raw tradicional reemplaza el contenido del USB con los bloques de la ISO y no deja una partición normal para conservar archivos. Ventoy instala su cargador una vez y permite copiar múltiples ISO como archivos a una partición de datos. Así la ISO Debian queda guardada en el propio pendrive y se puede reutilizar sin descargarla otra vez. Las actualizaciones de Ventoy conservan los archivos de la partición principal.

## Reutilización de ISO
- ISO verificada en caché local del host.
- ISO verificada guardada en `/ISO/debian-stable-amd64-netinst.iso` del pendrive.
- Si se reutiliza el mismo pendrive, no se vuelve a descargar ni flashear la ISO.
- Si se prepara otro USB en la misma computadora, se reutiliza la caché local.
- En otra computadora, el ISO se puede copiar desde el pendrive a la caché local, previa verificación de nuevo.

## Debian Stable, no un número congelado
El alias Stable cambia de versión cuando Debian publica una nueva estable. El preparador debe resolver el ISO netinst actual desde el directorio oficial y validar su firma y hash. No debe hardcodear 13.8 para siempre. Para esta fecha, Debian 13 Trixie es Stable y su ciclo previsto llega hasta LTS en 2030.

## Futuras distribuciones
Crear adaptadores separados:
- `providers/debian/`
- `providers/ubuntu/`
- `providers/fedora/`
- `providers/arch/`

Cada proveedor resolverá URL, arquitectura, firma, hashes y método de instalación propios. i3 es un gestor de ventanas X11 portable, pero los nombres de paquetes, display managers, dependencias y políticas de cada distro no son iguales. No se debe ejecutar el mismo instalador APT en todas.
