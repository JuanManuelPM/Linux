# Web Preview · immersive TUI

La preview debe sentirse como **una única aplicación a pantalla completa**, no como una web que muestra una terminal dentro de una tarjeta.

## Reglas obligatorias
- Ocupar el 100% del viewport (100vw × 100dvh).
- Sin selector de sistema operativo o dispositivo, marco de terminal, barra de ventana ni controles por fuera de la aplicación.
- No dibujar una terminal dentro de otra terminal.
- Adaptación automática: escritorio con navegación y detalle; móvil con navegación y detalle apilados.
- Misma paleta y jerarquía en todos los tamaños.
- Sin logos inventados, ASCII art decorativo ni adornos que compitan con las acciones.
- Es una representación web de la TUI, no un binario ejecutable.

## Diseño visual vigente
- Fondo #101310; superficies #171C17 / #1D241D.
- Texto #E8EDE4; secundario #879184.
- Acento #C7E8A0; acento secundario #91B875; detalle #D9B98C.
- Líneas finas, selección suave, espacio negativo y transiciones discretas.
- Nada de gradientes brillantes, glassmorphism, neón ni tarjetas apiladas.

## Interacción
- Flechas arriba/abajo o J/K: mover selección.
- Enter: abrir/seleccionar.
- Q: representar cierre.
- Touch: tocar una acción.
- La preview nunca ejecuta scripts ni accede a discos.

## Verificación
1. Abrir a pantalla completa en desktop.
2. Probar móvil vertical y horizontal sin controles adicionales.
3. Verificar que no exista scroll horizontal ni contenido cortado.
4. Probar flechas, J/K, Enter, Q y touch.
5. Comparar con el binario Go real.
6. No declarar paridad hasta probar Windows Terminal, Linux y macOS.

La URL preferida será https://juanmanuelpm.github.io/Linux/preview/ cuando Pages esté habilitado. raw.githack es un visor externo temporal.