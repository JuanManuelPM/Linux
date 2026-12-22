package main

import (
	"bufio"
	"fmt"
	"os"
	"os/exec"
	"runtime"
	"strings"

	tea "charm.land/bubbletea/v2"

	"github.com/JuanManuelPM/Linux/internal/platform"
)

var version = "dev"

const rawBase = "https://raw.githubusercontent.com/JuanManuelPM/Linux/main"

type hostInfo struct {
	OS      string
	Arch    string
	Distro  string
	Version string
}

func main() {
	os.Exit(run())
}

func run() int {
	if cleanup := os.Getenv("LINUX_PORTABLE_CLEANUP_DIR"); cleanup != "" {
		defer os.RemoveAll(cleanup)
	}
	if !isTerminal() {
		fmt.Println("Linux Portable necesita una terminal interactiva. Abrilo desde PowerShell, Terminal o una terminal de escritorio.")
		return 2
	}

	host := detectHost()
	for {
		program := tea.NewProgram(newModel(host, version))
		final, err := program.Run()
		if err != nil {
			fmt.Fprintf(os.Stderr, "\nNo se pudo iniciar la interfaz: %v\n", err)
			return 1
		}
		state, ok := final.(model)
		if !ok {
			return 0
		}

		switch state.action {
		case platform.ActionUSB:
			runAndReturn("PREPARAR UN PENDRIVE", usbCommand(host))
		case platform.ActionGuide:
			runAndReturn("INSTALACIÓN DE DEBIAN", openCommand(host, "https://github.com/JuanManuelPM/Linux/blob/main/docs/INSTALL.md"))
		case platform.ActionSetup:
			runAndReturn("CONFIGURAR ESTE DEBIAN", setupCommand(host))
		case platform.ActionNotes:
			runAndReturn("NOTAS Y PROYECTOS", openCommand(host, "https://github.com/JuanManuelPM/Linux"))
		case platform.ActionUpdate:
			fmt.Println("\nConsultando GitHub y verificando la versión...")
			updated, message, updateErr := checkAndUpdate(host)
			if updateErr != nil {
				runAndReturn("ACTUALIZACIONES", commandError(updateErr))
				continue
			}
			if updated {
				return 0
			}
			runAndReturn("ACTUALIZACIONES", commandMessage(message))
		case platform.ActionExit:
			fmt.Println("Linux Portable cerrado. Los archivos temporales se eliminarán.")
			return 0
		default:
			return 0
		}
	}
}

func detectHost() hostInfo {
	h := hostInfo{OS: runtime.GOOS, Arch: runtime.GOARCH}
	if runtime.GOOS != "linux" {
		return h
	}
	data, err := os.ReadFile("/etc/os-release")
	if err != nil {
		return h
	}
	for _, line := range strings.Split(string(data), "\n") {
		key, value, ok := strings.Cut(line, "=")
		if !ok {
			continue
		}
		value = strings.Trim(value, "\"'")
		switch key {
		case "ID":
			h.Distro = strings.ToLower(value)
		case "VERSION_ID":
			h.Version = value
		}
	}
	return h
}

func isTerminal() bool {
	info, err := os.Stdin.Stat()
	return err == nil && info.Mode()&os.ModeCharDevice != 0
}

func usbCommand(host hostInfo) *exec.Cmd {
	if host.OS == "windows" {
		script := "$ProgressPreference='SilentlyContinue'; Invoke-Expression (Invoke-WebRequest -UseBasicParsing -Uri '" + rawBase + "/usb-preparer/windows/start.ps1').Content"
		return exec.Command("powershell.exe", "-NoLogo", "-NoProfile", "-ExecutionPolicy", "Bypass", "-Command", script)
	}
	script := "tmp=$(mktemp) && trap 'rm -f \"$tmp\"' EXIT && curl -fsSL '" + rawBase + "/usb-preparer/linux/prepare.sh' -o \"$tmp\" && bash \"$tmp\""
	return exec.Command("bash", "-lc", script)
}

func setupCommand(host hostInfo) *exec.Cmd {
	script := "tmp=$(mktemp) && trap 'rm -f \"$tmp\"' EXIT && curl -fsSL '" + rawBase + "/install.sh' -o \"$tmp\" && bash \"$tmp\""
	return exec.Command("bash", "-lc", script)
}

func openCommand(host hostInfo, url string) *exec.Cmd {
	switch host.OS {
	case "windows":
		return exec.Command("rundll32.exe", "url.dll,FileProtocolHandler", url)
	case "darwin":
		return exec.Command("open", url)
	default:
		return exec.Command("xdg-open", url)
	}
}

func runAndReturn(title string, cmd *exec.Cmd) {
	fmt.Printf("\n  %s\n  %s\n\n", title, strings.Repeat("─", len(title)+2))
	if cmd == nil {
		fmt.Println("Esta acción todavía no está disponible.")
	} else if cmd.Path == "" && len(cmd.Args) > 1 {
		fmt.Println(cmd.Args[1])
	} else {
		cmd.Stdin, cmd.Stdout, cmd.Stderr = os.Stdin, os.Stdout, os.Stderr
		if err := cmd.Run(); err != nil {
			fmt.Printf("\nLa operación terminó con un error: %v\n", err)
		}
	}
	fmt.Print("\nPresioná Enter para volver al menú...")
	_, _ = bufio.NewReader(os.Stdin).ReadString('\n')
}

func commandError(err error) *exec.Cmd {
	return &exec.Cmd{Path: "", Args: []string{"", err.Error()}}
}

func commandMessage(message string) *exec.Cmd {
	return &exec.Cmd{Path: "", Args: []string{"", message}}
}
