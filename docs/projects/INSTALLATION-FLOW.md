# Installation Flow · diseño pendiente

**Estado:** diseño de producto, no implementado. Preparar un USB no instala Debian ni autoriza a borrar un disco interno.

## Dos equipos distintos
La app debe diferenciar:
- **Equipo anfitrión:** donde se ejecuta Linux Portable.
- **Equipo destino:** donde se instalará Debian.

Preparar un pendrive para otro equipo no debe inspeccionar ni modificar discos del anfitrión. Instalar en este equipo requiere reiniciar y arrancar desde el USB.

## Flujo futuro
1. Preparar USB de instalación.
2. Reiniciar y arrancar desde el USB.
3. Mostrar guía del instalador oficial.
4. En una futura versión, ofrecer modos de instalación separados:
   - Guiado/manual.
   - Dual boot.
   - Usar espacio libre no asignado.
   - Borrar disco y usarlo completo (avanzado).
5. Mostrar un resumen exacto antes de cualquier escritura.

## Dual boot
No automatizar hasta tener detección fiable de:
- UEFI vs BIOS/Legacy.
- Tabla GPT/MBR y particiones EFI.
- Windows Boot Manager.
- BitLocker y estado de cifrado.
- Fast Startup/hibernación.
- Espacio no asignado real.
- Discos físicos y particiones de recuperación.
- Secure Boot y compatibilidad del hardware.

Primera versión segura: usar solo espacio no asignado ya existente; no reducir particiones Windows automáticamente. Si no hay espacio inequívoco, abrir instalador manual y no tocar particiones.

## Borrar todo
Nunca ofrecer como default. Requiere:
- Mostrar marca/modelo, serial, capacidad y tabla de particiones del disco destino.
- Confirmar que no es el disco de arranque del sistema que ejecuta la app.
- Escribir una frase completa con serial, por ejemplo ERASE-DISK-<serial>.
- Segunda confirmación después de volver a detectar el disco.
- Cancelar ante cualquier cambio de identidad.
- Backup recomendado y advertencia irreversible.

No usar “disco actual” como identificador: el sistema puede arrancar desde un disco y tener otros conectados. Identificar por hardware y volver a verificar.

## UX
Primero un modo simple con una opción segura y una explicación corta. Los modos avanzados deben estar dentro de un desplegable, no en el README público. No mostrar funciones no implementadas como si fueran botones operativos.

## Pruebas
VMs UEFI/BIOS, Windows con BitLocker, dual boot existente, varios discos internos, NVMe, USB desconectado, EFI pequeña, particiones de recuperación, cifrado, Secure Boot y recuperación ante corte eléctrico.
