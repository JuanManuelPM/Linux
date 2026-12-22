# Pruebas y estado

## CI actual

El workflow de GitHub Actions ejecuta:
- bash -n para install.sh, scripts/doctor.sh y USB Preparer Linux;
- validación JSON del catálogo de modelos;
- existencia de archivos requeridos;
- análisis sintáctico PowerShell de los scripts y carga de temas;
- validación de enlaces locales en Markdown/HTML y sintaxis JavaScript de index.html.

Estas comprobaciones son estáticas. No equivalen a pruebas de instalación ni de hardware.

## Pruebas funcionales pendientes

1. Preparador USB Windows 10/11 x64 en hardware real.
2. Preparador USB Linux en hardware real.
3. Debian 13 instalado desde el USB en UEFI y BIOS/Legacy cuando aplique.
4. USB con varios discos conectados y serial ausente.
5. Ventoy ya instalado: comprobar que actualización conserva datos.
6. Descarga interrumpida, firma inválida, checksum inválido y desconexión durante copia.
7. Linux Setup en VM Debian 13 limpia.
8. Reejecución de Linux Setup y restauración del backup i3.
9. Wi-Fi, audio, Bluetooth, suspensión, brillo y multi-monitor.
10. Secure Boot.
11. Pruebas de seguridad de la futura IA local y del actualizador declarativo.

## Estado de validación

- [x] Estructura y documentación publicadas.
- [x] Guardas de distribución, versión, root y confirmación en Linux Setup.
- [x] Backup de configuración i3 antes de reemplazar.
- [x] Sintaxis Bash y PowerShell comprobada en CI.
- [x] Enlaces locales y JS de la página comprobados en CI (desde que se incorpore el validador).
- [ ] Prueba USB física Windows.
- [ ] Prueba USB física Linux.
- [ ] Prueba Linux Setup en VM.
- [ ] Prueba física en al menos dos equipos.
- [ ] Pruebas de periféricos y Secure Boot.
- [ ] IA local y RAG funcionales.

No declarar una prueba física aprobada sin evidencia de ejecución.
