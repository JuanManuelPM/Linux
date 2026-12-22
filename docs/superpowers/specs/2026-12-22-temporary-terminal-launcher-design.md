# Temporary Terminal Launcher · diseño

## Intento
Una persona copia un único comando para su sistema anfitrión (Windows, Linux o macOS). El comando descarga una aplicación de terminal temporal, la verifica, la ejecuta y elimina los archivos temporales al salir. No se instala un programa residente ni se crean accesos directos.

## Objetivos
- Un comando PowerShell para Windows y uno Bash para Linux/macOS.
- Un TUI nativo y consistente para los tres sistemas.
- Navegación por teclado, diseño adaptable, colores sobrios, progreso solo cuando sea real y animación ASCII opcional.
- Menú: Preparar USB (script canónico Windows/Linux), guía de instalación Debian, configurar este Debian (solo Debian 13), actualizar aplicación, abrir notas/proyectos y cerrar.
- Binarios y scripts de la app en una carpeta temporal única, eliminada al salir.
- La caché ISO Debian es persistente e intencional para evitar descargas repetidas; no forma parte de la app.
- README minimalista: tres comandos y un único Extras plegable con prompt y documentación.

## No objetivos de esta entrega
- Particionado/instalación automatizada en discos internos.
- Dual boot automático o borrado del disco actual.
- Selección automática de un disco USB.
- Explorador detallado de archivos del USB.
- Actualizador declarativo de dotfiles, perfiles Rice, packs de audio, Discord/Obsidian, LLM locales o RAG.
- Flasheo USB desde macOS.
- Linux Setup fuera de Debian 13.

Estas funciones quedan en roadmap. No deben aparecer como acciones habilitadas sin implementación y pruebas.

## Enfoques considerados
1. PowerShell + Bash por separado: interfaces distintas y lógica repetida.
2. Python/Textual: buena UI, pero requiere Python compatible o empaquetado adicional.
3. Go + Bubble Tea v2 + Lip Gloss v2 (elegido): un TUI nativo, testeable y multiplataforma; los lanzadores solo descargan, verifican, ejecutan y limpian. La app delega las operaciones a los scripts existentes.

## Diseño técnico
- Go 1.24.2; Bubble Tea v2.0.2; Lip Gloss v2.0.2.
- Builds sin CGO: Windows amd64, Linux amd64/arm64, macOS amd64/arm64.
- GitHub Actions compila y publica binarios al crear tags v*.
- Lanzadores descargan el último release y verifican SHA-256 antes de ejecutar.
- No se persisten binarios ni scripts de la app. La opción de actualizar crea otro directorio temporal, descarga/verifica, inicia el proceso nuevo y sale; cada proceso limpia su propio directorio.
- No se ejecutan comandos arbitrarios recibidos de IA o de la red. Solo scripts versionados del repositorio ligados a acciones explícitas del menú.
- La app no pide elevación al abrir. USB Preparer solicita permisos antes de escribir. Linux Setup se ejecuta como usuario normal y usa sudo cuando corresponde.
- Sin conexión no se puede iniciar ni actualizar. No hay una copia antigua instalada.

## Experiencia visual
- Panel oscuro, bordes finos, cian + violeta + verde como acentos.
- Encabezado con nombre, host, arquitectura y versión.
- Donut ASCII 3D discreto y animación desactivable; sin dependencia de Nerd Fonts.
- Menú con descripciones cortas, selección clara y navegación ↑/↓/Enter; Q cierra.
- En terminales angostas se oculta el adorno y se usa layout compacto.
- Alternate screen para restaurar la terminal al cerrar.
- No inventar porcentajes de progreso.

## Seguridad
- Los checksums SHA-256 detectan corrupción o descargas incompletas, pero no protegen frente a un repositorio/cuenta comprometidos. Documentar esta limitación.
- Nunca formatear un disco interno desde el menú.
- USB Preparer sigue siendo el único responsable de identificar y confirmar el dispositivo.
- Dual boot y borrado total no se implementan.
- No eliminar la caché ISO.
- No limpiar carpetas generales del usuario; solo el directorio temporal único creado por el proceso.

## Criterios de aceptación
1. Tres comandos, cada uno descarga el binario correcto por OS/arquitectura.
2. Binario/checksum inválido aborta antes de ejecutar.
3. No requiere Go, Python ni dependencias adicionales en la máquina del usuario.
4. Solo muestra acciones compatibles y disponibles.
5. USB y Linux Setup delegan en los scripts canónicos.
6. Al cerrar se eliminan binario y temporales de la app; la caché ISO permanece.
7. Actualizar verifica una versión distinta, relanza y el proceso nuevo limpia su directorio.
8. README solo expone comandos por anfitrión y Extras.
9. CI ejecuta pruebas Go, shell y PowerShell.
10. No declarar pruebas de hardware sin evidencia física.
