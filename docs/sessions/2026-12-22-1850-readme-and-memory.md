# Sesión · README y sistema de memoria

- **Fecha:** 2026-12-22
- **Hora local de cierre:** 18:53 (America/Argentina/Buenos_Aires, UTC-3)
- **Área:** README, continuidad entre chats y documentación
- **Estado:** IMPLEMENTADO

## Objetivo

Simplificar la portada de GitHub a tres toggles principales y establecer un sistema durable para que chats nuevos recuperen tanto la cronología como el conocimiento técnico.

## Cambios

- `README.md`: tres toggles principales: Comando, Prompt y Notas. El comando universal se muestra como no disponible hasta que exista y esté probado.
- `AI-PROMPT.md`: prompt universal con lectura obligatoria, memoria de dos capas y cierre de sesión.
- `AGENTS.md`: reglas para historial cronológico y notas permanentes.
- `docs/AI-CONTEXT.md`: arquitectura de memoria y nueva experiencia pública.
- `docs/DECISIONS.md`: D-006 actualizado; D-011 y D-014 registran la nueva estructura y separación de memorias.
- `docs/LEARNINGS.md`: L-014 y L-015 registran errores de jerarquía y memoria.
- `docs/ROADMAP.md`: documentación inicial marcada y validaciones pendientes.
- `docs/projects/WEB-EXPERIENCE.md`: especificación de README y memoria.
- `docs/notes/`: índice y notas permanentes de Terminal, Debian e i3/Rice.
- `docs/sessions/`: índice y este registro cronológico.

## Decisiones

- El Launcher universal no existe todavía; no se publica un comando ficticio.
- Los comandos actuales de USB y Linux Setup permanecen documentados como comandos de módulos, fuera del README principal.
- El historial no se sobrescribe; las notas permanentes se actualizan por tema.
- No se cambia `index.html`: el alcance solicitado es el README de GitHub.

## Evidencia

- HEAD inspeccionado antes del cambio: `bb70decd256646f50d363748a8258678c5ec73a2`.
- Se leyeron AGENTS.md, AI-CONTEXT.md, README.md, DECISIONS.md, LEARNINGS.md, ROADMAP.md, WEB-EXPERIENCE.md, TERMINAL-DESIGN.md, AI-PROMPT.md, notas de USB/Desktop/IA, index.html, terminal.ps1 e install.sh.
- **NO PROBADO:** render del README en GitHub móvil/desktop.
- **NO PROBADO:** validación automatizada de enlaces y render HTML de los toggles.
- **NO PROBADO:** pruebas en dispositivos físicos o validación del Launcher.

## Pendientes

- Verificar el README en GitHub desde teléfono y escritorio.
- Implementar el Launcher y publicar su comando únicamente después de pruebas reales.
- Ampliar las notas temáticas cuando se confirme tecnología o procedimiento nuevo.
- Validar que futuras sesiones de distintas IAs mantengan el formato.

## Riesgos y compatibilidad

- GitHub README admite `details/summary`; el render real todavía debe comprobarse.
- No se declara soporte nuevo de plataformas.
- No se modificaron scripts operativos ni discos.

## Commit

- Este registro forma parte del commit squash que integra la sesión en `main`; el SHA se consulta en el historial Git de este archivo.
