# USB Preparer: seguridad y alcance

## Lo que hace hoy

- Resuelve Debian Stable DVD-1 desde el directorio oficial.
- Verifica la firma OpenPGP del manifiesto Debian y después el SHA-512 de la ISO.
- Verifica el SHA-256 del paquete de Ventoy contra el checksum del release.
- Detecta discos USB y exige confirmación literal con serial antes de instalar Ventoy.
- Conserva los archivos de la partición de datos cuando detecta una instalación Ventoy existente.
- La interfaz PowerShell enumera discos, particiones y volúmenes en modo de solo lectura.

## Lo que todavía NO hace

- No instala Debian en discos internos.
- No reduce automáticamente particiones NTFS.
- No decide todavía qué disco contiene Windows o Linux con suficiente certeza para autorizar un borrado.
- No interpreta el espacio libre dentro de NTFS como espacio sin asignar.
- No ofrece todavía un particionador manual/avanzado ni un perfil preseed probado.
- Las etiquetas de volumen son pistas visuales, no una prueba fiable del sistema operativo instalado.

## Política prevista para los tres modos del instalador Debian

1. **Automático / dual boot:** sólo se habilita si existe espacio sin asignar suficiente y se identifican correctamente la instalación Windows, la partición EFI y el disco de destino. Una futura operación de reducción NTFS deberá ser explícita, comprobar BitLocker/device encryption, estado de hibernación/Fast Startup, salud del volumen y devolver un plan revisable antes de escribir.
2. **Manual:** permite elegir otro disco, pero muestra modelo, serial, capacidad, tabla de particiones y sistemas de archivos. Requiere confirmación del identificador estable del disco, no sólo del número que el sistema le asignó.
3. **Avanzado:** particionado manual con vista previa completa y protección explícita de EFI/Windows. No se ejecutará ninguna operación que no pueda describirse y validarse antes.

## Reglas no negociables

- Un índice como Disk 0 o /dev/sda no identifica de forma estable un disco.
- Modelo + serial + capacidad + bus + particiones se vuelven a consultar justo antes de escribir.
- Si falta el serial, cambia la identidad del dispositivo o hay ambigüedad, se aborta.
- Un volumen NTFS con 200 GB libres no equivale a 200 GB sin asignar.
- Nunca se borra Windows ni la EFI compartida por inferencia.
- Ninguna contraseña o clave Wi-Fi se escribe en logs ni se guarda en texto plano.
- La ISO DVD-1 permite una instalación base sin red; los paquetes no incluidos en el medio pueden requerir conexión posterior.

## Próximos hitos verificables

- [ ] Detección de OS mediante firmas/GUID/EFI/Windows Boot Manager y metadatos de filesystem.
- [ ] Cálculo y visualización de espacio realmente no asignado por disco.
- [ ] Adaptador de inventario Linux equivalente a Storage Management/CIM.
- [ ] Pruebas simuladas con dos discos, Windows + Linux, EFI compartida, BitLocker y serial ausente.
- [ ] Preseed/automatización Debian probada en VM UEFI y BIOS antes de habilitar modo automático.
- [ ] Confirmación de borrado con modelo + serial + capacidad y revalidación inmediata.
- [ ] Prueba física de arranque USB en equipos reales.

Hasta completar esos hitos, USB Preparer sólo prepara el medio de arranque. No se debe interpretar el panel de inventario como un instalador de Debian ni como autorización para modificar discos internos.
