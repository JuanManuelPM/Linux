# Publicación

## Entrada pública principal

El README.md del repositorio es la entrada principal y no requiere GitHub Pages. Muestra tres comandos (Windows, Linux y macOS) y un bloque Extras. Los comandos descargan la app desde GitHub Releases.

## Página web interactiva (opcional)

index.html es una versión web con botones de copiar y detalles desplegables. Es opcional; no hace falta habilitar Pages para usar Linux Portable.

Si se quiere publicar esa página:
1. Abrí https://github.com/JuanManuelPM/Linux/settings/pages.
2. En Build and deployment, elegí GitHub Actions como Source.
3. Guardá la configuración y ejecutá Publish GitHub Pages sobre main.
4. Verificá un deployment exitoso y copiá la URL exacta que muestre GitHub.

La integración actual no tiene permisos administrativos para habilitar Pages automáticamente. No inventar una URL ni presentar la página como publicada hasta que el deployment termine correctamente.

## Publicar la aplicación de terminal

El README apunta a GitHub Releases. Los comandos públicos no funcionan hasta que haya una release estable con todos los binarios.

1. Integrar el PR del launcher en main después de que CI pase.
2. Crear un tag estable, empezando por v0.1.0, sobre el commit ya integrado.
3. El workflow Release terminal application compila los cinco targets, genera checksums.txt y crea la release.
4. Verificar que estén presentes:
   - linux-portable-windows-amd64.exe
   - linux-portable-linux-amd64
   - linux-portable-linux-arm64
   - linux-portable-darwin-amd64
   - linux-portable-darwin-arm64
   - checksums.txt
5. Probar cada comando desde una terminal limpia y verificar que la carpeta temporal se elimina.
6. Solo después comunicar que el comando está listo para usar.

Cada binario incorpora el SHA del commit que lo construyó. La app descarga scripts auxiliares de ese commit, no de main. La opción Update consulta la release latest, muestra su fecha y verifica el binario con checksums.txt antes de relanzarlo.

El workflow rechaza tags que no sean vMAJOR.MINOR.PATCH o cuyo commit no sea ancestro de main. No crear tags desde ramas de prueba. No convertir una release candidata en latest sin pruebas funcionales de los launchers.
