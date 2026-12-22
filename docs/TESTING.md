# Pruebas y estado

## CI

El workflow Linux Portable CI debe ejecutar:
- go mod tidy, go test ./..., go vet ./..., go build ./... con Go 1.25;
- comprobación gofmt;
- bash -n para install.sh, doctor, USB Linux y launcher Unix;
- JSON del catálogo;
- existencia de archivos;
- validación de enlaces locales Markdown/HTML y sintaxis JS;
- parseo PowerShell de launcher y USB Preparer.

El workflow de release compila cinco binarios nativos sin CGO y publica checksums.txt. El release solo se produce al crear un tag v*.

## Pruebas unitarias añadidas

- Mapeo OS/arquitectura a asset exacto.
- Disponibilidad de opciones del menú por host.
- Dimensiones y determinismo del donut ASCII.
- Parsing de checksums SHA-256.
- Rechazo de binario modificado y URL HTTP.
- Rechazo de host externo, path traversal y sourceRef inválido.
- Fecha de publicación de release.
- Barra Pac-Man: ancho fijo y posición acotada.
- Rechazo de rutas relativas con traversal y sourceRef inválido.

## Pruebas funcionales pendientes

1. Windows 10/11 PowerShell 5.1 y PowerShell 7, Windows Terminal y conhost.
2. Linux Debian 13 amd64 y arm64; Bash y terminales comunes.
3. macOS Intel y Apple Silicon.
4. Comando público desde main y primer release.
5. Cierre normal, Ctrl+C, error de descarga y error de checksum: verificar que no quedan carpetas temporales.
6. Actualización desde release anterior, incluida la ruta Windows donde el binario viejo está en uso.
7. USB Preparer físico Windows y Linux.
8. Múltiples discos, serial ausente, USB con datos, Ventoy existente, desconexión, firma/hash incorrectos.
9. Debian 13 VM UEFI/BIOS y hardware.
10. Wi-Fi, audio, Bluetooth, suspensión, brillo, monitores y Secure Boot.
11. Seguridad de futura IA local y actualizador de dotfiles.

## Estado de validación

- [x] Pruebas escritas para política de plataforma y assets.
- [x] Pruebas escritas para donut.
- [x] Pruebas escritas para checksum y rechazo HTTP.
- [ ] CI Go verde en la rama de trabajo.
- [ ] Release v0.1.0 publicado y assets verificados.
- [ ] Prueba real de los tres launchers.
- [ ] Prueba física USB Windows.
- [ ] Prueba física USB Linux.
- [ ] Prueba Linux Setup en VM.
- [ ] Pruebas de periféricos y Secure Boot.
- [ ] IA local y RAG funcionales.

No declarar pruebas unitarias/CI/funcionales como pasadas hasta leer la ejecución real. No declarar pruebas físicas aprobadas sin evidencia.
