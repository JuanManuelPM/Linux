# Linux Portable

Dos proyectos independientes, complementarios y con etapas separadas:

1. **USB Preparer** (`usb-preparer/`): crea un pendrive reutilizable con Ventoy y una ISO oficial de Debian verificada.
2. **Linux Setup** (raíz del repositorio): se ejecuta después de instalar Debian y configura i3wm y las herramientas de escritorio.

## 1. USB Preparer

Documentación: [usb-preparer/README.md](usb-preparer/README.md).

Decisión técnica: Ventoy en lugar de flashear la ISO directamente. Ventoy deja una partición de datos normal en el pendrive y permite arrancar ISOs copiadas como archivos. Así, la ISO queda guardada dentro de `ISO/` y se puede volver a usar sin descargarla ni flashearla otra vez.

La imagen predeterminada es **Debian Stable DVD-1**, no netinst, porque el objetivo es poder instalar sin conexión a Internet. Recomendación: pendrive de 16 GB o más.

- Resuelve Debian Stable desde el directorio oficial; no congela una versión 13.8 para siempre.
- Verifica la firma OpenPGP de `SHA512SUMS` con una huella Debian fijada.
- Después verifica el SHA-512 del ISO.
- Descarga Ventoy desde el release oficial y comprueba el SHA-256 publicado.
- Guarda el ISO verificado en el USB y en una caché local.
- La primera instalación de Ventoy borra el pendrive. Las actualizaciones de Ventoy conservan los archivos de la partición principal.
- Scripts publicados: Windows PowerShell y Linux Bash. macOS queda explícitamente fuera de soporte por ahora; no se improvisa un flasheo distinto.

**Windows:** abrí PowerShell y pegá una sola línea:

```powershell
[Net.ServicePointManager]::SecurityProtocol=[Net.SecurityProtocolType]::Tls12; irm https://raw.githubusercontent.com/JuanManuelPM/Linux/main/usb-preparer/windows/start.ps1 | iex
```

No requiere instalar Gpg4win manualmente: el preparador lo instala si falta. **Linux:**

```bash
bash <(curl -fsSL https://raw.githubusercontent.com/JuanManuelPM/Linux/main/usb-preparer/linux/prepare.sh)
```

Comandos, compatibilidad y advertencias: [USB Preparer](usb-preparer/README.md).

## 2. Linux Setup: después de instalar Debian

Instalá Debian normalmente desde el USB. Creá un usuario normal con `sudo`, abrí una terminal y ejecutá:

```bash
curl -fsSL https://raw.githubusercontent.com/JuanManuelPM/Linux/main/install.sh -o linux-portable-install.sh && less linux-portable-install.sh && bash linux-portable-install.sh
```

El instalador actual está preparado para Debian 13. Instala Xorg, LightDM, i3wm, Rofi, Kitty, Firefox ESR y utilidades. No particiona ni formatea discos internos.

## Debian Stable y LTS

No existe una ISO separada llamada “Debian LTS”. Se instala Debian Stable. A fecha del 22 de diciembre de 2026, Debian 13.8 Trixie es la versión estable vigente. Su ciclo de soporte llega hasta el 30 de junio de 2030, con dos años finales de LTS. El USB Preparer resuelve la versión estable actual al ejecutarse, en lugar de fijar 13.8 indefinidamente.

## Otras distribuciones en el futuro

i3wm es un gestor de ventanas X11 que puede utilizarse en distintas distribuciones, pero los nombres de paquetes, gestores de paquetes, dependencias y gestores de sesión varían. Por eso el primer provider es Debian. La arquitectura separa los providers para incorporar Fedora, Arch o Ubuntu después sin reutilizar comandos APT incorrectamente.

## Estado de validación

- [x] Dos proyectos separados en carpetas y flujos.
- [x] Scripts de preparación USB para Windows y Linux publicados.
- [x] Firma Debian + SHA-512 y checksum del paquete Ventoy incorporados.
- [x] Confirmación explícita del dispositivo USB.
- [x] Interfaz modular de terminal Windows con inventario de hardware de solo lectura y temas default/minimal/matrix.
- [x] Elevación de PowerShell espera al proceso hijo y propaga su código de salida.
- [ ] Interfaz equivalente Linux y pruebas de temas.
- [ ] Detección fiable de Windows/Linux por firmas de partición, GUID y metadatos, no solo etiquetas.
- [x] CI: sintaxis Bash, PowerShell y JSON aprobadas.
- [ ] Prueba de escritura y arranque real en hardware Windows.
- [ ] Prueba de escritura y arranque real en hardware Linux.
- [ ] Flasheo automatizado macOS.
- [ ] IA local, RAG y agente de configuración funcionales.

No consideres aprobadas las pruebas físicas hasta ejecutarlas en equipos reales. Revisá los scripts antes de ejecutarlos.
