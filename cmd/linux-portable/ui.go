package main

import (
	"fmt"
	"strings"

	"charm.land/lipgloss/v2"

	"github.com/JuanManuelPM/Linux/internal/platform"
)

var (
	colorCyan   = lipgloss.Color("#75D7E8")
	colorViolet = lipgloss.Color("#B9A4F4")
	colorGreen  = lipgloss.Color("#9AD9B0")
	colorMuted  = lipgloss.Color("#8794A5")
	colorBright = lipgloss.Color("#E7EDF5")
	colorPanel  = lipgloss.Color("#111923")
	colorLine   = lipgloss.Color("#283646")
)

func renderMain(m model) string {
	width, height := m.width, m.height
	if width < 44 {
		width = 44
	}
	if height < 18 {
		height = 18
	}
	compact := width < 66
	panelWidth := min(width-8, 90)
	if panelWidth < 30 {
		panelWidth = 30
	}
	innerWidth := panelWidth

	title := lipgloss.NewStyle().Foreground(colorCyan).Bold(true).Render("LINUX")
	title += lipgloss.NewStyle().Foreground(colorBright).Bold(true).Render(" / PORTABLE")
	subtitleText := "UN SOLO LUGAR PARA PREPARAR · CONFIGURAR · ACTUALIZAR"
	if compact {
		subtitleText = "MENÚ TEMPORAL · MULTIPLATAFORMA"
	}
	subtitle := lipgloss.NewStyle().Foreground(colorMuted).Render(subtitleText)
	meta := lipgloss.NewStyle().Foreground(colorViolet).Render(hostLabel(m.host) + "  ·  " + m.host.Arch + "  ·  " + "v" + strings.TrimPrefix(m.version, "v"))

	heroLeft := lipgloss.JoinVertical(lipgloss.Left, title, subtitle, "", meta)
	hero := heroLeft
	if width >= 84 && height >= 26 && m.animate {
		donut := lipgloss.NewStyle().Foreground(colorCyan).Render(renderDonut(m.angle, 16, 7))
		hero = lipgloss.JoinHorizontal(lipgloss.Top, heroLeft, lipgloss.NewStyle().PaddingLeft(3).Render(donut))
	}

	divider := lipgloss.NewStyle().Foreground(colorLine).Render(strings.Repeat("─", innerWidth))
	section := lipgloss.NewStyle().Foreground(colorMuted).Bold(true).Render("  ¿QUÉ QUERÉS HACER?")
	rows := make([]string, 0, len(m.items))
	for i, item := range m.items {
		pointer := "  "
		titleStyle := lipgloss.NewStyle().Foreground(colorBright)
		descStyle := lipgloss.NewStyle().Foreground(colorMuted)
		rowStyle := lipgloss.NewStyle().Width(innerWidth-2).Padding(0, 1)
		if i == m.cursor {
			pointer = "› "
			titleStyle = titleStyle.Foreground(colorCyan).Bold(true)
			descStyle = descStyle.Foreground(colorBright)
			rowStyle = rowStyle.Background(colorPanel)
		}
		line := lipgloss.JoinHorizontal(lipgloss.Left,
			lipgloss.NewStyle().Foreground(colorViolet).Bold(true).Render(pointer),
			titleStyle.Render(item.Title),
		)
		if !compact {
			line += descStyle.Render("  ·  " + item.Description)
		}
		rows = append(rows, rowStyle.Render(line))
	}

	footText := "↑ ↓  MOVER     ENTER  ABRIR     A  ANIMACIÓN     Q  CERRAR"
	if compact {
		footText = "↑ ↓ MOVER   ENTER ABRIR   Q CERRAR"
	}
	foot := lipgloss.NewStyle().Foreground(colorMuted).Render(footText)
	brand := lipgloss.NewStyle().Foreground(colorGreen).Render("github.com/JuanManuelPM/Linux")
	body := lipgloss.JoinVertical(lipgloss.Left,
		hero,
		"",
		divider,
		"",
		section,
		"",
		strings.Join(rows, "\n"),
		"",
		divider,
		"",
		foot,
		brand,
	)
	panel := lipgloss.NewStyle().
		Border(lipgloss.RoundedBorder()).
		BorderForeground(colorLine).
		Padding(1, 2).
		Width(panelWidth).
		Render(body)

	if m.width > 0 && m.height > 0 {
		return lipgloss.Place(m.width, m.height, lipgloss.Center, lipgloss.Center, panel)
	}
	return fmt.Sprintf("\n%s\n", panel)
}

func menuAction(items []platform.MenuItem, index int) platform.Action {
	if index < 0 || index >= len(items) {
		return platform.ActionExit
	}
	return items[index].Action
}

func hostLabel(host hostInfo) string {
	label := "Linux"
	switch host.OS {
	case "windows":
		label = "Windows"
	case "darwin":
		label = "macOS"
	}
	if host.Distro != "" {
		label += " / " + strings.ToUpper(host.Distro)
		if host.Version != "" {
			label += " " + host.Version
		}
	}
	return strings.ToUpper(label)
}
