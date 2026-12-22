# USB Inventory · especificación pendiente

**Estado:** diseño, no implementado. La vista inicial debe ser estrictamente de solo lectura.

## Información por dispositivo
- Ruta/nombre de dispositivo y tipo de bus (USB, SATA, NVMe, MMC).
- Fabricante, modelo, vendor/product ID y serial.
- Capacidad total, espacio usado y libre cuando el volumen esté montado.
- Particiones, sistema de archivos, etiqueta, tamaño y punto de montaje.
- Indicador de disco interno, sistema/arranque y removible, sin confiar en un único atributo.
- Ventoy detectado y estado de su partición de datos.

Si un volumen no está montado, mostrar usado/libre como “no disponible”; no montarlo automáticamente para completar la tabla.

## Reconocer el contenido del pendrive
El usuario pidió poder reconocer un USB que contiene fotos de un viaje sin abrirlo manualmente.

- Acción opcional “Ver nombres de archivos”.
- Mostrar solo nombres de archivos y carpetas de primer nivel, con un límite razonable.
- No abrir archivos, generar miniaturas ni leer metadatos privados.
- No recorrer todo el árbol de forma predeterminada.
- No enviar nombres, rutas ni contenido a ningún modelo, servidor ni log remoto.
- Ocultar rutas sensibles si se muestran logs; todo queda local.

## Selección y seguridad
- Nunca seleccionar automáticamente.
- Revalidar serial, modelo, capacidad y ruta inmediatamente antes de escribir.
- Si el serial falta o cambia, cancelar.
- Excluir discos de sistema/arranque y discos internos.
- Confirmación específica con ERASE-<serial> para instalación inicial de Ventoy.
- Distinguir “instalar Ventoy” (borra USB) de “actualizar Ventoy existente” (preserva partición de datos).
- Si el dispositivo desaparece/reconecta, volver a identificarlo; no confiar en el número de disco anterior.
- No iniciar escritura si hay ambigüedad.

## UX
- Lista compacta con selección ↑/↓ y panel de detalle.
- Capacidad visual como barra proporcional; leyenda en GB.
- Estado de cada volumen legible.
- Vista previa de nombres en un panel plegable.
- Acciones grandes: elegir, ver contenido, cancelar.
- Ningún botón de “limpiar” genérico.

## Pruebas requeridas
- Dos o más USB conectados.
- USB con fotos y nombres de archivos largos/no ASCII.
- Disco externo USB que en realidad contiene datos valiosos.
- Serial ausente, duplicado o cambiado.
- Volumen no montado y cifrado.
- USB Ventoy existente.
- Disco interno marcado como removible.
- Dispositivo desconectado durante inventario y justo antes de escribir.
