# Nota permanente · Terminal y Launcher

**Fecha:** 2026-12-22  
**Área:** Terminal Launcher  
**Estado:** INVESTIGACIÓN

## Implementado

- `ui/powershell/terminal.ps1` presenta un banner ASCII.
- Muestra host, CPU, memoria y un inventario de discos/particiones/volúmenes en PowerShell.
- El flujo Windows de USB lo invoca como interfaz de presentación.
- La interfaz no escribe discos ni particiones.

## No implementado

- No existe menú universal.
- No existe comando de descarga del Launcher.
- No existe adaptador del Launcher probado para Linux, macOS o Android/Termux.
- No existen acciones universales de setup, update, rice, IA o diagnóstico.

## Tecnologías confirmadas

- Prototipo de interfaz: PowerShell.
- El código usa cmdlets de Windows como `Get-CimInstance`, `Get-Disk`, `Get-Partition` y `Get-Volume`.
- No hay una librería de TUI externa confirmada como dependencia del Launcher.
- Fastfetch y donut.c son referencias para evaluar, no dependencias adoptadas.

## Dirección de arquitectura

- Un único punto de entrada lógico.
- Adaptadores específicos cuando las diferencias de shell/plataforma lo requieran.
- Menú común con módulos compatibles detectados por plataforma.
- Abrir una categoría no ejecuta una acción.
- Resumen y confirmación antes de operaciones.
- Permisos elevados solo en el paso que los necesita.
- Cancelación, logs y progreso medible.

## Pendientes

- Elegir arquitectura compartida/adaptadores con evidencia.
- Implementar navegación y menú.
- Definir módulos y contratos de acciones.
- Implementar y probar plataformas por separado.
- Publicar un comando solo después de verificar descarga y ejecución.

## Referencias

- [Diseño de terminal](../TERMINAL-DESIGN.md)
- [Roadmap](../ROADMAP.md)
- [Código PowerShell actual](../../ui/powershell/terminal.ps1)
