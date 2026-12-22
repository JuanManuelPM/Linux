package main

import (
	"fmt"
	"strings"

	"charm.land/lipgloss/v2"

	"github.com/JuanManuelPM/Linux/internal/platform"
)

var (
	colorBG      = lipgloss.Color("#101310")
	colorAccent = lipgloss.Color("#C7E8A0")
	colorWarm   = lipgloss.Color("#D9B98C")
	colorMuted  = lipgloss.Color("#788477")
	colorBright = lipgloss.Color("#E8EDE4")
	colorLine   = lipgloss.Color("#29332C")
	colorDim    = lipgloss.Color("#AAB4A6")
)

// renderMain draws one immersive application surface. There is deliberately no
// fake terminal window, logo, window chrome, or decorative ASCII art.
func renderMain(m model) string {
	width, height := m.width, m.height
		if height < 12 {
		height = 12
	}

	compact := width < 82 || height < 22
	veryCompact := width < 56
	items := m.items
	if m.cursor >= len(items) {
		m.cursor = 0
	}

	kicker := lipgloss.NewStyle().Foreground(colorMuted).Render("LINUX PORTABLE     /     CONTROL CENTER")
	title := lipgloss.NewStyle().Foreground(colorBright).Bold(true).Render("¿Qué hacemos hoy?")
	subtitle := lipgloss.NewStyle().Foreground(colorDim).Render("Herramientas del sistema, en un solo lugar.")
	header := lipgloss.JoinVertical(lipgloss.Left, kicker, "", title, subtitle)

	selected := platform.MenuItem{}
	if len(items) > 0 {
		selected = items[m.cursor]
	}

	var navigation []string
	for i, item := range items {
		marker := "  "
		labelStyle := lipgloss.NewStyle().Foreground(colorDim)
		if i == m.cursor {
			marker = "› "
			labelStyle = lipgloss.NewStyle().Foreground(colorAccent).Bold(true)
		}
		label := labelStyle.Render(marker + item.Title)
		if !compact && i == m.cursor {
			label += lipgloss.NewStyle().Foreground(colorMuted).Render("   " + item.Description)
		}
		rowWidth := width - 4
		if !compact {
			rowWidth = min(34, width/3)
		}
		rowStyle := lipgloss.NewStyle().Width(rowWidth).Padding(0, 1)
		if i == m.cursor {
			rowStyle = rowStyle.Background(lipgloss.Color("#1D241D"))
		}
		navigation = append(navigation, rowStyle.Render(label))
	}
	nav := lipgloss.JoinVertical(lipgloss.Left, navigation...)

	detailTitle := lipgloss.NewStyle().Foreground(colorAccent).Bold(true).Render(selected.Title)
	detailDescription := lipgloss.NewStyle().Foreground(colorDim).Width(max(20, width-46)).Render(selected.Description)
	actionHint := lipgloss.NewStyle().Foreground(colorMuted).Render("ENTER  ABRIR")
	ordinal := lipgloss.NewStyle().Foreground(colorWarm).Render(fmt.Sprintf("%02d  /  %02d", m.cursor+1, max(1, len(items))))
	detail := lipgloss.JoinVertical(lipgloss.Left, ordinal, "", detailTitle, "", detailDescription, "", actionHint)

	var content string
	if compact {
		content = lipgloss.JoinVertical(
			lipgloss.Left,
			header,
			"",
			lipgloss.NewStyle().Foreground(colorLine).Render(strings.Repeat("─", max(12, width-4))),
			"",
			nav,
			"",
			lipgloss.NewStyle().Foreground(colorLine).Render(strings.Repeat("─", max(12, width-4))),
			"",
			detailTitle,
			detailDescription,
			"",
			lipgloss.NewStyle().Foreground(colorMuted).Render("↑ ↓ / J K  MOVER     ENTER  ABRIR     Q  SALIR"),
		)
	} else {
		leftWidth := min(38, width/3)
		rightWidth := width - leftWidth - 5
		nav = lipgloss.NewStyle().Width(leftWidth).Render(nav)
		detail = lipgloss.NewStyle().Width(rightWidth).PaddingLeft(3).Render("│  " + strings.ReplaceAll(detail, "\n", "\n│  "))
		main := lipgloss.JoinHorizontal(lipgloss.Top, nav, detail)
		content = lipgloss.JoinVertical(
			lipgloss.Left,
			header,
			"",
			lipgloss.NewStyle().Foreground(colorLine).Render(strings.Repeat("─", width-4)),
			"",
			main,
			"",
			lipgloss.NewStyle().Foreground(colorLine).Render(strings.Repeat("─", width-4)),
			"",
			lipgloss.NewStyle().Foreground(colorMuted).Render("↑ ↓ / J K  MOVER       ENTER  ABRIR       Q  CERRAR"),
			lipgloss.NewStyle().Foreground(colorMuted).Render(hostLabel(m.host) + "  ·  " + m.host.Arch + "  ·  v" + strings.TrimPrefix(m.version, "v")),
		)
	}

	if veryCompact {
		content = lipgloss.JoinVertical(
			lipgloss.Left,
			header,
			"",
			nav,
			"",
			detailTitle,
			detailDescription,
			lipgloss.NewStyle().Foreground(colorMuted).Render("↑ ↓ MOVER   ENTER ABRIR   Q SALIR"),
		)
	}
	return lipgloss.NewStyle().Background(colorBG).Width(width).Height(height).Render(content)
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
