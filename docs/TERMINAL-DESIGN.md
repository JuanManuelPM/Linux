# Terminal Launcher · diseño y referencias

## Estado real

La interfaz actual está en ui/powershell/terminal.ps1. Dibuja un banner ASCII, muestra host/CPU/memoria, barras y un inventario de discos/particiones/volúmenes. Se usa desde el preparador USB de Windows. No es un menú universal y no tiene animación de donut funcional.

Los temas default, minimal y matrix declaran colores y flags. Verificar el código antes de afirmar que todas sus opciones funcionan.

## Dirección visual

Terminal oscura, sobria y técnica. Dos o tres colores de acento como máximo. Tipografía monoespaciada legible, alineación consistente y espacio suficiente. Nada de festival de colores.

### Referencias reales
- Fastfetch: https://github.com/fastfetch-cli/fastfetch — resumen de hardware y sistema tipo Neofetch, con soporte declarado para Linux, macOS y Windows.
- donut.c: https://github.com/arkorty/donut.c — toroide 3D animado con caracteres ASCII. Referencia para un easter egg opcional, no dependencia obligatoria.
- Awesome README examples: https://github.com/agnezi/awesome-readme-examples

## Wireframe textual de referencia

Es una maqueta de texto, no una captura ni una función existente:

    LINUX PORTABLE                                  v0.x
    ─────────────────────────────────────────────────────
    host     Windows 11 / x86_64
    memory   12.4 / 32 GB
    network  online
    github   connected

                     .-""""-.
                  .-'  .--.  '-.
                 /    /    \    \
                |    |      |    |
                 \    \    /    /
                  '-.  '--'  .-'
                     '-.__.-'

    01  PREPARAR UN USB
    02  CONFIGURAR ESTE DEBIAN
    03  ACTUALIZAR DOTFILES
    04  PERSONALIZAR ESCRITORIO
    05  EXPLORAR IA LOCAL
    06  DIAGNÓSTICO
    07  DOCUMENTACIÓN

    ↑↓ navegar   ENTER abrir   ESC volver   Q salir
    ─────────────────────────────────────────────────────
    GitHub: JuanManuelPM/Linux

El dibujo es estático y conceptual. El donut animado debe ser opcional y desactivable, con fallback ASCII para terminales incompatibles.

## Reglas de interacción
- Menú con navegación de teclado y números como fallback.
- Abrir una categoría nunca ejecuta una acción.
- Mostrar resumen antes de ejecutar.
- Cancelación disponible en cada etapa.
- Progreso por etapa real; no inventar porcentajes ni ETA.
- Errores con causa, acción segura y ruta de log.
- Mantener la terminal abierta y devolver control al usuario.
- No depender de Nerd Fonts ni emojis para funcionalidad.
- Respetar terminales pequeñas.
- Animación reducida/desactivada en perfil minimal.
- No limpiar la pantalla si eso oculta información crítica.

## Arquitectura a evaluar

Separar presentación y módulos de acciones. Windows puede usar frontend PowerShell y Unix Bash, compartiendo un manifiesto/contrato de acciones. Evaluar binario único Go/Rust solo si releases, firmas y mantenimiento son más simples que dos frontends. No elegir tecnología por moda.

## Menú final esperado
1. USB: preparar para esta PC / otra PC.
2. Sistema: instalación Debian guiada (futuro, no confundir con USB).
3. Desktop: configurar Debian existente.
4. Update: actualizar dotfiles con diff, backup y rollback.
5. Rice: presets y personalización.
6. IA: abrir documentación/estado y, cuando exista, instalar stack local opcional.
7. Diagnóstico de solo lectura.
8. Documentación.

Ocultar o deshabilitar acciones no compatibles o no implementadas.
