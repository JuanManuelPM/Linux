package main

import (
	"bufio"
	"context"
	"fmt"
	"io"
	"net/http"
	"os"
	"os/exec"
	"path/filepath"
	"runtime"
	"strings"
	"time"

	tea "charm.land/bubbletea/v2"

	"github.com/JuanManuelPM/Linux/internal/platform"
)

var version = "dev"
var sourceRef = "main"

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
			path := "usb-preparer/linux/prepare.sh"
			if host.OS == "windows" {
				path = "usb-preparer/windows/start.ps1"
			}
			runScriptAndReturn("PREPARAR UN PENDRIVE", host, path)
		case platform.ActionGuide:
			runAndReturn("INSTALACIÓN DE DEBIAN", openCommand(host, "https://github.com/JuanManuelPM/Linux/blob/main/docs/INSTALL.md"))
		case platform.ActionSetup:
			runScriptAndReturn("CONFIGURAR ESTE DEBIAN", host, "install.sh")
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
				fmt.Println("\n" + message)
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

func runScriptAndReturn(title string, host hostInfo, relativePath string) {
	fmt.Printf("\n  %s\n  %s\n\n", title, strings.Repeat("─", len(title)+2))
	if err := runRemoteScript(host, relativePath); err != nil {
		fmt.Printf("\nLa operación terminó con un error: %v\n", err)
	}
	pause()
}

func runRemoteScript(host hostInfo, relativePath string) error {
	if relativePath == "" || strings.HasPrefix(relativePath, "/") || strings.Contains(relativePath, "..") || strings.Contains(relativePath, "\\") {
		return fmt.Errorf("ruta de script no permitida")
	}
	ref := sourceRef
	if ref != "main" && (len(ref) != 40 || strings.Trim(ref, "0123456789abcdef") != "") {
		return fmt.Errorf("referencia de código no válida")
	}
	rawURL := "https://raw.githubusercontent.com/JuanManuelPM/Linux/" + ref + "/" + relativePath
	ctx, cancel := context.WithTimeout(context.Background(), 3*time.Minute)
	defer cancel()
	req, err := http.NewRequestWithContext(ctx, http.MethodGet, rawURL, nil)
	if err != nil {
		return err
	}
	req.Header.Set("User-Agent", "Linux-Portable-Terminal")
	client := &http.Client{
		Timeout: 90 * time.Second,
		CheckRedirect: func(next *http.Request, via []*http.Request) error {
			if next.URL.Scheme != "https" || next.URL.Hostname() != "raw.githubusercontent.com" || len(via) > 3 {
				return fmt.Errorf("redirección de script no confiable")
			}
			return nil
		},
	}
	resp, err := client.Do(req)
	if err != nil {
		return fmt.Errorf("no se pudo descargar el script desde GitHub: %w", err)
	}
	defer resp.Body.Close()
	if resp.StatusCode != http.StatusOK {
		return fmt.Errorf("GitHub respondió HTTP %d al descargar el script", resp.StatusCode)
	}
	data, err := io.ReadAll(io.LimitReader(resp.Body, 10<<20))
	if err != nil {
		return err
	}
	if len(data) == 0 || len(data) >= 10<<20 {
		return fmt.Errorf("el script está vacío o supera el límite permitido")
	}

	suffix := ".sh"
	if host.OS == "windows" {
		suffix = ".ps1"
	}
	executable, err := os.Executable()
	if err != nil {
		return err
	}
	file, err := os.CreateTemp(filepath.Dir(executable), "linux-portable-script-*"+suffix)
	if err != nil {
		return err
	}
	scriptPath := file.Name()
	defer os.Remove(scriptPath)
	if _, err := file.Write(data); err != nil {
		file.Close()
		return err
	}
	if err := file.Close(); err != nil {
		return err
	}

	var cmd *exec.Cmd
	if host.OS == "windows" {
		cmd = exec.Command("powershell.exe", "-NoLogo", "-NoProfile", "-ExecutionPolicy", "Bypass", "-File", scriptPath)
	} else {
		cmd = exec.Command("bash", scriptPath)
	}
	appTempRoot := filepath.Dir(executable)
	cmd.Env = envWith("LINUX_PORTABLE_SOURCE_REF", ref)
	cmd.Env = envWithFrom(cmd.Env, "LINUX_PORTABLE_TEMP_ROOT", appTempRoot)
	if host.OS != "windows" {
		cmd.Env = envWithFrom(cmd.Env, "TMPDIR", appTempRoot)
	}
	cmd.Stdin, cmd.Stdout, cmd.Stderr = os.Stdin, os.Stdout, os.Stderr
	return cmd.Run()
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
	pause()
}

func pause() {
	fmt.Print("\nPresioná Enter para volver al menú...")
	_, _ = bufio.NewReader(os.Stdin).ReadString('\n')
}

func commandError(err error) *exec.Cmd {
	return &exec.Cmd{Path: "", Args: []string{"", err.Error()}}
}

func commandMessage(message string) *exec.Cmd {
	return &exec.Cmd{Path: "", Args: []string{"", message}}
}

func envWith(key, value string) []string {
	return envWithFrom(os.Environ(), key, value)
}

func envWithFrom(env []string, key, value string) []string {
	result := make([]string, 0, len(env)+1)
	for _, entry := range env {
		name, _, ok := strings.Cut(entry, "=")
		if ok && strings.EqualFold(name, key) {
			continue
		}
		result = append(result, entry)
	}
	return append(result, key+"="+value)
}
