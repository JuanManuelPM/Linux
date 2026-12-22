# Web Preview · terminal responsive

## Objetivo

La web preview permite iterar la apariencia de Linux Portable desde un teléfono o una computadora antes de ejecutar el binario. No reemplaza el TUI Go y no ejecuta comandos.

## Ubicación

- Aplicación: `preview/index.html`.
- Entrada: `index.html`.
- Reglas visuales: `docs/AI-VISUAL-RULES.md`.
- TUI real: `cmd/linux-portable/`.

## Qué representa

La preview recrea el menú de `internal/platform.MenuItems` y los tokens de `cmd/linux-portable/ui.go`:
- Fondo oscuro, panel, borde y acentos cian/violeta/verde.
- Jerarquía LINUX / PORTABLE, subtítulo, host, arquitectura y versión.
- Donut decorativo en vista amplia.
- Menú contextual por sistema operativo.
- Vista compacta sin donut ni descripciones.
- Navegación por flechas, J/K, Enter, A y Q.

Los nombres de opciones se deben mantener sincronizados con `internal/platform/platform.go`. La preview no debe inventar capacidades.

## Sistemas

- Windows: menú de USB, guía, update, notas y cerrar.
- Linux Debian 13: añade Configurar este Debian.
- macOS: guía, update, notas y cerrar; no ofrecer flasheo USB.
- Android: solo vista de diseño. No existe binario Android/Termux publicado ni soporte ejecutable todavía.

## Tamaños

- Desktop: vista amplia de terminal.
- Celular horizontal: referencia 738 × 332, compacta.
- Celular vertical: referencia 332 × 738, compacta y apilada.

Son marcos de prueba visual, no garantizan el tamaño físico de cada emulador de terminal. La densidad y el tamaño de fuente del TTY dependen de la app anfitriona.

## Límites

- Los botones solo cambian selección y estado visual.
- No abre procesos, no instala Termux, no accede al almacenamiento ni a discos.
- El panel Android no es una implementación nativa ni una promesa de compatibilidad.
- Una captura de esta página debe llamarse «preview web», nunca captura de terminal real.

## Verificación

Antes de publicar cambios:
1. Validar HTML y JavaScript.
2. Probar host Windows, Linux, macOS y Android.
3. Probar los tres tamaños.
4. Probar navegación por botones, touch y teclado.
5. Verificar que las acciones disponibles coincidan con el menú Go.
6. Comprobar que no haya scroll horizontal en móvil.
7. Verificar el enlace público y el deployment; no asumir que GitHub Pages está habilitado.

## Publicación

La URL canónica será `https://juanmanuelpm.github.io/Linux/preview/` una vez que Pages esté habilitado y el workflow publique correctamente. Mientras Pages no esté habilitado, compartir un visor raw.githack temporal que apunte a la rama preview (servicio externo, no afiliado a GitHub) y dejar claro que es un visor de terceros.
