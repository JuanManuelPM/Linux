# Roadmap

Los estados son conservadores. “Implementado” no significa “validado en hardware”.

## P0 · Seguridad y coherencia
- [ ] Prueba física de USB Preparer en Windows 10/11 y Linux.
- [ ] Probar Debian 13 en UEFI y BIOS/Legacy cuando aplique.
- [ ] Simular varios discos, USB con datos, serial vacío, Ventoy existente, interrupción de red y hashes inválidos.
- [ ] Revalidar identidad del disco justo antes de ejecutar Ventoy.
- [ ] Unificar documentos antiguos con Ventoy + Debian DVD-1.
- [ ] Activar GitHub Pages desde Settings → Pages → Source: GitHub Actions y completar un deployment exitoso.
- [ ] Ampliar CI: enlaces internos, rutas, shellcheck/PowerShell y seguridad estática.

## P1 · Terminal Launcher universal
- [x] Prototipo PowerShell inicial con banner, estado, barras e inventario.
- [ ] Menú de acciones y navegación por teclado.
- [ ] Un único punto de entrada lógico con adaptadores por shell/plataforma.
- [ ] Entradas Windows/Linux/macOS y Android/Termux solo después de definir e implementar cada adaptador.
- [ ] Interfaz coherente entre sistemas.
- [ ] Acciones USB, setup, update, rice, IA y diagnóstico.
- [ ] Permisos justo antes de la acción que los requiere.
- [ ] Cancelación, logs, progreso real y recuperación de errores.
- [ ] Fastfetch opcional y donut ASCII 3D opcional/desactivable.
- [ ] Pruebas en terminales y shells objetivo.
- [ ] Publicar el comando de descarga en README solo después de implementar y probar el Launcher.

## P1 · Actualizador de dotfiles
- [ ] Manifiesto de archivos administrados.
- [ ] Separar instalación inicial de actualización.
- [ ] Mostrar diff/plan antes de modificar.
- [ ] Backup, instalación atómica y rollback.
- [ ] Retirar solo archivos propios obsoletos según manifiesto.
- [ ] Diagnóstico post-update.

## P2 · Desktop Profiles / Rice
- [x] Perfil base i3 para Debian 13.
- [x] Galería inicial de referencias reales.
- [x] Inventario de componentes actuales contrastado con install.sh y config/i3/config.
- [x] Convención visual de toggles, espaciado, capturas, GIFs y alternativas.
- [ ] Captura propia del escritorio y de cada componente en Debian 13.
- [ ] Implementar autostart/configuración coherente para Picom, Dunst y Feh cuando corresponda.
- [ ] Elegir y versionar wallpapers simples para el perfil base.
- [ ] Preparar configuración propia del tema Black Mesa.
- [ ] Diseñar perfil Polybar completo y probarlo antes de ofrecerlo.
- [ ] Evaluar i3blocks, j4-dmenu-desktop, Ulauncher, Alacritty, foot y otras alternativas.
- [ ] Presets Balanced, Ultra-light y Familiar / Windows-like.
- [ ] Selector custom por componente.
- [ ] Previews reales, dependencias, impacto, compatibilidad y conflictos.

## P2 · Instalación del sistema operativo
- [x] Preparar USB reutilizable con Ventoy y Debian oficial.
- [ ] Diseñar instalación guiada.
- [ ] Distinguir instalar en esta PC vs preparar otra PC.
- [ ] Modo automático con comprobaciones fuertes y vista previa.
- [ ] Dual boot solo con espacio no asignado real y Windows/EFI/BitLocker/hibernación comprobados.
- [ ] Modo manual/avanzado con vista previa y confirmación.
- [ ] Pruebas en VM UEFI/BIOS antes de uso real.
- [ ] No escribir discos internos hasta superar revisión de seguridad.

## P3 · IA local autónoma y segura
- [ ] Inventario de hardware.
- [ ] Matriz modelo/quant/hardware/licencia/espacio.
- [ ] Evaluar llama.cpp y GGUF.
- [ ] Router determinista.
- [ ] RAG local y citas.
- [ ] Biblioteca Markdown/Obsidian y memoria editable.
- [ ] Modo offline/online explícito.
- [ ] Policy gate, permisos granulares y sandbox.
- [ ] Herramientas allowlist y argumentos tipados.
- [ ] Aprobación humana para shell/red/escrituras sensibles.
- [ ] Logs auditables sin secretos.
- [ ] Instalación opcional, fuera del setup base.

## P4 · Multi-distro
- [ ] Ubuntu provider.
- [ ] Fedora provider.
- [ ] Arch provider.
- [ ] Matriz de versiones, paquetes, servicios y pruebas.
- [ ] No declarar soporte hasta completar cada adaptador.

## P5 · Documentación y continuidad
- [x] README minimalista con tres toggles principales: Comando, Prompt y Notas.
- [x] Prompt universal con lectura obligatoria y cierre de sesión.
- [x] Memoria separada en historial cronológico y notas permanentes.
- [x] Índices de sesiones y notas temáticas.
- [x] Primer registro de sesión con fecha, hora local, evidencia y pendientes.
- [x] Sintaxis visual fija para toggles y documentación visual.
- [ ] Validar render del README en GitHub móvil y desktop.
- [ ] Automatizar validación de enlaces y estructura de notas.
- [ ] Validar el flujo de notas con más de una IA/herramienta.
- [ ] Validar landing index.html en navegador y confirmar Pages activo.
- [ ] Grabar GIF propio del terminal cuando exista el menú.
