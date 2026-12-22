# Proyecto · USB Preparer

**Estado:** implementado para Windows y Linux; falta validación física. macOS no soportado para flasheo automatizado.

## Objetivo
Preparar un USB reutilizable con Ventoy y una ISO oficial Debian Stable DVD-1 amd64. Reutilizar ISO verificada desde caché local/pendrive.

## Implementación canónica
- Windows: usb-preparer/windows/start.ps1 → prepare.ps1.
- Linux: usb-preparer/linux/prepare.sh.
- Documentación: usb-preparer/README.md, ARCHITECTURE.md, SAFETY-MODEL.md y SECURITY.md.
- Comandos públicos: README raíz y docs/AI-CONTEXT.md.

## Flujo
1. Detectar anfitrión y dependencias.
2. Resolver ISO oficial y release Ventoy.
3. Verificar firma OpenPGP del manifiesto Debian con huella completa.
4. Verificar SHA-512 de ISO y SHA-256 de Ventoy.
5. Mostrar discos y datos de identificación.
6. Elegir USB manualmente.
7. Revalidar destino.
8. Confirmar con serial.
9. Instalar/actualizar Ventoy preservando datos cuando exista.
10. Copiar ISO y volver a verificar desde USB.
11. Escribir manifiesto y resumen.

## Límites
- No instala Debian en disco interno.
- No reduce NTFS ni hace dual boot.
- No elige destino automáticamente.
- No soporta flasheo automatizado macOS.
- CI estática no sustituye pruebas físicas.
- No reintroducir usb-builder como segunda implementación.

## Ciclo temporal

- Windows start.ps1 descarga prepare.ps1 en una carpeta TEMP con GUID y la elimina en finally.
- Windows prepare.ps1 usa una segunda carpeta temporal única para UI, temas y trabajo Ventoy; la elimina en finally.
- Linux usa mktemp para el trabajo y trap EXIT/INT/TERM; la elimina al salir.
- La caché ISO se conserva intencionalmente: Windows LOCALAPPDATA/LinuxPortable/ISO; Linux XDG_CACHE_HOME o ~/.cache/linux-portable/usb/iso.
- Windows puede instalar Gpg4win si falta GnuPG. Linux puede instalar dependencias con el gestor de paquetes. Esos efectos persistentes son dependencias del preparador, no archivos de la app.

## Inventario visual pendiente

El futuro menú debe ofrecer una vista de solo lectura de los USB conectados: fabricante/modelo, serial, capacidad, usado/libre, particiones, etiquetas, montajes y sistema de archivos. Opcionalmente mostrar nombres de archivos/carpetas de primer nivel para reconocer un pendrive de fotos, sin abrir ni leer el contenido de archivos. Nunca seleccionar automáticamente ni montar/escribir sin consentimiento.
