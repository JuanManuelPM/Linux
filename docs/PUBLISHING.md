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
