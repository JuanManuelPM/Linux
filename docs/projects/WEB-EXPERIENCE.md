# Experiencia web y protocolo de documentación

**Fecha:** 2026-12-22  
**Área:** Landing pública, prompts de continuidad y documentación para agentes.

## Estado

- **IMPLEMENTADO:** rediseño de index.html con jerarquía visual, grupos de Extras separados, subsecciones anidadas y bloques de copiar.
- **IMPLEMENTADO:** prompt universal con reglas de lectura y formato común para tomar notas.
- **PENDIENTE:** revisar el diseño en navegadores y tamaños reales de teléfono/desktop; confirmar GitHub Pages activo.
- **NO PROBADO:** apariencia en dispositivos físicos y funcionamiento del portapapeles en todos los navegadores.

## Decisiones visuales

- La ruta principal permanece corta: USB, instalar Debian y configurar Debian.
- Extras se organiza en toggles independientes con espacio vertical y títulos/subtítulos.
- Enlaces relacionados se agrupan en pequeños grupos, no como una lista larga sin jerarquía.
- Comandos y prompts usan bloques monoespaciados con botón de copiar persistente.
- Una columna para instrucciones esenciales en móvil.
- Sin dependencias externas, frameworks, fuentes remotas ni telemetría.
- El prompt es texto seleccionable y copiable; no se oculta dentro de un enlace.

## Estándar común para notas de IA

Cada nota debe incluir:
1. Fecha ISO y área/proyecto.
2. Estado explícito: IMPLEMENTADO, PROBADO, PENDIENTE, INVESTIGACIÓN o DESCARTADO.
3. Archivos/rutas concretas modificadas.
4. Evidencia exacta: comandos y resultados; usar **NO PROBADO** cuando corresponda.
5. Decisiones con motivos y alternativas descartadas.
6. Pendientes accionables.
7. Riesgos y compatibilidad realmente comprobados.

### Estilo

- Markdown simple, títulos descriptivos, listas cortas y una idea por viñeta.
- Separar hechos, decisiones, hipótesis y propuestas.
- No inventar métricas, compatibilidad, resultados, fechas ni enlaces.
- La memoria central resume y enlaza; la nota del proyecto conserva el detalle.
- Código y memoria se actualizan en el mismo commit.
- No guardar secretos ni datos sensibles.

## Pruebas requeridas

- Validar HTML y JavaScript.
- Comprobar IDs únicos y referencias de botones de copiar.
- Comprobar enlaces relativos y comandos públicos.
- Revisar responsive en viewport móvil y escritorio.
- Probar el botón de copiar en contexto seguro y fallback cuando sea posible.
- No declarar prueba visual o de dispositivo si no se ejecutó.

## Evidencia de esta revisión

- Inspeccionados: index.html, AI-PROMPT.md, README.md, docs/AI-CONTEXT.md, docs/DECISIONS.md, docs/LEARNINGS.md, docs/ROADMAP.md, docs/TERMINAL-DESIGN.md y workflows CI/Pages.
- Historial de index.html: cambios recientes de simplificación de entrada pública y organización del dashboard; se conserva el contenido de proyectos y se reorganiza su presentación.
- Pruebas locales: pendientes de ejecución en esta sesión; no declarar el HTML validado hasta correrlas.
