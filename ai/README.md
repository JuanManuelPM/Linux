# IA local: estado y diseño

**Estado: planificación.** Esta carpeta no representa todavía un asistente local funcional.

Objetivo de arquitectura:
1. Inventario de hardware (RAM, CPU, GPU, VRAM y espacio libre).
2. Router determinista por reglas: tarea, privacidad, contexto y presupuesto de recursos.
3. Motor local intercambiable basado en llama.cpp y modelos GGUF.
4. RAG con documentos del usuario, índice local y fuentes citadas.
5. Biblioteca de conocimiento en Markdown, compatible con Obsidian.
6. Descarga explícita de modelos, con espacio, licencia, checksum y opción de borrado.

No descargar modelos automáticamente durante la instalación base. El peso, licencia y compatibilidad dependen del hardware y del modelo elegido.
