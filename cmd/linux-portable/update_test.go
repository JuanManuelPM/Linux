package main

import (
	"context"
	"crypto/sha256"
	"encoding/hex"
	"strings"
	"testing"
)

func TestParseChecksumForAsset(t *testing.T) {
	sum := sha256.Sum256([]byte("binary"))
	want := hex.EncodeToString(sum[:])
	got, err := parseChecksum([]byte(want+"  linux-portable-linux-amd64\n"), "linux-portable-linux-amd64")
	if err != nil {
		t.Fatal(err)
	}
	if got != want {
		t.Fatalf("got %q, want %q", got, want)
	}
}

func TestParseChecksumRejectsMissingAndMalformed(t *testing.T) {
	for _, input := range [][]byte{
		[]byte(""),
		[]byte("abcd  linux-portable-linux-amd64\n"),
		[]byte("0123456789012345678901234567890123456789012345678901234567890123  another-file\n"),
	} {
		if _, err := parseChecksum(input, "linux-portable-linux-amd64"); err == nil {
			t.Fatalf("expected checksum input %q to fail", input)
		}
	}
}

func TestVerifyChecksumRejectsModifiedBinary(t *testing.T) {
	sum := sha256.Sum256([]byte("original"))
	expected := hex.EncodeToString(sum[:])
	if err := verifyChecksum([]byte("original"), expected); err != nil {
		t.Fatalf("valid binary rejected: %v", err)
	}
	if err := verifyChecksum([]byte("modified"), expected); err == nil {
		t.Fatal("modified binary passed checksum verification")
	}
}

func TestFetchBytesRejectsHTTP(t *testing.T) {
	if _, err := fetchBytes(context.Background(), "http://example.invalid/file", 100); err == nil {
		t.Fatal("non-HTTPS URL must be rejected")
	}
}

func TestFetchBytesRejectsNonGitHubReleaseURL(t *testing.T) {
	if _, err := fetchBytes(context.Background(), "https://example.com/file", 100); err == nil {
		t.Fatal("non-GitHub release host must be rejected")
	}
}

func TestReleaseDateShowsPublishedDay(t *testing.T) {
	got := releaseDate("2026-12-22T15:04:05Z")
	if !strings.Contains(got, "22/12/2026") {
		t.Fatalf("release date %q does not show the publication day", got)
	}
	if releaseDate("") != "fecha no disponible" {
		t.Fatal("missing release date must be reported explicitly")
	}
}

func TestRunRemoteScriptRejectsTraversalBeforeNetwork(t *testing.T) {
	err := runRemoteScript(hostInfo{OS: "linux"}, "../etc/passwd")
	if err == nil {
		t.Fatal("relative paths with traversal must be rejected")
	}
}

func TestRunRemoteScriptRejectsInvalidPinnedRef(t *testing.T) {
	previous := sourceRef
	sourceRef = "not-a-commit"
	defer func() { sourceRef = previous }()
	err := runRemoteScript(hostInfo{OS: "linux"}, "install.sh")
	if err == nil {
		t.Fatal("invalid source ref must be rejected before network access")
	}
}

func TestPacmanBarKeepsWidthAndMovesAcrossPellets(t *testing.T) {
	bar := pacmanBar(4, 10)
	if len(bar) != 10 || bar[4] != 'C' || bar[5] != '.' {
		t.Fatalf("unexpected Pac-Man bar: %q", bar)
	}
	if got := pacmanBar(99, 10); len(got) != 10 || got[9] != 'C' {
		t.Fatalf("bar should clamp at the final cell: %q", got)
	}
}

func TestEnvWithReplacesInheritedSourceRef(t *testing.T) {
	env := envWithFrom([]string{"PATH=/bin", "LINUX_PORTABLE_SOURCE_REF=untrusted", "OTHER=value"}, "LINUX_PORTABLE_SOURCE_REF", "0123456789012345678901234567890123456789")
	count := 0
	for _, entry := range env {
		if strings.HasPrefix(entry, "LINUX_PORTABLE_SOURCE_REF=") {
			count++
			if entry != "LINUX_PORTABLE_SOURCE_REF=0123456789012345678901234567890123456789" {
				t.Fatalf("unexpected source ref environment: %q", entry)
			}
		}
	}
	if count != 1 {
		t.Fatalf("expected exactly one source ref variable, got %d", count)
	}
}
