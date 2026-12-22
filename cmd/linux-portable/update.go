package main

import (
	"bytes"
	"context"
	"crypto/sha256"
	"encoding/hex"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"net/http"
	"net/url"
	"os"
	"os/exec"
	"path/filepath"
	"strconv"
	"strings"
	"time"

	"github.com/JuanManuelPM/Linux/internal/platform"
)

const releaseAPI = "https://api.github.com/repos/JuanManuelPM/Linux/releases/latest"
const cleanupEnv = "LINUX_PORTABLE_CLEANUP_DIR"

type releaseAsset struct {
	Name               string `json:"name"`
	BrowserDownloadURL string `json:"browser_download_url"`
}
type githubRelease struct {
	TagName     string         `json:"tag_name"`
	PublishedAt string         `json:"published_at"`
	Assets      []releaseAsset `json:"assets"`
}

func checkAndUpdate(host hostInfo) (bool, string, error) {
	ctx, cancel := context.WithTimeout(context.Background(), 90*time.Second)
	defer cancel()

	latest, err := fetchLatestRelease(ctx)
	if err != nil {
		return false, "", err
	}
	latestVersion := strings.TrimPrefix(latest.TagName, "v")
	currentVersion := strings.TrimPrefix(version, "v")
	if latestVersion == "" {
		return false, "", errors.New("GitHub devolvió un release sin versión")
	}
	if latestVersion == currentVersion {
		return false, "Ya estás en v" + latestVersion + " · última publicación: " + releaseDate(latest.PublishedAt), nil
	}

	asset, ok := platform.AssetName(host.OS, host.Arch)
	if !ok {
		return false, "", fmt.Errorf("todavía no hay un binario publicado para %s/%s", host.OS, host.Arch)
	}
	dir, err := os.MkdirTemp("", "linux-portable-update-*")
	if err != nil {
		return false, "", err
	}
	binaryPath, err := downloadVerified(ctx, latest, asset, dir)
	if err != nil {
		_ = os.RemoveAll(dir)
		return false, "", err
	}
	if host.OS != "windows" {
		if err := os.Chmod(binaryPath, 0700); err != nil {
			_ = os.RemoveAll(dir)
			return false, "", err
		}
	}

	cmd := exec.Command(binaryPath)
	cmd.Env = envWith(cleanupEnv, dir)
	cmd.Stdin, cmd.Stdout, cmd.Stderr = os.Stdin, os.Stdout, os.Stderr
	ownerPath := filepath.Join(dir, ".owner.pid")
	if err := os.WriteFile(ownerPath, []byte(strconv.Itoa(os.Getpid())), 0600); err != nil {
		_ = os.RemoveAll(dir)
		return false, "", fmt.Errorf("no se pudo registrar el directorio temporal: %w", err)
	}
	if err := cmd.Start(); err != nil {
		_ = os.RemoveAll(dir)
		return false, "", fmt.Errorf("no se pudo abrir la versión nueva: %w", err)
	}
	_ = os.WriteFile(ownerPath, []byte(strconv.Itoa(cmd.Process.Pid)), 0600)
	if err := cmd.Wait(); err != nil {
		_ = os.RemoveAll(dir)
		return false, "", fmt.Errorf("la versión nueva terminó con un error: %w", err)
	}
	return true, "Actualización completada: v" + latestVersion + " · publicada " + releaseDate(latest.PublishedAt), nil
}

func fetchLatestRelease(ctx context.Context) (githubRelease, error) {
	req, err := http.NewRequestWithContext(ctx, http.MethodGet, releaseAPI, nil)
	if err != nil {
		return githubRelease{}, err
	}
	req.Header.Set("Accept", "application/vnd.github+json")
	req.Header.Set("X-GitHub-Api-Version", "2022-11-28")
	req.Header.Set("User-Agent", "Linux-Portable-Terminal")
	client := &http.Client{Timeout: 30 * time.Second}
	resp, err := client.Do(req)
	if err != nil {
		return githubRelease{}, fmt.Errorf("no se pudo conectar con GitHub: %w", err)
	}
	defer resp.Body.Close()
	if resp.StatusCode != http.StatusOK {
		return githubRelease{}, fmt.Errorf("GitHub respondió HTTP %d al buscar la última versión", resp.StatusCode)
	}
	var release githubRelease
	if err := json.NewDecoder(io.LimitReader(resp.Body, 2<<20)).Decode(&release); err != nil {
		return githubRelease{}, fmt.Errorf("respuesta de GitHub inválida: %w", err)
	}
	return release, nil
}

func downloadVerified(ctx context.Context, release githubRelease, assetName, dir string) (string, error) {
	var binaryURL, sumsURL string
	for _, asset := range release.Assets {
		if asset.Name == assetName {
			binaryURL = asset.BrowserDownloadURL
		}
		if asset.Name == "checksums.txt" {
			sumsURL = asset.BrowserDownloadURL
		}
	}
	if binaryURL == "" || sumsURL == "" {
		return "", errors.New("el release no contiene el binario o checksums.txt esperado")
	}
	binaryData, err := fetchBytesWithProgress(ctx, binaryURL, 120<<20, "Descargando actualización")
	if err != nil {
		return "", fmt.Errorf("no se pudo descargar el binario: %w", err)
	}
	sumsData, err := fetchBytes(ctx, sumsURL, 1<<20)
	if err != nil {
		return "", fmt.Errorf("no se pudo descargar checksums.txt: %w", err)
	}
	expected, err := parseChecksum(sumsData, assetName)
	if err != nil {
		return "", err
	}
	if err := verifyChecksum(binaryData, expected); err != nil {
		return "", err
	}
	path := filepath.Join(dir, assetName)
	if err := os.WriteFile(path, binaryData, 0700); err != nil {
		return "", err
	}
	return path, nil
}

