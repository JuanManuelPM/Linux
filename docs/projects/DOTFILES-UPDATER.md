# Dotfiles Updater · diseño pendiente

**Estado:** especificación. Linux Setup actual instala paquetes y configura i3, pero todavía no es un actualizador declarativo completo.

## Objetivo
Un botón “Actualizar configuración” compara el estado local con el manifiesto publicado, muestra cambios y aplica una actualización reversible sin reinstalar Debian.

## Manifiesto
Cada componente administrado debe declarar:
- ID estable y versión.
- Sistema/distribución/versión compatible.
- Paquetes requeridos y fuente oficial.
- Archivos fuente y destinos exactos.
- Hash esperado y licencia.
- Dependencias y conflictos.
- Estrategia de aplicación.
- Archivos que puede retirar porque son de su propiedad.
- Prueba de validación posterior.

No usar listas de carpetas amplias ni globs peligrosos.

## Flujo obligatorio
1. Detectar host y versión.
2. Descargar manifiesto y verificar integridad.
3. Leer el manifiesto local de componentes instalados.
4. Calcular diff: crear, actualizar, conservar, retirar.
5. Mostrar resumen y archivos afectados.
6. Crear backup versionado.
7. Descargar a staging y verificar hashes.
8. Aplicar atómicamente.
9. Ejecutar pruebas de sintaxis/servicio.
10. Si falla, rollback automático.
11. Actualizar el manifiesto local y registrar resultado.

## Limpieza segura
- Retirar solo archivos declarados como propiedad del proyecto en el manifiesto anterior.
- Si un archivo fue modificado manualmente, preservarlo y pedir decisión.
- Nunca borrar ~/.config completo, ~/.local completo ni carpetas desconocidas.
- Nunca borrar configuraciones del usuario por coincidir el nombre.
- No desinstalar paquetes compartidos sin revisar dependencias y consentimiento.
- Mantener backup y opción “Restaurar versión anterior”.

## Estado local
Guardar el manifiesto instalado en ~/.local/state/linux-portable/ y backups con timestamp. Estos son datos persistentes del usuario, no temporales de la app.

## Pruebas
Primera instalación, reejecución, cambio de un widget, retiro de componente propio, archivo editado por usuario, descarga corrupta, fallo de paquete, fallo de sintaxis, falta de espacio y rollback.
