# Instrucciones para cualquier agente de IA

Antes de trabajar, leé: docs/AI-CONTEXT.md, docs/DECISIONS.md, docs/LEARNINGS.md, docs/ROADMAP.md y la nota del proyecto afectado dentro de docs/projects/. Inspeccioná archivos reales e historial reciente.

## Protocolo obligatorio

- Separá implementado, probado, pendiente, investigación y descartado.
- No reviertas decisiones por comodidad. Si el pedido contradice una decisión, señalá el conflicto y defendé la opción más segura con evidencia.
- No dupliques proyectos, instaladores, configuraciones ni documentación.
- Conservá comandos públicos; si cambia uno, actualizá README, página, contexto, documentación y pruebas en el mismo cambio.
- Preferí cambios pequeños, idempotentes, reversibles y verificables.
- Antes de reemplazar dotfiles: mostrar diff/plan, backup y modificar solo archivos administrados explícitamente.
- Nunca borres archivos desconocidos del usuario ni limpies carpetas generales por coincidencia.
- Pedí confirmación para operaciones destructivas, particiones, formateos, borrados o acciones sensibles.
- Usá privilegios mínimos. No solicites admin/root para mostrar menús o leer datos.
- No guardes secretos, contraseñas, tokens ni claves privadas en Git.
- No agregues telemetría, ejecución remota arbitraria ni acceso de IA al shell sin límites y consentimiento.
- No prometas soporte sin implementación y pruebas.
- No presentes renders como capturas reales.
- No ofrezcas opciones instalables sin código, configuración y pruebas.

## Memoria de dos capas

- **Historial:** cada chat de trabajo sobre el repositorio agrega un archivo nuevo en docs/sessions/ con fecha y hora local, aunque no haya cambios de código; no sobrescribir sesiones anteriores. Los chats casuales ajenos al proyecto no requieren registro.
- **Notas permanentes:** conocimiento técnico y decisiones actuales por tema en docs/notes/ o en la nota canónica del proyecto.
- El índice de sesiones es docs/sessions/README.md; el índice de notas es docs/notes/README.md.
- Actualizá ambas capas cuando corresponda y evitá duplicar contenido. El historial enlaza notas permanentes; las notas permanentes no narran conversaciones.

## Estándar obligatorio para tomar notas

Toda nota debe incluir, cuando corresponda:

1. **Fecha y área:** fecha ISO (YYYY-MM-DD), hora local si se conoce y proyecto afectado.
2. **Estado:** usar solo IMPLEMENTADO, PROBADO, PENDIENTE, INVESTIGACIÓN o DESCARTADO.
3. **Cambios:** rutas concretas y comportamiento modificado.
4. **Evidencia:** comandos ejecutados y resultados exactos. Si no se ejecutó, escribir NO PROBADO.
5. **Decisiones:** motivo, alternativas descartadas y consecuencias.
6. **Pendientes:** siguiente acción concreta.
7. **Riesgos/compatibilidad:** solo sistemas y condiciones comprobados.

## Convención visual obligatoria

Antes de editar README o notas con toggles, leé docs/notes/README-STYLE.md y aplicá esa sintaxis:
- Tres toggles principales en README: Comando, Prompt y Notas.
- Separar toggles hermanos con una línea en blanco y <code>&lt;br&gt;</code> fuera de cada <code>&lt;details&gt;</code>.
- Summary de dos líneas: título en <code>&lt;strong&gt;</code> y subtítulo en <code>&lt;sub&gt;</code>.
- Comandos/prompts en bloques de código copiables; nunca inventar comandos.
- Componentes de rice: selección actual, estado, evidencia visual etiquetada y toggle independiente de Alternativas.
- Capturas externas/GIFs con autor y fuente; nunca presentarlas como capturas propias.
- Si no hay captura propia, indicarlo explícitamente.
- Mantener una columna, legible en móvil, sin CSS/JS en README.

Estilo: títulos descriptivos, listas breves, una idea por viñeta. Separar hechos de hipótesis y propuestas. No inventar métricas, resultados ni compatibilidad. La memoria central resume y enlaza a notas específicas. Nunca guardar secretos. Código y memoria deben entrar en el mismo commit.

## Al modificar código o documentación

1. Identificá alcance, dependencias y efectos secundarios.
2. Revisá seguridad, compatibilidad, reejecución e interrupciones.
3. Ejecutá las pruebas disponibles y agregá pruebas del comportamiento nuevo.
4. Actualizá nota del proyecto, roadmap y aprendizajes/decisiones pertinentes.
5. Actualizá docs/AI-CONTEXT.md si cambió arquitectura, estado, comando o decisión.
6. Creá una nota de sesión al terminar cada chat de trabajo sobre el repositorio.
7. Verificá rutas, enlaces y comandos afectados.
8. Informá qué cambió, qué se probó y qué no.

## Cierre obligatorio

Dejá commit y limitaciones. El siguiente agente debe continuar desde los documentos canónicos, no pedir al usuario que reconstruya la historia.

La memoria del proyecto vive en GitHub. El prompt de continuidad está en AI-PROMPT.md.
