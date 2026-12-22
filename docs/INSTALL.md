# Instalación paso a paso

## A. Preparar el pendrive

1. Descargá Debian 13 (Trixie) desde https://www.debian.org/distrib/.
2. Elegí la imagen oficial **amd64 netinst** para una PC Intel/AMD de 64 bits. Si tu equipo usa ARM, necesitás la arquitectura correspondiente.
3. Descargá también el archivo SHA-512 publicado junto a la ISO.
4. En Windows, abrí PowerShell en la carpeta de descargas y ejecutá:
   `Get-FileHash .\debian-13.*-amd64-netinst.iso -Algorithm SHA512`
   Compará el resultado completo con el SHA-512 oficial. Si no coincide, no uses esa ISO.
5. Flasheá con Rufus o balenaEtcher. El pendrive de instalación se borrará.
6. Arrancá desde el USB e instalá Debian normalmente.

## B. Instalar Debian

- Para una PC común Intel/AMD, elegí amd64.
- Conectate a una red confiable durante la instalación si usás netinst.
- Creá un usuario normal y una contraseña robusta.
- Para un sistema liviano, podés desmarcar GNOME/KDE y dejar las utilidades estándar. Si preferís un escritorio de rescate, podés dejar Xfce; el instalador agrega i3.
- Instalá el cargador de arranque en el disco interno correcto, no en otro disco por accidente.
- Activá cifrado de disco durante el instalador si necesitás proteger datos ante pérdida o robo. No es algo que el script pueda activar retroactivamente sin reinstalar.

## C. Ejecutar Linux Portable

Después del primer inicio:
1. Abrí Firefox/terminal.
2. Comprobá que tu usuario tenga sudo.
3. Visitá https://github.com/JuanManuelPM/Linux
4. Revisá el script `install.sh`.
5. Ejecutá:

```bash
curl -fsSL https://raw.githubusercontent.com/JuanManuelPM/Linux/main/install.sh -o linux-portable-install.sh && less linux-portable-install.sh && bash linux-portable-install.sh
```

Confirmá cuando el instalador muestre el sistema detectado. Al terminar, cerrá sesión y elegí i3 en el selector de escritorio.

## ¿Tor o VPN antes de conectarse?

No son requisitos para instalar Debian. Tor sirve para ciertos objetivos de anonimato y una VPN cifra el tráfico entre el equipo y el proveedor VPN, pero ninguna reemplaza HTTPS, actualizaciones o verificación de firmas. No instales una VPN desconocida solo por instalar Linux.

## Alcance actual

El instalador configura un escritorio inicial y herramientas comunes. IA local, RAG, sincronización de modelos y un agente router todavía no están implementados. No uses esta versión como instalador offline.
