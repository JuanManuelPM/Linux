# Windows

El flujo previsto usa PowerShell elevado, GnuPG y el CLI oficial de Ventoy. Comando de entrada:

```powershell
irm https://raw.githubusercontent.com/JuanManuelPM/Linux/main/usb-preparer/windows/prepare.ps1 | iex
```

Antes de usar un script de escritura de disco, inspeccioná su contenido en GitHub. La primera instalación de Ventoy borra el USB seleccionado. Nunca elijas un disco por letra solamente: revisá número físico, modelo, serial y capacidad.
