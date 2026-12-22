# Seguridad

- Descargá Debian únicamente desde debian.org.
- Verificá SHA-512 de la ISO contra el valor publicado por Debian. Para una verificación de autenticidad más fuerte, verificá también la firma del archivo de checksum con la clave oficial de Debian.
- No desactives Secure Boot como primera medida; probá primero el arranque normal.
- Mantené Debian actualizado con `sudo apt update && sudo apt full-upgrade`.
- No ejecutes comandos remotos sin inspeccionar su contenido.
- El instalador requiere confirmación y no ejecuta operaciones de particionado, formateo ni borrado de discos.
- No guardes claves privadas, contraseñas, tokens ni datos personales en el repositorio.
- El script instala paquetes desde los repositorios APT configurados en Debian. No agrega repositorios externos.
- La VPN/Tor son decisiones de red y privacidad, no requisitos para la instalación.
- El cifrado completo del disco debe elegirse durante la instalación de Debian.
