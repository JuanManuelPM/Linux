# Linux

El flujo previsto usa Bash, GnuPG, curl, lsblk y el CLI oficial de Ventoy. Comando de entrada:

```bash
curl -fsSL https://raw.githubusercontent.com/JuanManuelPM/Linux/main/usb-preparer/linux/prepare.sh -o prepare-linux-usb.sh && less prepare-linux-usb.sh && bash prepare-linux-usb.sh
```

El script debe pedir sudo solo para la operación Ventoy y no debe aceptar un dispositivo ambiguo. La instalación inicial de Ventoy borra el USB seleccionado.
