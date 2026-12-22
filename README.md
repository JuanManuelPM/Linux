# Linux Portable

<sub>UN SOLO PUNTO DE ENTRADA · TERMINAL · NOTAS VIVAS</sub>

---

<details>
<summary><strong>01 · COMANDO PARA DESCARGAR LA APLICACIÓN DE TERMINAL</strong></summary>

<blockquote>
<strong>EN DESARROLLO · TODAVÍA NO DISPONIBLE</strong>

El Launcher universal todavía no tiene un comando de descarga funcional. Este espacio queda reservado para el único punto de entrada de la aplicación.

No uses los comandos de USB Preparer ni Linux Setup como reemplazo: son herramientas separadas y no abren el Launcher. Tampoco se declara soporte de Android/Termux hasta que exista una implementación probada.
</blockquote>

Cuando el Launcher esté implementado, acá va a aparecer el comando de entrada y sus instrucciones mínimas.

</details>

<br>

<details>
<summary><strong>02 · PROMPT PARA CONTINUAR Y MEJORAR LAS NOTAS</strong></summary>

Copiá este prompt completo al abrir un chat nuevo. La IA debe leer el estado actual del repositorio antes de tocar nada y dejar registro para la siguiente sesión.

```text
Vas a continuar el trabajo en JuanManuelPM/Linux.

PRIMERO, LEÉ EL REPOSITORIO VIVO:
- https://raw.githubusercontent.com/JuanManuelPM/Linux/main/AGENTS.md
- https://raw.githubusercontent.com/JuanManuelPM/Linux/main/docs/AI-CONTEXT.md
- https://raw.githubusercontent.com/JuanManuelPM/Linux/main/AI-PROMPT.md
- https://raw.githubusercontent.com/JuanManuelPM/Linux/main/docs/DECISIONS.md
- https://raw.githubusercontent.com/JuanManuelPM/Linux/main/docs/LEARNINGS.md
- https://raw.githubusercontent.com/JuanManuelPM/Linux/main/docs/ROADMAP.md
- https://raw.githubusercontent.com/JuanManuelPM/Linux/main/docs/sessions/README.md
- La nota permanente y la nota de sesión más recientes del área afectada.

Después inspeccioná el código real, el historial reciente y el estado de GitHub. No confíes en recuerdos, resúmenes de chat ni documentación vieja si contradicen el código.

MEMORIA EN DOS CAPAS:
1. HISTORIAL: al terminar cada sesión significativa, creá una nota nueva en docs/sessions/ con fecha y hora local (America/Argentina/Buenos_Aires). Registrá objetivo, resumen, archivos, decisiones, evidencia exacta, pruebas no ejecutadas, pendientes, riesgos y commit. No reescribas sesiones anteriores.
2. NOTAS PERMANENTES: actualizá docs/notes/ o la nota canónica del proyecto cuando aparezca conocimiento reutilizable. Organizá por tema (por ejemplo Terminal, Debian, i3/Rice, USB e IA local). Estas notas describen cómo funciona algo y sus decisiones actuales, no la cronología de una conversación.

REGLAS:
- Seguí AGENTS.md. Usá solo los estados IMPLEMENTADO, PROBADO, PENDIENTE, INVESTIGACIÓN o DESCARTADO.
- Separá hechos, decisiones, hipótesis y propuestas.
- Inspeccioná antes de cambiar; no dupliques funciones ni documentación.
- Priorizá cambios mínimos, seguros, reversibles y verificables.
- No inventes comandos, soporte, resultados, horarios ni compatibilidad.
- No ejecutes operaciones destructivas ni modifiques discos/dotfiles sin las confirmaciones y protecciones definidas.
- Ejecutá las pruebas disponibles. Si no se ejecutaron, escribí NO PROBADO.
- Actualizá en el mismo cambio la memoria central, la nota de proyecto, decisiones/aprendizajes/roadmap que correspondan y el registro de sesión.
- Al cerrar, dejá un commit y un resumen corto con SHA, cambios, pruebas reales y pendientes.

La memoria durable vive en GitHub. No me hagas reconstruir el contexto a mano.
```

[Prompt universal completo](AI-PROMPT.md) · [Reglas para agentes](AGENTS.md)

</details>

<br>

<details>
<summary><strong>03 · NOTAS</strong></summary>

<sub>CONOCIMIENTO PERMANENTE Y REGISTRO CRONOLÓGICO · DOS CAPAS, SIN MEZCLARLAS</sub>

<details>
<summary><strong>01 · Historial de sesiones</strong><br><sub>Qué hizo cada IA, cuándo, por qué y qué dejó pendiente</sub></summary>

Cada chat de trabajo sobre este repositorio termina con su propio archivo, aunque no haya cambios de código. Los registros son cronológicos e inmutables: una sesión nueva agrega una nota, no reescribe las anteriores.

- [Índice del historial](docs/sessions/README.md)
- [Sesión: estructura inicial de memoria y README · 2026-12-22](docs/sessions/2026-12-22-1850-readme-and-memory.md)

</details>

<br>

<details>
<summary><strong>02 · Terminal y Launcher</strong><br><sub>Interfaz, tecnologías, arquitectura y comandos</sub></summary>

- [Nota permanente: Terminal](docs/notes/TERMINAL.md)
- [Diseño detallado de terminal](docs/TERMINAL-DESIGN.md)

Estado actual: existe un prototipo de presentación en PowerShell. El menú universal y el comando único todavía están pendientes.

</details>

<br>

<details>
<summary><strong>03 · Debian y Linux Setup</strong><br><sub>Distribución base, instalación y paquetes</sub></summary>

- [Nota permanente: Debian](docs/notes/DEBIAN.md)
- [Proyecto Linux Setup y desktop](docs/projects/DESKTOP.md)

Debian 13 es la única distribución objetivo del setup actual. El instalador configura un perfil i3 inicial; no es todavía un actualizador declarativo.

</details>

<br>

<details>
<summary><strong>04 · i3 y Rice</strong><br><sub>Window manager, barra, launcher y personalización</sub></summary>

- [Nota permanente: i3 / Rice](docs/notes/I3-RICE.md)
- [Perfiles y criterios de desktop](docs/projects/DESKTOP.md)

El perfil base documentado usa i3 sobre X11. Los presets visuales y el selector editable siguen pendientes.

</details>

<br>

<details>
<summary><strong>05 · USB Preparer</strong><br><sub>Ventoy, ISO Debian y seguridad de discos</sub></summary>

- [Nota del proyecto USB Preparer](docs/projects/USB-PREPARER.md)
- [Guía técnica](usb-preparer/README.md)
- [Modelo de seguridad](usb-preparer/SAFETY-MODEL.md)

Es un módulo independiente, no el producto principal ni el Launcher.

</details>

<br>

<details>
<summary><strong>06 · IA local</strong><br><sub>Modelos, RAG, memoria y ejecución segura</sub></summary>

- [Nota del proyecto IA local](docs/projects/LOCAL-AI.md)

Estado: planificación. No existe todavía un agente local instalable.

</details>

<br>

<details>
<summary><strong>07 · Decisiones, aprendizajes y roadmap</strong><br><sub>Reglas compartidas y trabajo pendiente</sub></summary>

- [Contexto canónico](docs/AI-CONTEXT.md)
- [Decisiones](docs/DECISIONS.md)
- [Aprendizajes](docs/LEARNINGS.md)
- [Roadmap](docs/ROADMAP.md)
- [Índice de notas permanentes](docs/notes/README.md)

</details>

</details>

---

[Repositorio en GitHub](https://github.com/JuanManuelPM/Linux)
