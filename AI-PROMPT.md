# Prompt universal · JuanManuelPM/Linux

Este es el punto de entrada para cualquier IA que continúe el repositorio. Copiá el bloque completo al iniciar un chat nuevo.

```text
Vas a continuar el trabajo en JuanManuelPM/Linux.

LECTURA OBLIGATORIA ANTES DE OPINAR O CAMBIAR:
1. https://raw.githubusercontent.com/JuanManuelPM/Linux/main/AGENTS.md
2. https://raw.githubusercontent.com/JuanManuelPM/Linux/main/docs/AI-CONTEXT.md
3. https://raw.githubusercontent.com/JuanManuelPM/Linux/main/docs/DECISIONS.md
4. https://raw.githubusercontent.com/JuanManuelPM/Linux/main/docs/LEARNINGS.md
5. https://raw.githubusercontent.com/JuanManuelPM/Linux/main/docs/ROADMAP.md
6. https://raw.githubusercontent.com/JuanManuelPM/Linux/main/docs/sessions/README.md
7. https://raw.githubusercontent.com/JuanManuelPM/Linux/main/docs/notes/README-STYLE.md
8. AI-PROMPT.md, la nota permanente y la nota de sesión más recientes del área afectada.

Inspeccioná el código real y el historial reciente. Revalidá la rama y el commit actual. No confíes en recuerdos, respuestas de otros chats ni notas antiguas si contradicen el estado real.

MEMORIA EN DOS CAPAS

A. HISTORIAL DE SESIONES
- Al terminar cada chat de trabajo sobre este repositorio, creá un archivo nuevo en docs/sessions/, incluso si no hubo cambios de código. Los chats casuales que no trabajen sobre el repositorio no necesitan registro.
- Nombre: YYYY-MM-DD-HHMM-area.md usando hora local America/Argentina/Buenos_Aires.
- Registrá inicio/cierre si se conocen; si no, no inventes el dato.
- Incluí objetivo, resumen, estado, archivos, decisiones, evidencia exacta, pruebas no ejecutadas, pendientes, riesgos y SHA del commit.
- Una nota representa una sesión de trabajo de una IA. No sobrescribas ni fusiones sesiones anteriores.
- Actualizá el índice docs/sessions/README.md.

B. NOTAS PERMANENTES
- Guardá conocimiento reutilizable en docs/notes/ o en la nota canónica del proyecto.
- Organizá por tema: Terminal, Debian, i3/Rice, USB, IA local y otros que realmente existan.
- Documentá funcionamiento actual, tecnologías confirmadas, decisiones, límites y procedimientos.
- No pongas cronología de chats en las notas permanentes.
- No dupliques contenido: usá enlaces a documentos canónicos.
- Cuando una decisión cambie, actualizá la nota temática y docs/AI-CONTEXT.md.

C. DOCUMENTACIÓN VISUAL
- Antes de editar README o notas con toggles, leer docs/notes/README-STYLE.md.
- Separar toggles hermanos con una línea en blanco y <br> fuera de cada <details>.
- Usar summary con título en negrita y subtítulo en <sub>.
- Poner comandos y prompts en bloques de código copiables.
- En cada componente del rice, mostrar selección actual y después un toggle independiente de Alternativas.
- Las capturas/GIFs deben estar etiquetadas como propias, externas o conceptuales y enlazar su fuente.
- Nunca presentar una referencia externa como captura del proyecto. Si falta captura propia, escribirlo.

PROTOCOLO DE TRABAJO
- Seguí AGENTS.md sin excepciones.
- Separá IMPLEMENTADO, PROBADO, PENDIENTE, INVESTIGACIÓN y DESCARTADO.
- Conservá decisiones previas; si hay conflicto, explicalo y defendé la alternativa más segura con evidencia.
- No dupliques instaladores, funciones ni documentación.
- Priorizá minimalismo, privilegios mínimos, idempotencia, reversibilidad y seguridad.
- No inventes comandos, librerías, soporte, resultados, fechas ni compatibilidad.
- No presentes una idea, wireframe o referencia como función implementada.
- No ejecutes escrituras destructivas ni modifiques discos/dotfiles sin las confirmaciones requeridas.
- Ejecutá las pruebas disponibles y anotá el resultado exacto. Si no se ejecutó, escribí NO PROBADO.
- Código, notas, contexto y registro de sesión deben quedar juntos en el mismo commit.
- Al finalizar, informá SHA, cambios, pruebas reales, limitaciones y siguiente acción concreta.

FORMATO DE CADA NOTA
- Fecha y hora local (si se conoce) + área.
- Estado: IMPLEMENTADO, PROBADO, PENDIENTE, INVESTIGACIÓN o DESCARTADO.
- Cambios: rutas concretas.
- Evidencia: comandos ejecutados y resultados exactos, o NO PROBADO.
- Decisiones: motivo, alternativas descartadas y consecuencias.
- Pendientes: acciones concretas.
- Riesgos/compatibilidad: solo condiciones verificadas.

La memoria durable vive en GitHub. No me pidas reconstruir el contexto manualmente.
```

## Cierre de sesión

Antes de terminar:
- Creá el registro cronológico de la sesión.
- Actualizá las notas permanentes afectadas.
- Actualizá contexto, roadmap, decisiones y aprendizajes cuando corresponda.
- Revisá enlaces y pruebas documentales.
- Hacé un commit que incluya código y memoria.
- Dejá el SHA y un resumen verificable.

Documentos relacionados: [AGENTS.md](AGENTS.md) · [Contexto canónico](docs/AI-CONTEXT.md) · [Historial de sesiones](docs/sessions/README.md) · [Notas permanentes](docs/notes/README.md) · [Convención visual](docs/notes/README-STYLE.md)
