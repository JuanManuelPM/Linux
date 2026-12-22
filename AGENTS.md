# Instrucciones para cualquier agente de IA

Antes de trabajar, leé: docs/AI-CONTEXT.md, docs/DECISIONS.md, docs/LEARNINGS.md, docs/ROADMAP.md y la nota del proyecto afectado dentro de docs/projects/.

## Protocolo obligatorio

- Inspeccioná archivos reales e historial reciente. No confíes ciegamente en recuerdos, README ni respuestas anteriores.
- Separá claramente: implementado, probado, pendiente, investigación y descartado.
- No reviertas decisiones anteriores por comodidad. Si el pedido nuevo contradice una decisión, señalá el conflicto y defendé la opción más segura con evidencia.
- No dupliques proyectos, instaladores, configuraciones ni documentación.
- Mantené separados USB Preparer, instalación/configuración del escritorio e IA local.
- Conservá los comandos públicos. Si cambia uno, actualizá README, página, documentación y pruebas en el mismo cambio.
- Preferí cambios pequeños, idempotentes, reversibles y verificables.
- Antes de reemplazar dotfiles: mostrar diff/plan, hacer backup y modificar solo archivos administrados explícitamente.
- Nunca borres archivos desconocidos del usuario ni limpies carpetas generales por coincidencia de nombre.
- Pedí confirmación antes de operaciones destructivas, cambios de particiones, formateos, borrados o acciones sensibles.
- Usá privilegios mínimos. No solicites admin/root para mostrar menús o leer datos.
- No guardes secretos, contraseñas, tokens ni claves privadas en Git.
- No agregues telemetría, ejecución remota arbitraria ni acceso de IA al shell sin límites y consentimiento.
- No prometas soporte de un sistema operativo o distribución sin implementación y pruebas.
- No presentes renders como capturas reales. Atribuí las referencias externas.
- No ofrezcas opciones instalables sin código, configuración y pruebas.

## Al modificar código

1. Identificá alcance, dependencias y efectos secundarios.
2. Revisá seguridad, compatibilidad, reejecución e interrupciones.
3. Ejecutá las pruebas disponibles y agregá pruebas del comportamiento nuevo.
4. Actualizá nota de proyecto, roadmap y aprendizajes.
5. Actualizá docs/AI-CONTEXT.md si cambió arquitectura, estado, comando o decisión.
6. Verificá rutas, enlaces y comandos afectados.
7. Informá qué cambió, qué se probó y qué no.

La memoria del proyecto vive en GitHub. Si encontrás contradicciones, registralas, resolvelas con evidencia y actualizá todos los documentos afectados en el mismo cambio.
