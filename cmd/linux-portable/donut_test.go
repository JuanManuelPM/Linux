package main

import (
	"strings"
	"testing"
)

func TestRenderDonutFrameDimensions(t *testing.T) {
	const width, height = 20, 9
	frame := renderDonut(0.7, width, height)
	lines := strings.Split(frame, "\n")
	if len(lines) != height {
		t.Fatalf("got %d rows, want %d", len(lines), height)
	}
	for i, line := range lines {
		if len([]rune(line)) != width {
			t.Fatalf("row %d has %d cells, want %d", i, len([]rune(line)), width)
		}
	}
}

func TestRenderDonutIsDeterministic(t *testing.T) {
	if a, b := renderDonut(1.2, 20, 9), renderDonut(1.2, 20, 9); a != b {
		t.Fatal("same angle must produce the same frame")
	}
}
