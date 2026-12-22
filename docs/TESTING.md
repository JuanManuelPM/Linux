# Pruebas y estado

## Pruebas definidas

1. Repo público y archivos accesibles.
2. Debian 13 detectado; otras distribuciones/versiones rechazadas.
3. Instalador exige usuario normal, sudo y confirmación.
4. Ninguna operación de particionado o formateo.
5. Paquetes instalables desde APT oficial configurado.
6. Configuración i3 descargada y guardada.
7. Configuración previa respaldada antes de reemplazar.
8. Diagnóstico no modifica el sistema.
9. Reejecución sin duplicar configuración ni borrar datos.
10. Instalación limpia, reinicio y actualización probados en VM y hardware.

## Estado de validación

- [x] Estructura y documentación publicadas.
- [x] Guardas de distribución, versión, root y confirmación en el script.
- [x] Copia de seguridad de la configuración i3.
- [ ] Bash lint en CI.
- [ ] Prueba en VM Debian 13.
- [ ] Prueba física en al menos dos equipos.
- [ ] Prueba de Wi-Fi, audio, Bluetooth, suspensión y multi-monitor.
- [ ] Prueba Secure Boot.
- [ ] IA local y RAG funcionales.

No declarar una prueba física aprobada sin evidencia de ejecución.
