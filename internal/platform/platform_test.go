package platform

import "testing"

func TestMenuItemsReflectHostCapabilities(t *testing.T) {
	cases := []struct {
		name, goos, distro, version string
		wantUSB, wantSetup          bool
	}{
		{"Windows", "windows", "", "", true, false},
		{"macOS", "darwin", "", "", false, false},
		{"Debian 13", "linux", "debian", "13", true, true},
		{"Debian 12", "linux", "debian", "12", true, false},
		{"Arch", "linux", "arch", "", true, false},
	}
	for _, tc := range cases {
		t.Run(tc.name, func(t *testing.T) {
			items := MenuItems(tc.goos, tc.distro, tc.version)
			if got := enabled(items, ActionUSB); got != tc.wantUSB {
				t.Fatalf("USB enabled = %v, want %v", got, tc.wantUSB)
			}
			if got := enabled(items, ActionSetup); got != tc.wantSetup {
				t.Fatalf("Debian setup enabled = %v, want %v", got, tc.wantSetup)
			}
			if !enabled(items, ActionUpdate) || !enabled(items, ActionExit) {
				t.Fatal("update and exit must always be available")
			}
		})
	}
}

func TestAssetNameMapsSupportedTargets(t *testing.T) {
	cases := []struct {
		goos, goarch, want string
		ok                 bool
	}{
		{"windows", "amd64", "linux-portable-windows-amd64.exe", true},
		{"linux", "amd64", "linux-portable-linux-amd64", true},
		{"linux", "arm64", "linux-portable-linux-arm64", true},
		{"darwin", "amd64", "linux-portable-darwin-amd64", true},
		{"darwin", "arm64", "linux-portable-darwin-arm64", true},
		{"windows", "arm64", "", false},
		{"freebsd", "amd64", "", false},
	}
	for _, tc := range cases {
		t.Run(tc.goos+"/"+tc.goarch, func(t *testing.T) {
			got, ok := AssetName(tc.goos, tc.goarch)
			if got != tc.want || ok != tc.ok {
				t.Fatalf("AssetName() = (%q, %v), want (%q, %v)", got, ok, tc.want, tc.ok)
			}
		})
	}
}

func enabled(items []MenuItem, action Action) bool {
	for _, item := range items {
		if item.Action == action {
			return item.Enabled
		}
	}
	return false
}
