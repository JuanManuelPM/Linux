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
