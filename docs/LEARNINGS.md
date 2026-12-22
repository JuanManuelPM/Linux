# Aprendizajes y errores que no se deben repetir

Agregar una entrada cuando aparezca una regresión, una mala decisión o una contradicción.

## L-001 · No duplicar USB Builder y USB Preparer
Existían dos implementaciones. La antigua usb-builder fijaba Debian 13.8 netinst y Ventoy 1.1.19, y descargaba SHA512SUMS por HTTPS sin verificar su firma OpenPGP. La implementación canónica usb-preparer resuelve Debian Stable DVD-1, valida firma/hash y resuelve Ventoy desde el release. Mantener una sola implementación activa: usb-preparer. No copiar de vuelta scripts antiguos.

## L-002 · No confundir netinst con DVD-1
El flujo actual usa Debian Stable DVD-1 amd64 con Ventoy. Documentos viejos que recomiendan netinst/Rufus describen un flujo anterior. No mezclar ambos.

## L-003 · Preparar USB no es instalar Debian
USB Preparer no instala Debian en discos internos ni implementa dual boot. El inventario visual no es autorización de escritura.

## L-004 · No confundir prototipo con terminal universal
ui/powershell/terminal.ps1 tiene banner, estado de host y barras. El flujo Windows de USB lo invoca. No tiene menú universal ni acciones de actualización/IA. Los temas declaran Animation/Banner, pero el código actual no implementa la animación.

## L-005 · install.sh no es gestor declarativo de dotfiles
Instala paquetes, respalda ~/.config/i3 si existe y reemplaza el archivo de configuración. No detecta archivos retirados, no muestra diff, no ofrece rollback transaccional ni conoce propiedad de archivos.

## L-006 · i3 no es un escritorio tradicional
i3 organiza ventanas en contenedores y workspaces. No dibujar controles de minimizar/maximizar/cerrar como si fueran nativos.

## L-007 · CI no prueba hardware
CI hace comprobaciones estáticas/sintácticas y valida archivos. No demuestra que un USB arranque o que Wi-Fi/audio/suspensión funcionen. Reportar evidencia exacta.

## L-008 · No prometer Pages sin comprobar
La existencia de .github/workflows/pages.yml no prueba que Pages esté habilitado ni desplegado. Comprobar deployment exitoso y URL antes de compartir un sitio como activo.

## L-009 · No mostrar conceptos como funciones reales
Las capturas de r/unixporn son referencias de terceros. Los SVG conceptuales anteriores dejaron de usarse en la página. No reutilizarlos como evidencia de software instalado.

## L-010 · Los archivos de instrucciones no garantizan obediencia absoluta
AGENTS.md y copilot-instructions ayudan a cargar contexto, pero el soporte cambia por herramienta/cliente. El prompt manual debe incluir el enlace al contexto canónico y pedir que se lea.

## L-011 · README móvil antes que trucos de columnas
Las columnas fijas pueden verse mal en teléfonos y GitHub elimina estilos. Mantener una columna para la ruta principal y usar tablas solo para comparaciones reales.

## L-012 · No usar progreso decorativo
Un porcentaje solo aparece si el proceso informa progreso medible. Si no hay estimación, mostrar etapa y spinner, no un porcentaje inventado.

## L-013 · Los prompts también necesitan un estándar de notas
Un prompt que solo pide "actualizar memoria" produce formatos inconsistentes entre IAs. Incluir reglas concretas de estructura, estados, evidencia, decisiones y pendientes tanto en el prompt universal como en AGENTS.md. La obediencia de una IA externa no se puede garantizar; la documentación y las pruebas del repositorio sí se pueden revisar.
**Fecha:** 2026-12-22.

## L-014 · No presentar un módulo como si fuera el producto completo
Un README que destaca USB Preparer como acción principal contradice la arquitectura deseada del Launcher. El README debe mostrar un solo punto reservado para el futuro comando universal; los comandos específicos de USB y Setup quedan en su documentación temática.
**Fecha:** 2026-12-22.

## L-015 · La cronología y el conocimiento permanente son memorias distintas
Las notas de sesión responden qué pasó y cuándo. Cada chat de trabajo sobre el repositorio debe dejar una, aunque no haya cambios de código. Las notas permanentes responden cómo funciona actualmente cada área. Mezclarlas hace que los chats nuevos deban reconstruir decisiones y que las notas técnicas se vuelvan cronologías difíciles de mantener.
**Fecha:** 2026-12-22.

## L-016 · Los toggles necesitan separación explícita
En GitHub Markdown, los bloques <details> contiguos pueden quedar visualmente pegados al desplegarse. Separar cada toggle hermano con una línea en blanco y <br> fuera del bloque. Mantener summaries de dos líneas: título fuerte y descripción secundaria.
**Fecha:** 2026-12-22.

## L-017 · No confundir paquetes, configuración y ejecución
Leer install.sh solo permite afirmar qué paquetes se instalan. Para afirmar que un servicio se inicia o que una apariencia está activa, revisar también los archivos de configuración y autostart. En este perfil, Picom, Dunst y Feh se instalan, pero config/i3/config no contiene un autostart explícito para ellos ni una selección de wallpaper.
**Fecha:** 2026-12-22.
