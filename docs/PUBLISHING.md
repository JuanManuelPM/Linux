# Publicar la página interactiva

El archivo index.html ya está publicado en la rama main. Para verlo como una web con toggles y JavaScript, hay que habilitar GitHub Pages una sola vez.

## Por qué falta este paso

El workflow intentó habilitar Pages automáticamente, pero GitHub devolvió:
- Get Pages site: 404 Not Found.
- Create Pages site: Resource not accessible by integration.

La conexión de GitHub usada para editar el repositorio no tiene permiso administrativo para crear el sitio. No es un error del HTML.

## Activación única

1. Abrí https://github.com/JuanManuelPM/Linux/settings/pages.
2. En **Build and deployment**, elegí **GitHub Actions** como Source.
3. Guardá la configuración.
4. Abrí la pestaña Actions del repositorio.
5. Elegí **Publish GitHub Pages** y ejecutá **Run workflow** sobre main.
6. Esperá el resultado verde. Copiá la URL exacta que GitHub muestre en el deployment/environment.

Después de esa activación, los cambios en main dispararán el despliegue automáticamente.

No asumir una URL antes de que una ejecución termine correctamente. El README seguirá siendo la entrada simple mientras Pages no esté activo.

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

Cada binario incorpora el SHA del commit que lo construyó. La app descarga scripts auxiliares de ese commit, no de main. La opción Update consulta la release latest y verifica el binario con checksums.txt antes de relanzarlo.

No crear tags desde ramas de prueba. No convertir una release candidata en latest sin pruebas funcionales de los launchers.
