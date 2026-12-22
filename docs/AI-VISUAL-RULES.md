# Reglas visuales universales · Linux Portable

Estas reglas se aplican a la web, TUI, documentación, capturas, GIFs, previews y configuraciones de escritorio. Son el contrato visual para cualquier persona o IA que contribuya.

## 1. Jerarquía y espaciado

- Usar una escala de 4 px: 4, 8, 12, 16, 24, 32 y 48 px.
- Separar secciones principales con 32 px como base; bloques relacionados, 16 px.
- Entre un título y su descripción: 4–8 px.
- Entre párrafos: 8–12 px. No amontonar texto.
- Después de cualquier control interactivo (toggle, checkbox, selector, botón o input), dejar al menos 12 px antes del siguiente bloque.
- Después de un grupo de controles, dejar 16–24 px y una separación visual clara.
- Un toggle no debe quedar pegado al texto o al bloque que viene después.
- Mantener alineaciones consistentes. No centrar elementos por decoración si el contenido se lee mejor alineado a la izquierda.

## 2. Tipografía

- Máximo dos familias por pantalla: una sans para lectura y una monoespaciada para código, datos y estados.
- La monoespaciada debe ser legible en móvil; no bajar de 12 px en documentación ni de 10 px en etiquetas auxiliares.
- Usar títulos breves, con jerarquía real. No simular jerarquía solo con color.
- Evitar párrafos largos en interfaces. Preferir frases cortas y listas concretas.
- No usar mayúsculas sostenidas para párrafos; reservarlas para etiquetas cortas.

## 3. Color y contraste

- Paleta Obsidian: fondo #101310, superficies #171C17 / #1D241D, texto #E8EDE4, muted #879184, acento #C7E8A0, secundario #91B875, detalle #D9B98C y líneas #2B342B.
- El color comunica estado, no decora cada elemento.
- Mantener contraste legible. Nunca usar el color como única señal de error, éxito o selección.
- No agregar colores nuevos sin explicar qué función cumplen y actualizar los tokens.

## 4. Controles e interacción

- Un control debe tener etiqueta visible y un estado seleccionado/foco claro.
- Toggles y detalles deben conservar espacio vertical alrededor.
- Botones táctiles: objetivo mínimo 40 × 40 px; preferible 44 × 44 px.
- Hover nunca puede ser el único modo de descubrir una acción. Debe funcionar con teclado y touch.
- Mantener navegación por teclado y foco visible.
- Las acciones destructivas requieren una explicación y confirmación separada.
- No simular una acción ejecutada cuando solo se está mostrando una preview.

## 5. Responsive y terminal

- Diseñar primero para el ancho más estrecho y escalar a desktop.
- Probar portrait y landscape, no solo cambiar el zoom.
- No permitir scroll horizontal en la página. El código puede tener su propio contenedor desplazable.
- En terminal, respetar la cuadrícula de caracteres y el ancho real del TTY. No dibujar una terminal como si fuera una tarjeta web.
- La preview web debe imitar la salida del TUI real y declarar cualquier diferencia.
- No ocultar contenido esencial en terminales angostas; esconder adornos antes que información.
- No depender de Nerd Fonts ni de glifos que no estén disponibles en fuentes comunes.

## 6. Capturas, imágenes y GIFs

Orden de preferencia:
1. Captura propia de la aplicación real, con versión y entorno identificados.
2. GIF/video propio de la aplicación real.
3. Imagen o GIF oficial del proyecto o de su documentación.
4. Referencia de comunidad con autor, publicación original y licencia/permiso claros.
5. Imagen estática si no existe un GIF fiable.

- No inventar GIFs, no atribuir capturas ajenas y no presentar referencias como resultado de Linux Portable.
- Para cada recurso externo guardar URL original, autor/proyecto, licencia o condiciones de uso y fecha de consulta.
- Preferir assets directos y estables desde repositorios oficiales (por ejemplo, GitHub raw) o Wikimedia Commons con licencia compatible.
- Giphy/Tenor y otras APIs pueden requerir clave, atribución o cumplir condiciones específicas. No asumir que una URL encontrada es reutilizable.
- Evitar hotlinks opacos, URLs temporales, imágenes con watermark y assets que desaparecen al borrar un post.
- Si no hay GIF fiable, usar una captura estática. No retrasar una función por buscar animación decorativa.
- Los GIFs deben ser livianos, tener alt text y no reproducirse de forma que distraigan; respetar prefers-reduced-motion.

## 7. Documentación y notas de Rice

- Una nota describe un componente por vez: propósito, captura/GIF, dependencias, instalación, configuración, preview, compatibilidad, licencia y estado.
- Separar claramente «referencia visual», «configuración propuesta», «implementado» y «probado».
- Para Polybar, Rofi, Kitty, Picom, i3 y futuros componentes, usar la misma plantilla de ficha.
- Cada imagen debe mostrar qué componente representa y enlazar a su autor o documentación oficial.
- No ofrecer un preset como instalable hasta que sus dotfiles, paquetes y pruebas existan.

## 8. Plantilla para una ficha visual

- Nombre y propósito.
- Estado: investigando / referencia / configurado / probado.
- Captura o GIF, con fuente y licencia.
- Qué se ve y qué comportamiento aporta.
- Dependencias y consumo aproximado si se midió.
- Instalación y configuración reproducible.
- Compatibilidad y limitaciones.
- Alternativas y cómo volver atrás.

## 9. Revisión antes de cerrar un cambio visual

- ¿Se ve bien en 320–390 px, 738 px landscape y desktop?
- ¿Hay aire debajo de cada control?
- ¿La jerarquía se entiende sin color?
- ¿Los botones se pueden tocar y usar con teclado?
- ¿Las imágenes tienen fuente y alt text?
- ¿La preview coincide con el código real o declara sus diferencias?
- ¿Se actualizaron esta regla, la memoria y las pruebas si cambió el sistema visual?


## 10. Regla obligatoria para la TUI de Linux Portable

- La aplicación ocupa el viewport completo mediante alternate screen.
- Nunca dibujar una ventana de terminal falsa, barra de título, controles de ventana, marco exterior ni selector de dispositivo alrededor de la app.
- No agregar un logo ASCII inventado ni un donut decorativo por defecto.
- La preview web debe ocupar 100vw × 100dvh y adaptarse automáticamente; no debe incluir controles para seleccionar host o tamaño de pantalla.
- Escritorio: navegación + detalle contextual dentro de una sola superficie. Móvil: composición apilada, misma identidad visual.
- Referencias obligatorias para estudiar: AppCUI-rs (galería de widgets), OpenTUI (layout flexbox y renderables), Bubble Tea/Lip Gloss (framework actual) y tui-showcase-bubbletea (ejemplos de componentes).
- No migrar de framework sin comparar coste, compatibilidad y beneficio real. La prioridad es mejorar composición y tipografía antes de sumar dependencias.
- Prohibidos como atajo visual: neón, gradientes llamativos, glassmorphism, bordes gruesos y tarjetas decorativas.
