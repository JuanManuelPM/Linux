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
}

// MenuItems lists only operations implemented for the detected host.
func MenuItems(goos, distroID, versionID string) []MenuItem {
	items := make([]MenuItem, 0, 6)
	if goos == "windows" || goos == "linux" {
		items = append(items, MenuItem{Action: ActionUSB, Title: "Preparar un pendrive", Description: "Ventoy + Debian verificada"})
	}
	items = append(items, MenuItem{Action: ActionGuide, Title: "Instalar Debian", Description: "Guía para arrancar desde el USB"})
	if goos == "linux" && distroID == "debian" && versionID == "13" {
		items = append(items, MenuItem{Action: ActionSetup, Title: "Configurar este Debian", Description: "Instalar el perfil i3 en Debian 13"})
	}
	items = append(items,
		MenuItem{Action: ActionUpdate, Title: "Buscar actualizaciones", Description: "Comprobar y abrir la última versión"},
		MenuItem{Action: ActionNotes, Title: "Notas y proyectos", Description: "Abrir documentación y Extras"},
		MenuItem{Action: ActionExit, Title: "Cerrar", Description: "Salir y borrar los archivos temporales"},
	)
	return items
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
