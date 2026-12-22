# Temporary Terminal Launcher Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox syntax for tracking.

**Goal:** Publicar una aplicación TUI temporal, multiplataforma y actualizable que centralice las operaciones actuales sin instalarse permanentemente.

**Architecture:** Go + Bubble Tea v2 + Lip Gloss v2 para una sola interfaz. Lanzadores PowerShell/Bash descargan binarios desde GitHub Releases, verifican checksums, ejecutan y limpian. La app delega en scripts canónicos existentes.

**Tech Stack:** Go 1.24.2, Bubble Tea v2.0.2, Lip Gloss v2.0.2, GitHub Actions.

**Spec:** docs/superpowers/specs/2026-12-22-temporary-terminal-launcher-design.md

## Global Constraints
- No instalar la app en ubicaciones permanentes.
- No tocar discos internos ni automatizar particionado/dual boot.
- Mantener USB Preparer como única implementación USB.
- Linux Setup solo Debian 13.
- No eliminar caché ISO persistente.
- Trabajar solo en feat/temporary-terminal-launcher.

## Review Focus
- SO/arquitectura no soportados: mostrar incompatibilidad, no descargar binario equivocado.
- GitHub API/release sin conexión o inexistente: error claro y limpieza del temp.
- Checksum ausente/incorrecto: abortar antes de ejecutar.
- Ctrl+C/errores: limpiar el directorio temporal.
- Actualización Windows: usar otro archivo/directorio temporal para evitar bloqueo del ejecutable.

---

### Task 1: Platform policy and app menu model

**Files:**
- Create: cmd/linux-portable/main.go
- Create: cmd/linux-portable/menu.go
- Create: cmd/linux-portable/menu_test.go
- Create: go.mod

**Interfaces:**
- Produces: menuItemsFor(goos, distroID, versionID string) []menuItem
- Produces: assetName(goos, goarch string) (string, bool)

- [ ] Write tests for platform availability and binary asset mapping.
- [ ] Run tests and confirm expected failures.
- [ ] Implement menu policy and platform mapping.
- [ ] Run tests and gofmt.

### Task 2: TUI and temporary update manager

**Files:**
- Create: cmd/linux-portable/ui.go
- Create: cmd/linux-portable/donut.go
- Create: cmd/linux-portable/donut_test.go
- Create: cmd/linux-portable/update.go
- Modify: cmd/linux-portable/main.go

**Interfaces:**
- Consumes: menuItemsFor, assetName
- Produces: Bubble Tea model; release lookup/download/checksum/relaunch helpers.

- [ ] Test donut frame dimensions and deterministic output.
- [ ] Implement responsive TUI, key navigation, actions, and update flow.
- [ ] Run tests and build.

### Task 3: Temporary launchers and release pipeline

**Files:**
- Create: launcher/windows.ps1
- Create: launcher/unix.sh
- Create: .github/workflows/release.yml

**Interfaces:**
- Consumes: release asset names from assetName.
- Produces: launcher URLs and published binary assets.

- [ ] Add static checks for supported asset names and checksum validation behavior.
- [ ] Implement PowerShell and Bash download/verify/run/cleanup.
- [ ] Add tag-triggered cross-platform build and release workflow.
- [ ] Validate PowerShell syntax in CI and shell syntax locally.

### Task 4: Remove temporary residue from delegated USB flows

**Files:**
- Modify: usb-preparer/windows/start.ps1
- Modify: usb-preparer/windows/prepare.ps1
- Modify: usb-preparer/linux/prepare.sh

- [ ] Add tests/static assertions for unique temporary paths and cleanup traps.
- [ ] Keep only Debian ISO cache persistent by design.
- [ ] Preserve USB confirmation and Ventoy behavior.
- [ ] Validate Bash and PowerShell syntax.

### Task 5: Minimal public README and durable context

**Files:**
- Modify: README.md
- Modify: AI-PROMPT.md
- Modify: AGENTS.md
- Modify: docs/AI-CONTEXT.md
- Modify: docs/DECISIONS.md
- Modify: docs/LEARNINGS.md
- Modify: docs/ROADMAP.md
- Modify: docs/TERMINAL-DESIGN.md
- Modify: docs/TESTING.md
- Modify: .github/workflows/ci.yml
- Create: docs/images/terminal-preview.svg

- [ ] Replace README with three commands + one Extras toggle.
- [ ] Add concise reusable prompt and project notes.
- [ ] Update architecture/status and explicit limitations.
- [ ] Add release/CI tests and verify links.

### Final verification
- [ ] Run go test ./... and go build ./... on Go 1.24.2+.
- [ ] Run Bash syntax checks and Python repository validator.
- [ ] Run PowerShell parser in GitHub Actions.
- [ ] Inspect branch diff and CI results.
- [ ] Create a PR; do not merge into main without explicit approval.
