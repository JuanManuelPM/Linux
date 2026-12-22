# Music Production Pack · ideas pendientes

**Estado:** investigación pendiente. No instalar ni configurar todavía.

## Áreas a investigar
- DAW y secuenciación MIDI.
- Edición y grabación de audio.
- Instrumentos virtuales y sintetizadores.
- Efectos y procesadores.
- Plugins LV2/VST3.
- Routing y patchbay.
- PipeWire/JACK, buffers y latencia.
- Controladores MIDI y superficies.
- Librerías de samples, presets y soundfonts.
- Gestión de proyectos, backups y exportación.

## Candidatos iniciales (no aprobados)
- Ardour y LMMS para DAW/secuenciación.
- Audacity para edición de audio.
- Carla para host/routing de plugins.
- LSP Plugins, x42 y Calf como familias de plugins a investigar.
- Surge XT como sintetizador a evaluar.

Verificar licencia, estado de mantenimiento, formato de plugin, disponibilidad en Debian 13, arquitectura, dependencias, latencia y método oficial de instalación antes de elegir. La lista no implica que todos sean open source ni compatibles entre sí.

## Diseño del pack
- Selección modular: base, grabación, MIDI, sintetizadores, mezcla/mastering.
- Mostrar imagen/captura real y descripción de cada herramienta.
- Mostrar tamaño, paquetes, permisos y servicios.
- Separar software libre de propietario.
- Instalar/actualizar mediante manifiesto declarativo.
- Desinstalar solo componentes administrados por el manifiesto, preservando proyectos, presets y samples del usuario.
- No incluir bibliotecas de samples grandes en la instalación por defecto.

## Pruebas
Audio integrado y USB, Bluetooth, interfaz ASIO/JACK si aplica, MIDI, latencia, suspensión, múltiples salidas, plugins LV2/VST3, sandbox y proyectos existentes.