func fetchBytes(ctx context.Context, rawURL string, limit int64) ([]byte, error) {
	return fetchBytesWithProgress(ctx, rawURL, limit, "")
}

func fetchBytesWithProgress(ctx context.Context, rawURL string, limit int64, label string) ([]byte, error) {
	parsed, err := url.Parse(rawURL)
	if err != nil || parsed.Scheme != "https" || !strings.EqualFold(parsed.Hostname(), "github.com") ||
		!strings.HasPrefix(parsed.Path, "/JuanManuelPM/Linux/releases/download/") {
		return nil, errors.New("se rechazó una URL de release que no pertenece a GitHub/Linux")
	}
	req, err := http.NewRequestWithContext(ctx, http.MethodGet, rawURL, nil)
	if err != nil {
		return nil, err
	}
	req.Header.Set("User-Agent", "Linux-Portable-Terminal")
	client := &http.Client{
		Timeout: 60 * time.Second,
		CheckRedirect: func(next *http.Request, via []*http.Request) error {
			host := strings.ToLower(next.URL.Hostname())
			allowed := host == "github.com" || host == "release-assets.githubusercontent.com" || host == "objects.githubusercontent.com"
			if next.URL.Scheme != "https" || !allowed || len(via) > 5 {
				return errors.New("se rechazó una redirección de descarga no confiable")
			}
			return nil
		},
	}
	resp, err := client.Do(req)
	if err != nil {
		return nil, err
	}
	defer resp.Body.Close()
	if resp.StatusCode != http.StatusOK {
		return nil, fmt.Errorf("descarga HTTP %d", resp.StatusCode)
	}

	reader := io.Reader(io.LimitReader(resp.Body, limit+1))
	if label != "" {
		reader = &progressReader{reader: reader, total: resp.ContentLength, label: label}
		defer fmt.Println()
	}
	var buffer bytes.Buffer
	if _, err := io.Copy(&buffer, reader); err != nil {
		return nil, err
	}
	if int64(buffer.Len()) > limit {
		return nil, errors.New("el archivo supera el límite de descarga permitido")
	}
	return buffer.Bytes(), nil
}

type progressReader struct {
	reader   io.Reader
	total    int64
	received int64
	label    string
}

func (p *progressReader) Read(buffer []byte) (int, error) {
	n, err := p.reader.Read(buffer)
	if n > 0 {
		p.received += int64(n)
		const width = 24
		position := int(p.received / (64 * 1024))
		percent := -1
		if p.total > 0 {
			percent = int(float64(p.received) / float64(p.total) * 100)
			position = int(float64(p.received) / float64(p.total) * float64(width-1))
		}
		if position < 0 {
			position = 0
		}
		if position >= width {
			position = width - 1
		}
		bar := pacmanBar(position, width)
		if percent >= 0 {
			if percent > 100 {
				percent = 100
			}
			fmt.Printf("\r  %s  [%s] %3d%%", p.label, bar, percent)
		} else {
			fmt.Printf("\r  %s  [%s]", p.label, bar)
		}
	}
	return n, err
}

func parseChecksum(data []byte, assetName string) (string, error) {
	for _, line := range strings.Split(string(data), "\n") {
		fields := strings.Fields(line)
		if len(fields) >= 2 && strings.TrimPrefix(fields[1], "*") == assetName {
			value := strings.ToLower(fields[0])
			decoded, err := hex.DecodeString(value)
			if err == nil && len(decoded) == sha256.Size {
				return value, nil
			}
			return "", errors.New("checksum SHA-256 inválido para " + assetName)
		}
	}
	return "", errors.New("no hay SHA-256 publicado para " + assetName)
}

func verifyChecksum(data []byte, expected string) error {
	decoded, err := hex.DecodeString(strings.ToLower(expected))
	if err != nil || len(decoded) != sha256.Size {
		return errors.New("el SHA-256 esperado no tiene formato válido")
	}
	sum := sha256.Sum256(data)
	actual := hex.EncodeToString(sum[:])
	if actual != strings.ToLower(expected) {
		return errors.New("el SHA-256 del binario no coincide; se canceló la actualización")
	}
	return nil
}

func releaseDate(value string) string {
	published, err := time.Parse(time.RFC3339, value)
	if err != nil {
		return "fecha no disponible"
	}
	return published.Local().Format("02/01/2006 15:04")
}

func pacmanBar(position, width int) string {
	if width < 1 {
		return ""
	}
	if position < 0 {
		position = 0
	}
	if position >= width {
		position = width - 1
	}
	return strings.Repeat(" ", position) + "C" + strings.Repeat(".", width-position-1)
}
