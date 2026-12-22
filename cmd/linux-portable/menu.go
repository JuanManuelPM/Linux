package main

import (
	"time"

	"os"

	tea "charm.land/bubbletea/v2"

	"github.com/JuanManuelPM/Linux/internal/platform"
)

type tickMsg struct{}

type model struct {
	host      hostInfo
	items     []platform.MenuItem
	cursor    int
	width     int
	height    int
	action    platform.Action
	version   string
	angle     float64
	animate   bool
}

func newModel(host hostInfo, appVersion string) model {
	items := platform.MenuItems(host.OS, host.Distro, host.Version)
	return model{
		host: host,
		items: items,
		version: appVersion,
		animate: os.Getenv("NO_COLOR") == "" && os.Getenv("TERM") != "dumb",
		width: 88,
		height: 26,
	}
}

func (m model) Init() tea.Cmd {
	if m.animate {
		return nextFrame()
	}
	return nil
}

func (m model) Update(msg tea.Msg) (tea.Model, tea.Cmd) {
	switch msg := msg.(type) {
	case tea.WindowSizeMsg:
		m.width, m.height = msg.Width, msg.Height
	case tickMsg:
		if m.animate {
			m.angle += 0.11
			return m, nextFrame()
		}
	case tea.KeyPressMsg:
		switch msg.String() {
		case "ctrl+c", "q", "esc":
			m.action = platform.ActionExit
			return m, tea.Quit
		case "up", "k":
			if m.cursor > 0 {
				m.cursor--
			}
		case "down", "j":
			if m.cursor < len(m.items)-1 {
				m.cursor++
			}
		case "a":
			m.animate = !m.animate
			if m.animate {
				return m, nextFrame()
			}
		case "enter", " ":
			if len(m.items) > 0 {
				m.action = m.items[m.cursor].Action
				return m, tea.Quit
			}
		}
	}
	return m, nil
}

func (m model) View() tea.View {
	content := renderMain(m)
	view := tea.NewView(content)
	view.AltScreen = true
	view.WindowTitle = "Linux Portable"
	return view
}

func (m model) selectedAction() platform.Action {
	return m.action
}

func nextFrame() tea.Cmd {
	return tea.Tick(120*time.Millisecond, func(_ time.Time) tea.Msg { return tickMsg{} })
}
