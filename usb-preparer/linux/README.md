# Linux

Requisitos: Bash, curl, GnuPG, sha512sum, sha256sum, jq, lsblk, findmnt y sudo. Para montaje automático se usa udisksctl.

```bash
curl -fsSL https://raw.githubusercontent.com/JuanManuelPM/Linux/main/usb-preparer/linux/prepare.sh -o prepare.sh
less prepare.sh
bash prepare.sh
```

El script verifica la firma Debian y los hashes antes de tocar el USB, descarga y valida Ventoy, exige un disco identificado como USB con serial, y requiere confirmación exacta. La primera instalación borra el dispositivo; la actualización de Ventoy conserva la partición de datos.

No ejecutes si el disco elegido no fue identificado físicamente.
