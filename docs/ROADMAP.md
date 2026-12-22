# Roadmap

Los estados son conservadores. “Implementado” no significa “validado en hardware”. El código de la nueva app está en una rama de trabajo hasta que CI y PR confirmen lo contrario.

## P0 · Seguridad y publicación
- [ ] CI verde para feat/temporary-terminal-launcher.
- [ ] Revisar PR antes de integrar en main.
- [ ] Crear release v0.1.0 con los cinco binarios y checksums.txt.
- [ ] Probar launcher Windows PowerShell 5.1/7 y Windows Terminal.
- [ ] Probar launcher Linux amd64 y arm64.
- [ ] Probar launcher macOS Intel y Apple Silicon.
- [ ] Verificar que la carpeta temporal se elimina en cierre normal, error y Ctrl+C.
- [ ] Probar actualización desde una versión anterior en Windows/Linux/macOS.
- [ ] Prueba física USB Windows y Linux.
- [ ] Probar varios discos, serial ausente, USB con datos, Ventoy existente, desconexión y checksum inválido.
- [ ] Probar Debian 13 en VM UEFI/BIOS y hardware.
- [ ] Activar GitHub Pages desde Settings → Pages → Source: GitHub Actions y verificar deployment.

## P1 · Terminal Launcher
- [x] Decidir TUI Go compartido (Bubble Tea + Lip Gloss).
- [x] Implementar menú por host y limitar acciones según compatibilidad.
- [x] Implementar donut ASCII 3D opcional y atajo A.
- [x] Barra Pac-Man para descargas de actualización basada en bytes reales.
- [x] Crear lanzadores temporales Windows y Unix con verificación SHA-256.
- [x] Limpieza conservadora de temporales abandonados mediante PID marker.
- [x] Crear workflow de releases multiplataforma.
- [x] Delegar USB en los scripts canónicos y Linux Setup en install.sh.
- [ ] CI y compilación real en Go 1.25.
- [ ] Publicar primer release y probar el comando público.
- [ ] Ajustar visualmente con capturas reales en Windows Terminal, GNOME Terminal y macOS Terminal.
- [ ] Diagnóstico de host/hardware solo lectura.
- [x] Especificar inventario USB de solo lectura y vista de nombres de primer nivel.
- [ ] Implementar explorador USB con modelo, serial, capacidad, usado/libre, particiones, etiquetas y montajes.
- [ ] Vista opcional de nombres de archivos/carpetas de primer nivel para identificar pendrives; no leer contenidos.
- [ ] Cancelación y recuperación de cada operación delegada.
- [ ] Mostrar última versión y hora de actualización sin inventar datos.

## P1 · Actualizador de dotfiles
- [x] Especificar manifiesto, diff, backups, atomicidad y rollback.
- [ ] Implementar manifiesto de archivos administrados.
- [ ] Separar instalación inicial de actualización.
- [ ] Mostrar diff/plan antes de modificar.
- [ ] Backup, instalación atómica y rollback.
- [ ] Retirar solo archivos propios obsoletos según manifiesto.
- [ ] Diagnóstico post-update.
- [ ] Actualizar sin reinstalar Debian ni cambiar el comando público.

## P2 · Desktop Profiles / Rice
- [x] Perfil base i3 para Debian 13.
- [x] Galería inicial de referencias reales.
- [ ] Mejorar default tras prueba en hardware.
- [ ] Preset Balanced.
- [ ] Preset Ultra-light.
- [ ] Preset Familiar / Windows-like.
- [ ] Selector custom por componente.
- [ ] Previews reales de barra, launcher, terminal, compositor, shell, fuentes, iconos y wallpaper.
- [ ] Dependencias, impacto, compatibilidad y conflictos visibles.
- [ ] No ofrecer combinaciones sin dotfiles, paquetes y pruebas.
- [ ] Polybar como alternativa real solo tras configuración y pruebas.

## P2 · Instalación del sistema operativo
- [x] Preparar USB reutilizable con Ventoy y Debian oficial.
- [x] Especificar flujo anfitrión/destino, dual boot y borrado avanzado.
- [ ] Diseñar e implementar instalación guiada.
- [ ] Distinguir instalar en esta PC vs preparar para otra PC.
- [ ] Modo automático con comprobaciones fuertes y vista previa.
- [ ] Dual boot solo con espacio no asignado real, Windows/EFI identificados y BitLocker/hibernación comprobados.
- [ ] Modo manual/avanzado con vista previa y confirmación.
- [ ] No escribir discos internos hasta superar revisión de seguridad.

## P2 · Catálogo de aplicaciones y packs
- [x] Crear nota APP-CATALOG.md con candidatos y clasificación inicial.
- [x] Crear nota MUSIC-PRODUCTION.md con categorías y candidatos iniciales.
- [x] Crear nota WALLPAPERS.md con criterios de curaduría.
- [ ] Fichas con imagen real, licencia, repositorio oficial, compatibilidad, tamaño y método de instalación.
- [ ] Firefox, Discord, Obsidian y herramientas de sistema.
- [ ] Pack de producción musical: DAW, plugins, instrumentos, efectos y dependencias libres.
- [ ] Packs modulares, actualizables y retirables solo mediante manifiesto.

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

## P5 · Documentación y calidad visual
- [x] Notas específicas para USB inventory, installation flow, dotfiles updater, app catalog, music production y wallpapers.
- [x] Prompt corto de continuidad.
- [x] Memoria canónica, decisiones, aprendizajes y roadmap.
- [x] Instrucciones para agentes y Copilot.
- [x] README command-first con Extras.
- [x] Preview SVG conceptual del TUI.
- [ ] Grabar GIF real del terminal después de ejecutar la app.
- [ ] Capturas propias de perfiles probados.
- [ ] Verificar accesibilidad, móvil y tamaño de assets.


## P1 · Preview visual multiplataforma
- [x] Crear preview web interactiva del menú TUI.
- [x] Añadir selector Windows/Linux/macOS/Android (Android solo visual).
- [x] Añadir vistas desktop, celular horizontal y celular vertical.
- [x] Añadir navegación touch y teclado.
- [x] Definir reglas visuales universales y prompt obligatorio para IA.
- [ ] Validar HTML/JS con CI y probar en navegador móvil real.
- [ ] Activar GitHub Pages y verificar URL pública.
- [ ] Comparar la preview con ejecución real del binario y ajustar diferencias.
- [ ] Grabar GIF/capturas reales de la terminal después de tener un release ejecutable.
