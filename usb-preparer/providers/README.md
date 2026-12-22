# Distro providers

Primera versión: Debian Stable únicamente.

Un provider debe implementar:
- resolución de release estable actual;
- arquitecturas soportadas;
- URL de ISO;
- cadena de confianza de firmas;
- checksum firmado;
- verificación de medio escrito;
- notas de soporte y ciclo de vida.

No asumir que todas las distros publican imágenes, firmas o formatos de checksum iguales.
