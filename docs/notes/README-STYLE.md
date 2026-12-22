# Convención visual y sintaxis de documentación

**Fecha:** 2026-12-22  
**Área:** README, notas permanentes y documentación visual  
**Estado:** IMPLEMENTADO como convención documental; render visual pendiente de validar en GitHub móvil y desktop.

Esta nota fija el patrón para que futuros chats no tengan que redescubrir espaciado, jerarquía, capturas, GIFs y alternativas.

## 1. Jerarquía pública del README

El README principal mantiene exactamente tres toggles de primer nivel:

1. Comando para descargar la aplicación de terminal.
2. Prompt para continuar y mejorar las notas.
3. Notas.

No agregar acciones de USB, setup u otros módulos como nuevos bloques de primer nivel. Esos temas viven dentro de Notas.

## 2. Sintaxis fija para toggles

### Toggle estándar

Usar siempre esta forma:

```html
<details>
<summary><strong>01 · TÍTULO</strong><br><sub>Descripción breve y útil</sub></summary>

Contenido del bloque.

</details>

<br>
```

Reglas:
- Separar cada <code>&lt;details&gt;</code> hermano con una línea en blanco y <code>&lt;br&gt;</code> después de su cierre.
- El <code>&lt;br&gt;</code> queda fuera del bloque anterior y antes del siguiente toggle.
- No pegar un nuevo <code>&lt;summary&gt;</code> al contenido del toggle anterior.
- Usar numeración de dos dígitos dentro de cada grupo.
- El título va en <code>&lt;strong&gt;</code>; la descripción secundaria va en <code>&lt;sub&gt;</code>.
- No usar encabezados <code>&lt;h1&gt;</code>/<code>&lt;h2&gt;</code> dentro de <code>&lt;summary&gt;</code>.
- No meter CSS ni JavaScript: GitHub sanitiza o no ejecuta esos recursos en README.
- Mantener una sola columna y párrafos breves para lectura móvil.

### Toggle anidado

- Cada nivel representa una categoría más específica.
- No superar cuatro niveles de profundidad sin una razón concreta.
- Separar también los toggles hermanos anidados con <code>&lt;br&gt;</code>.
- Los toggles de alternativas van después de la selección actual, no mezclados en la descripción principal.

## 3. Patrón fijo para documentar componentes

Cada componente de escritorio debe seguir este orden:

1. Nombre y función.
2. Estado real: selección actual, paquete instalado, investigación o pendiente.
3. Descripción breve de cómo se usa.
4. Imagen o GIF cuando exista una fuente válida.
5. Ruta de configuración o instalador que demuestra el estado.
6. Toggle independiente **Alternativas**.
7. Enlaces a documentación upstream y autor de la referencia visual.

Estados:
- **IMPLEMENTADO:** está en código o en el instalador.
- **PROBADO:** se ejecutó una prueba real y se conserva evidencia.
- **PENDIENTE:** todavía no existe implementación/configuración.
- **INVESTIGACIÓN:** se está evaluando; no se debe presentar como instalado.
- **DESCARTADO:** se decidió no usar, con motivo registrado.

No confundir:
- Paquete instalado con servicio activo.
- Servicio activo con configuración visual terminada.
- Captura externa con captura propia.
- GIF de demostración con prueba del proyecto.
- Alternativa documentada con alternativa instalable.

## 4. Imágenes y GIFs

Orden de preferencia:
1. Captura propia del perfil real ejecutándose.
2. GIF propio grabado de una función real.
3. Captura/GIF de terceros con enlace visible al autor y fuente.
4. Concepto esquemático claramente etiquetado como concepto.

Reglas:
- Nunca presentar una captura externa como si fuera Linux Portable.
- Si no hay captura propia, escribir **CAPTURA PROPIA PENDIENTE** y, si ayuda, incluir una referencia externa etiquetada.
- Para cada imagen, incluir texto alternativo descriptivo.
- Enlazar la imagen o agregar un enlace cercano a su fuente/autor.
- Los GIFs deben demostrar una interacción o componente relevante, no ser decoración.
- No inventar assets ni rutas locales.
- Si una URL externa deja de funcionar, reemplazarla por una fuente verificada y registrar el cambio.
- Evitar fondos anime/otaku para el perfil base; la dirección visual elegida es simple, sobria y oscura.

## 5. Bloques copiables

- Los comandos deben ir en bloques de código con lenguaje correcto (<code>bash</code>, <code>powershell</code>, <code>text</code>).
- GitHub muestra controles de copiar para bloques de código.
- El prompt también debe ir en un bloque de código.
- Nunca inventar un comando para llenar el espacio.
- Mientras el Launcher no exista, mostrar un bloque <code>bash</code> con un comentario que diga que el comando está pendiente y no debe ejecutarse.
- Explicar claramente si un bloque no es ejecutable.

## 6. Alternativas

Cada componente tiene un toggle llamado **Alternativas** debajo de la selección actual.

Dentro de Alternativas, cada opción incluye:
- Nombre.
- Diferencia práctica respecto de la selección actual.
- Plataforma/compatibilidad relevante.
- Estado explícito.
- Captura/GIF o enlace de referencia cuando exista.
- Qué falta para que pueda considerarse instalable.

No numerar alternativas como segunda/tercera elección si el usuario no las priorizó. Presentarlas como opciones de evaluación hasta que exista una decisión.

## 7. Mantenimiento

- README muestra una versión visual resumida.
- <code>docs/notes/I3-RICE.md</code> es la fuente canónica del inventario y estado del rice.
- <code>docs/projects/DESKTOP.md</code> define alcance de instalación y selector de perfiles.
- Esta nota define la sintaxis/estilo común.
- Al modificar una convención, actualizar esta nota y <code>AGENTS.md</code> / <code>AI-PROMPT.md</code>.
