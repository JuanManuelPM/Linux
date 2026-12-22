# Pruebas y estado

## CI

El workflow Linux Portable CI debe ejecutar:
- go mod tidy, verificación del lock (git diff), go mod verify, go test ./..., go vet ./..., go build ./... con Go 1.25;
- cross-build sin CGO para Windows amd64, Linux amd64/arm64 y macOS amd64/arm64;
- comprobación gofmt;
- bash -n para install.sh, doctor, USB Linux y launcher Unix;
- JSON del catálogo;
- existencia de archivos;
- validación de enlaces locales Markdown/HTML, contratos de comandos públicos y sintaxis JS;
- parseo PowerShell de launcher y USB Preparer.

El workflow de release compila los mismos cinco binarios nativos y publica checksums.txt. Solo se produce al crear un tag v* después de integrar el PR.

## Pruebas unitarias añadidas

- Mapeo OS/arquitectura a asset exacto.
- Disponibilidad de opciones del menú por host.
- Dimensiones y determinismo del donut ASCII.
- Parsing de checksums SHA-256.
- Rechazo de binario modificado.
- Rechazo de URL HTTP y hosts externos.
- Rechazo de path traversal y sourceRef inválido.
- Fecha de publicación de release.
- Barra Pac-Man: ancho fijo y posición acotada.
- Reemplazo de variables de entorno heredadas.

## Pruebas funcionales pendientes

1. Windows 10/11 PowerShell 5.1 y PowerShell 7, Windows Terminal y conhost.
2. Linux Debian 13 amd64 y arm64; Bash y terminales comunes.
3. macOS Intel y Apple Silicon.
4. Comando público desde main y primer release.
5. Cierre normal, Ctrl+C, error de descarga y error de checksum: verificar que no quedan carpetas temporales.
6. Forzar cierre de terminal durante app/USB/update y verificar que el siguiente launcher limpia solo temporales propios con PID muerto.
7. Abrir dos instancias simultáneas y comprobar que ninguna limpia la carpeta temporal de la otra.
8. Actualización desde release anterior; el nuevo TUI debe conservar stdin y el shell no debe recuperar el prompt hasta que termine.
9. USB Preparer físico Windows y Linux.
10. Múltiples discos, serial ausente, USB con datos, Ventoy existente, desconexión, firma/hash incorrectos.
11. Debian 13 VM UEFI/BIOS y hardware.
12. Wi-Fi, audio, Bluetooth, suspensión, brillo, monitores y Secure Boot.
13. Seguridad de futura IA local y actualizador de dotfiles.

## Estado de validación

- [x] Pruebas escritas para política de plataforma y assets.
- [x] Pruebas escritas para donut.
- [x] Pruebas escritas para checksum, host y sourceRef.
- [x] Pruebas escritas para barra Pac-Man y fecha de release.
- [x] Contratos estáticos de launcher y limpieza incluidos en el validador de repositorio.
- [ ] CI Go verde en la rama de trabajo.
- [ ] Release v0.1.0 publicado y assets verificados.
- [ ] Prueba real de los tres launchers.
- [ ] Prueba de limpieza ante cierre forzado y sesiones simultáneas.
- [ ] Prueba física USB Windows.
- [ ] Prueba física USB Linux.
- [ ] Prueba Linux Setup en VM.
- [ ] Pruebas de periféricos y Secure Boot.
- [ ] IA local y RAG funcionales.

No declarar pruebas unitarias/CI/funcionales como pasadas hasta leer la ejecución real. No declarar pruebas físicas aprobadas sin evidencia.
