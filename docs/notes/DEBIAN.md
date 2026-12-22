# Nota permanente · Debian y Linux Setup

**Fecha:** 2026-12-22  
**Área:** Debian / Linux Setup  
**Estado:** IMPLEMENTADO

## Base soportada

- Debian 13 (Trixie).
- Es la única distribución soportada por Linux Setup hoy.
- Ubuntu, Fedora y Arch requieren adaptadores y pruebas independientes.

## Instalador actual

- Entrada: `install.sh`.
- Requiere ejecutarse como usuario normal con `sudo` disponible.
- Comprueba `ID=debian` y `VERSION_ID=13`.
- Instala paquetes mediante APT.
- Respalda `~/.config/i3` antes de instalar la configuración versionada.
- No particiona ni formatea discos internos.

## Límites importantes

- No es un actualizador declarativo completo.
- No mantiene un manifiesto de propiedad de archivos.
- No muestra diff completo antes de modificar.
- No ofrece rollback transaccional.
- No retira componentes obsoletos de forma declarativa.

## Dirección futura

Un actualizador seguro debe usar manifiesto, diff, backup, instalación atómica, validación y rollback. Solo puede retirar archivos que el manifiesto identifique como propiedad del proyecto.

## Evidencia

- Inspeccionado `install.sh`.
- **NO PROBADO:** ejecución en un equipo Debian 13 físico en esta sesión.

## Referencias

- [Proyecto Desktop](../projects/DESKTOP.md)
- [Contexto canónico](../AI-CONTEXT.md)
- [Roadmap](../ROADMAP.md)
