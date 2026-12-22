# Experiencia web y protocolo de documentación

**Fecha:** 2026-12-22  
**Área:** README, continuidad entre chats y documentación para agentes.

## Estado

- **IMPLEMENTADO:** README reorganizado en tres toggles principales: Comando, Prompt y Notas.
- **IMPLEMENTADO:** prompt universal actualizado para exigir lectura del historial y notas permanentes.
- **IMPLEMENTADO:** estructura inicial docs/sessions/ y docs/notes/ con índices y notas temáticas.
- **PENDIENTE:** implementar y probar el Launcher universal; el toggle Comando permanece explícitamente sin comando.
- **PENDIENTE:** revisar el README en GitHub desde navegador móvil y desktop.
- **NO PROBADO:** render visual real en GitHub, experiencia física móvil y uso del portapapeles.

## Estructura pública del README

1. Comando para descargar la aplicación de terminal: espacio reservado; no mostrar comandos de módulos como sustitutos.
2. Prompt para continuar: prompt copiable, con enlace a AI-PROMPT.md.
3. Notas: toggle raíz con sub-toggles espaciados por área.

## Memoria en dos capas

### Historial de sesiones

- Ubicación: docs/sessions/.
- Un archivo nuevo por cada chat de trabajo sobre el repositorio, incluso si no hubo cambios de código.
- Nombre: YYYY-MM-DD-HHMM-area.md, hora local America/Argentina/Buenos_Aires.
- No sobrescribir registros anteriores.
- Cada nota incluye objetivo, resumen, estado, cambios, evidencia, decisiones, pendientes, riesgos y commit.
- El índice cronológico vive en docs/sessions/README.md.

### Notas permanentes

- Ubicación: docs/notes/ y docs/projects/.
- Describen arquitectura y funcionamiento actual, tecnologías confirmadas, decisiones, límites y procedimientos.
- No narran conversaciones ni duplican el historial.
- El índice temático vive en docs/notes/README.md.

## Estándar común para notas de IA

Cada nota debe incluir:
1. Fecha ISO y hora local cuando se conozca.
2. Estado explícito: IMPLEMENTADO, PROBADO, PENDIENTE, INVESTIGACIÓN o DESCARTADO.
3. Archivos/rutas concretas modificadas.
4. Evidencia exacta; usar **NO PROBADO** cuando corresponda.
5. Decisiones con motivos y alternativas descartadas.
6. Pendientes accionables.
7. Riesgos y compatibilidad realmente comprobados.

### Estilo

- Markdown simple, títulos descriptivos, listas cortas y una idea por viñeta.
- Separar hechos, decisiones, hipótesis y propuestas.
- No inventar métricas, compatibilidad, resultados, fechas ni enlaces.
- La memoria central resume y enlaza; la nota temática conserva el detalle.
- La nota de sesión conserva la cronología.
- Código y memoria se actualizan en el mismo commit.
- No guardar secretos ni datos sensibles.

## Evidencia de esta revisión

- Inspeccionados: README.md, AI-PROMPT.md, AGENTS.md, docs/AI-CONTEXT.md, docs/DECISIONS.md, docs/LEARNINGS.md, docs/ROADMAP.md, docs/TERMINAL-DESIGN.md, ui/powershell/terminal.ps1, install.sh y notas de USB, Desktop e IA local.
- HEAD revisado: bb70decd256646f50d363748a8258678c5ec73a2.
- Hora de cierre registrada en el log de sesión.
- **NO PROBADO:** render real en GitHub, dispositivos físicos, automatización multi-IA.
