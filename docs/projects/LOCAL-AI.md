# Proyecto · IA local autónoma y segura

**Estado:** planificación. No hay un agente local instalable todavía.

## Objetivo
IA opcional que funcione offline, use recursos locales, organice conocimiento, recupere documentos y ejecute herramientas bajo permisos explícitos.

## Arquitectura candidata
1. Inventario CPU, RAM, GPU/VRAM y almacenamiento.
2. Matriz de modelos por hardware, quant, contexto, licencia, tamaño y rendimiento.
3. Evaluar llama.cpp + GGUF como primera línea, no decisión irreversible.
4. Router determinista por tarea, privacidad y presupuesto.
5. RAG local; evaluar SQLite FTS5 antes de agregar base vectorial.
6. Biblioteca Markdown compatible con Obsidian.
7. Memoria local editable/exportable.
8. Modo offline/online explícito.

## Flujo de referencia

El diagrama describe el objetivo, no una implementación existente:

```mermaid
flowchart TD
    A[Solicitud del usuario] --> B[Router determinista]
    B --> C[Modelo local seleccionado]
    C --> D[Plan o llamada a herramienta propuesta]
    D --> E{Policy gate}
    E -->|Permitido| F[Executor aislado]
    E -->|Sensible| G[Aprobación humana]
    G -->|Aprobado| F
    G -->|Rechazado| H[Cancelar acción]
    F --> I[Registro auditable]
    H --> I
    C <--> J[RAG local / fuentes]
    I --> K[Respuesta y citas]
```

## Seguridad
- No ejecutar salida del modelo directamente en shell.
- Separar planner, policy gate y executor.
- Herramientas allowlist con argumentos tipados.
- Usuario sin privilegios y sandbox.
- Red desactivada por defecto en modo offline.
- Aprobación humana para shell, instalaciones, borrados, red y escritura externa.
- Defensa contra prompt injection en documentos y resultados externos.
- Límites de CPU/RAM/tiempo.
- Logs auditables sin secretos.
- Mostrar origen, tamaño, licencia, checksum y espacio antes de descargar modelos.
- Nunca incluir IA en la instalación base por defecto.

## Pendientes
- [ ] Requisitos mínimos y matriz de modelos.
- [ ] Evaluar motores locales y licencias.
- [ ] Diseñar router y policy gate.
- [ ] Prototipo RAG con citas.
- [ ] Memoria editable.
- [ ] Pruebas de aislamiento y prompt injection.
- [ ] Instalador opcional.
