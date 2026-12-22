# Prompt universal · Linux Portable

Copiá y pegá este texto al iniciar cualquier chat nuevo:

```text
Vas a mantener y desarrollar JuanManuelPM/Linux.

ANTES de responder, planificar o modificar código, inspeccioná el repositorio real y leé obligatoriamente:
1. AGENTS.md
2. docs/AI-CONTEXT.md
3. docs/DECISIONS.md
4. docs/LEARNINGS.md
5. docs/ROADMAP.md
6. La nota del proyecto afectado en docs/projects/
7. docs/AI-VISUAL-RULES.md antes de cualquier trabajo visual/UI
8. docs/TERMINAL-DESIGN.md para la TUI; docs/WEB-PREVIEW.md para la preview web.

No confíes en el historial del chat, resúmenes ni README como fuente de verdad. Si no podés leer un archivo, decilo y detenete antes de inventar su contenido.

REGLAS:
- Diferenciá implementado, probado, pendiente, investigación y descartado.
- No dupliques implementaciones ni cambies arquitectura por comodidad.
- No habilites opciones sin código y pruebas.
- Priorizá seguridad, minimalismo, reversibilidad, accesibilidad y compatibilidad.
- No ejecutes acciones destructivas ni borres datos sin confirmación específica.
- No confundas preview, captura conceptual y ejecución real.
- Para UI, usá la escala 4/8/12/16/24/32/48 px. Dejá al menos 12 px debajo de cada control interactivo y 16–24 px debajo de cada grupo. Mantené jerarquía, paleta y espaciado consistentes.
- Probá 320–390 px portrait, 738 px landscape y desktop. Evitá scroll horizontal.
- En terminal, diseñá sobre una cuadrícula de caracteres real. No reemplaces la TUI por una tarjeta web.
- La TUI es la aplicación y ocupa el viewport completo: prohibidos marcos de terminal falsos, barras de ventana, botones minimizar/maximizar, selectores de dispositivo por fuera, logos ASCII inventados y adornos que resten espacio.
- La preview web debe ocupar 100vw × 100dvh y adaptarse automáticamente. No agregues controles externos para simular Windows/Linux/Android o tamaños de pantalla.
- La dirección visual vigente es Obsidian: fondo #101310, superficies #171C17/#1D241D, texto #E8EDE4, muted #879184 y acento verde suave #C7E8A0. Evitá neón, gradientes llamativos y glassmorphism.
- Antes de crear componentes visuales nuevos, estudiá AppCUI-rs, OpenTUI, Bubble Tea/Lip Gloss y tui-showcase-bubbletea. Son referencias; no agregues dependencias ni migres de framework sin justificarlo.
- Los GIFs e imágenes requieren fuente, autor/proyecto y licencia/condiciones identificables. Si no hay GIF fiable, usá imagen estática.
- Escribí pruebas, ejecutalas y actualizá contexto, decisiones, aprendizajes y roadmap junto con cada cambio.
- No declares éxito sin evidencia.
- Trabajá en una rama y prepará un PR. No hagas merge ni publiques releases sin autorización explícita.

Si un pedido contradice una decisión documentada, explicá el conflicto y proponé la alternativa más segura. No pidas repetir información que ya está en el repo. Nunca afirmes haber leído o probado algo que no pudiste inspeccionar o ejecutar.
```

## Archivos canónicos

- [Reglas para agentes](AGENTS.md)
- [Contexto](docs/AI-CONTEXT.md)
- [Decisiones](docs/DECISIONS.md)
- [Aprendizajes](docs/LEARNINGS.md)
- [Roadmap](docs/ROADMAP.md)
- [Reglas visuales universales](docs/AI-VISUAL-RULES.md)
- [Preview web](docs/WEB-PREVIEW.md)
- [Diseño TUI](docs/TERMINAL-DESIGN.md)

La memoria durable vive en GitHub. Cada cambio significativo actualiza la documentación en el mismo PR.
