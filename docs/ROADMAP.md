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
- [x] UI PowerShell inicial con banner, estado, barras e inventario.
- [ ] Menú de acciones y navegación por teclado.
- [ ] Entrada Windows estable de un comando.
- [ ] Entrada Linux estable de un comando.
- [ ] Entrada macOS para menú/documentación, con flasheo deshabilitado hasta soportarlo.
- [ ] Interfaz coherente entre sistemas.
- [ ] Acciones USB, setup, update, rice, IA y diagnóstico.
- [ ] Permisos justo antes de la acción que los requiere.
- [ ] Cancelación, logs, progreso real y recuperación de errores.
- [ ] Fastfetch opcional y donut ASCII 3D opcional/desactivable.
- [ ] Pruebas en PowerShell 5.1/7, Windows Terminal, Bash, Zsh y terminales estrechas.

## P1 · Actualizador de dotfiles
- [ ] Manifiesto de archivos administrados.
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
- [ ] Diseñar instalación guiada.
- [ ] Distinguir instalar en esta PC vs preparar para otra PC.
- [ ] Modo automático con comprobaciones fuertes y vista previa.
- [ ] Dual boot solo con espacio no asignado real, Windows/EFI identificados y BitLocker/hibernación comprobados.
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

## P5 · Documentación y calidad visual
- [x] Prompt corto de continuidad.
- [x] Memoria canónica, decisiones, aprendizajes y roadmap.
- [x] Instrucciones para agentes y Copilot.
- [ ] Grabar GIF real del terminal cuando exista el menú.
- [ ] Capturas propias de perfiles probados.
- [ ] Verificar accesibilidad, móvil y tamaño de assets.
