# USB Builder test matrix

Estado: implementación inicial; no validada en hardware real.

- [x] Separación lógica USB Builder / Linux Setup.
- [x] Ventoy 1.1.19 fijado y SHA-256 de sus archivos fijados.
- [x] Debian 13.8.0 como ISO objetivo.
- [x] Verificación SHA-512 antes y después de copiar.
- [x] Confirmación textual explícita antes de instalar Ventoy.
- [x] Directorios ISO/Debian, DATA, SYSTEM y AI/models.
- [ ] Validar Windows 10/11 en USB de distintas capacidades.
- [ ] Validar Linux en Debian y Ubuntu.
- [ ] Validar actualización Ventoy sin pérdida de ISO ni DATA.
- [ ] Validar Secure Boot en equipos reales.
- [ ] Validar firma OpenPGP de SHA512SUMS con la clave oficial Debian CD.
- [ ] Implementar y probar adaptador macOS.

No ejecutar con datos únicos en el pendrive. La primera instalación borra todo el dispositivo. No marcar pruebas físicas como aprobadas sin evidencia.
