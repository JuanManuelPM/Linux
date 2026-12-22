package platform

type Action string

const (
	ActionUSB    Action = "usb"
	ActionGuide  Action = "guide"
	ActionSetup  Action = "setup"
	ActionUpdate Action = "update"
	ActionNotes  Action = "notes"
	ActionExit   Action = "exit"
)

type MenuItem struct {
	Action      Action
	Title       string
	Description string
	Enabled     bool
	Reason      string
}

// MenuItems exposes only operations implemented for the detected host.
func MenuItems(goos, distroID, versionID string) []MenuItem {
	usbSupported := goos == "windows" || goos == "linux"
	debian13 := goos == "linux" && distroID == "debian" && versionID == "13"
	return []MenuItem{
		{Action: ActionUSB, Title: "Preparar un pendrive", Description: "Ventoy + Debian verificada", Enabled: usbSupported, Reason: "Disponible desde Windows o Linux"},
		{Action: ActionGuide, Title: "Instalar Debian", Description: "Guía para arrancar desde el USB", Enabled: true},
		{Action: ActionSetup, Title: "Configurar este Debian", Description: "Instalar el perfil i3 en Debian 13", Enabled: debian13, Reason: "Requiere Debian 13"},
		{Action: ActionUpdate, Title: "Buscar actualizaciones", Description: "Comprobar y abrir la última versión", Enabled: true},
		{Action: ActionNotes, Title: "Notas y proyectos", Description: "Abrir documentación y Extras", Enabled: true},
		{Action: ActionExit, Title: "Cerrar", Description: "Salir y borrar los archivos temporales", Enabled: true},
	}
}

// AssetName maps a Go target to the exact GitHub Release asset name.
func AssetName(goos, goarch string) (string, bool) {
	switch goos + "/" + goarch {
	case "windows/amd64":
		return "linux-portable-windows-amd64.exe", true
	case "linux/amd64":
		return "linux-portable-linux-amd64", true
	case "linux/arm64":
		return "linux-portable-linux-arm64", true
	case "darwin/amd64":
		return "linux-portable-darwin-amd64", true
	case "darwin/arm64":
		return "linux-portable-darwin-arm64", true
	default:
		return "", false
	}
}
