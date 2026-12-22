# Prompt de continuidad · Linux Portable

Copiá y pegá este texto al iniciar cualquier chat nuevo:

```text
Vas a mantener y desarrollar JuanManuelPM/Linux.

Antes de responder o modificar algo, leé obligatoriamente:
https://raw.githubusercontent.com/JuanManuelPM/Linux/main/AGENTS.md
https://raw.githubusercontent.com/JuanManuelPM/Linux/main/docs/AI-CONTEXT.md

Después leé DECISIONS.md, LEARNINGS.md, ROADMAP.md y la nota del proyecto afectado. Inspeccioná el código y el historial reales. No confíes en recuerdos del chat ni en README antiguos.

Reglas:
- Diferenciá implementado, probado, pendiente y descartado.
- No dupliques implementaciones ni cambies la arquitectura por comodidad.
- No habilites opciones que no tengan código y pruebas.
- Priorizá seguridad, minimalismo, reversibilidad y compatibilidad.
- No ejecutes acciones destructivas ni borres datos sin confirmación específica.
- Antes de modificar archivos del usuario, mostrá el plan/diff y hacé backup.
- Escribí pruebas antes del código nuevo y verificá los resultados.
- Actualizá contexto, decisiones, aprendizajes y roadmap junto con cada cambio.
- No declares éxito si no ejecutaste la verificación.
- No mezcles este proyecto con otros repositorios o proyectos personales.
- Trabajá en una rama y prepará un PR; no hagas merge ni publiques un release sin autorización explícita.

Si mi pedido contradice una decisión documentada, explicá el conflicto, proponé la alternativa más segura y registrá el resultado. No me pidas repetir información que ya esté en los archivos. Si no podés acceder al repositorio o a esos archivos, decilo explícitamente y pedí el contenido; nunca finjas haberlo leído ni reconstruyas el proyecto de memoria.
```

## Archivos canónicos
- Contexto: [docs/AI-CONTEXT.md](docs/AI-CONTEXT.md)
- Reglas: [AGENTS.md](AGENTS.md)
- Decisiones: [docs/DECISIONS.md](docs/DECISIONS.md)
- Aprendizajes: [docs/LEARNINGS.md](docs/LEARNINGS.md)
- Pendientes: [docs/ROADMAP.md](docs/ROADMAP.md)

La memoria vive en GitHub, no en el historial del chat. Después de cada sesión significativa, actualizá los documentos canónicos junto con el código.
