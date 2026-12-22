# Aprendizajes y errores que no se deben repetir

Agregar una entrada cuando aparezca una regresión, una mala decisión o una contradicción.

## L-001 · No duplicar USB Builder y USB Preparer
Existían dos implementaciones. La antigua usb-builder fijaba Debian 13.8 netinst y Ventoy 1.1.19, y descargaba SHA512SUMS por HTTPS sin verificar su firma OpenPGP. La implementación canónica usb-preparer resuelve Debian Stable DVD-1, valida firma/hash y resuelve Ventoy desde el release. Mantener una sola implementación activa: usb-preparer. No copiar de vuelta scripts antiguos.

## L-002 · No confundir netinst con DVD-1
El flujo actual usa Debian Stable DVD-1 amd64 con Ventoy. Documentos viejos que recomiendan netinst/Rufus describen un flujo anterior. No mezclar ambos.

## L-003 · Preparar USB no es instalar Debian
USB Preparer no instala Debian en discos internos ni implementa dual boot. El inventario visual no es autorización de escritura.

## L-004 · No confundir prototipo con terminal universal
ui/powershell/terminal.ps1 tiene banner, estado de host y barras. El flujo Windows de USB lo invoca. No tiene menú universal ni acciones de actualización/IA. Los temas declaran Animation/Banner, pero la animación no está implementada.

## L-005 · install.sh no es gestor declarativo de dotfiles
Instala paquetes, respalda ~/.config/i3 si existe y reemplaza el archivo de configuración. No detecta archivos retirados, no muestra diff, no ofrece rollback transaccional ni conoce propiedad de archivos. No describirlo como actualizador completo.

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

## L-013 · Un TUI multiplataforma evita dos productos
Mantener una UI PowerShell y otra Bash produciría diferencias visuales y lógica duplicada. Usar un binario Go compartido; los launchers por OS solo descargan/verifican/ejecutan/limpian.

## L-014 · App temporal no significa borrar datos útiles
Eliminar el binario y el directorio temporal de ejecución, pero conservar la caché ISO Debian para evitar repetir descargas grandes. Las dependencias instaladas por una acción (Gpg4win/paquetes APT) son efectos persistentes distintos y deben informarse.

## L-015 · SHA-256 no es firma del publicador
Un checksum descargado junto al binario detecta corrupción accidental, pero si el release o el repositorio se comprometen, ambos pueden sustituirse. No llamarlo firma. Evaluar GitHub Artifact Attestations o firma verificable en una etapa posterior.

## L-016 · Código en rama no es aplicación publicada
El launcher de main requiere que scripts estén mergeados y que exista un GitHub Release con todos los assets. No presentar comandos como operativos antes de verificar main + release + checksum + ejecución.

## L-017 · No alimentar una TUI por stdin de un pipe
Si se ejecuta curl URL | bash, Bash hereda el pipe como stdin y el binario hijo no ve una terminal interactiva. Usar bash -c 'script=$(curl ... || wget ...) && [ -n "$script" ] && exec bash -c "$script"' en el comando público. Para scripts internos, descargarlos a un archivo temporal y ejecutar bash archivo, heredando stdin/stdout/stderr.

## L-018 · Fijar scripts al commit de la app
Un binario release que descarga scripts desde main puede ejecutar código más nuevo que su propia versión. Inyectar sourceRef=GITHUB_SHA en el binario y descargar todos los scripts/configuración de ese commit. El fallback main solo aplica a ejecución manual.

## L-019 · Animar no es fingir progreso
El Pac-Man del updater se mueve según bytes reales descargados. No simular un porcentaje en acciones cuyo progreso no se puede medir. En esos casos usar una animación de espera sin porcentaje o mostrar etapas.

## L-020 · Un cierre forzado puede saltarse finally/defer
La limpieza normal usa finally/trap/defer. Para cierres de consola o procesos terminados a la fuerza, cada carpeta temporal propia lleva .owner.pid; el siguiente launcher elimina solo carpetas con prefijo y marcador cuyo PID ya no existe. Las acciones delegadas deben escribir dentro del directorio temporal de la app.

## L-021 · Una nota no indexada está perdida
Toda nota nueva debe aparecer en README Extras, la página interactiva y el índice canónico AI-CONTEXT. El validador de CI debe rechazar notas huérfanas para que la memoria no dependa de que alguien recuerde dónde están.


## L-022 · Una preview web no es una TUI ejecutada
Una página puede recrear la cuadrícula, colores y navegación para iterar desde móvil, pero no sustituye la salida real de Bubble Tea/Lip Gloss ni ejecuta comandos. Etiquetar siempre «preview web / simulación», reflejar el menú Go real y validar después en terminales anfitrionas. Android/Termux no se debe mostrar como plataforma ejecutable hasta que haya un build y pruebas reales.
