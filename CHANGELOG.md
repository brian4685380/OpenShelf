# Changelog

## 0.13.0

- Restore both edge previews after leaving a fullscreen app. A file dragged quickly to an edge can now stop there without needing an extra mouse movement.
- Keep the first shelf above other apps when `shelf` starts OpenShelf, including in fullscreen Spaces. Reopening a hidden shelf restores the same floating behavior.
- Launch the app that shipped the `shelf` command without switching away from the terminal, even when macOS has registered multiple copies.

## 0.11.0 — 2026-12-10

- Cancel obsolete collapse callbacks when a shelf reopens. Finishing a collapse animation now preserves the window order during subsequent drags.

## 0.10.1 — 2026-11-05

### Fixed

- Bring the shelf back on top when another application orders its own window above it at the same level (picture in picture, call controls, other utilities) without activating or being clicked. The recovery heartbeat now asks WindowServer whether another app's window overlaps the shelf; it still never reorders during a drag and leaves windows at higher levels alone.

## 0.10.0 — 2026-10-28

### Fixed

- Use live macOS mouse-button state when deferring shelf recovery during a drag, so a stale AppKit mouse-down cannot indefinitely block recovery after switching apps or fullscreen Spaces.

### Developer diagnostics

- Opt-in `OPENSHELF_WINDOW_DIAGNOSTICS=1` logs shelf recovery guards and window visibility/Space metadata when they change, without recording shelf paths or other apps' window contents.

## 0.9.0 — 2026-10-20

### Added

- `shelf [user@]host:path` imports remote files and directories using the system SCP/SFTP client and existing SSH configuration, with local/remote inputs in one command.
- Private temporary downloads, all-transfers-before-delivery validation, cancellation/failure cleanup, and explicit temporary-file ownership acknowledgment. Remote originals are never removed or modified.
- Active-shelf delivery and independent temporary copies when remote downloads are copied between shelves. Successfully exported temporary sources remain readable until quit.

## 0.8.1 — 2026-10-20

### Fixed

- Recover stale Desktop/fullscreen Space membership instead of only reordering a stranded floating window. Repair shelf and drop-capture state independently, without reordering during a file drag or raising the window above the interactive floating level.
- Preserve the active shelf's stacking order when multiple shelves recover after a Desktop transition.

## 0.8.0 — 2026-10-07

### Added

- Multiple independent shelves with a plain OpenShelf title and separate contents, order, selection, pinning, and floating windows.
- New Shelf from the menu bar, header + button, or shelf-local ⌘N; a shelf switcher and explicit removal action in the menu bar.
- Active-shelf CLI routing, filename previews in the shelf menu, and new-shelf creation on screen-edge drags even on occupied edges. Direct content-area drops still add to the shelf under the pointer.
- Cross-shelf file/group dragging, with independent ownership of imported temporary clips.

### Fixed

- Adding files to an expanded, manually positioned shelf no longer snaps it back to an edge.
- Keep each full-panel fallback drop destination aligned when its shelf is moved.
- Copying temporary content between shelves no longer leaves references dependent on the source shelf's lifetime.
- Edge re-entry during the same drag reuses its preview; canceled empty previews are hidden for reuse without disturbing existing shelves.

## 0.7.0 — 2026-10-04

### Added

- Shelf-local keyboard navigation, range selection, Select All, Copy Files, Copy Paths, Quick Look, Open, Remove and Escape actions.
- Pin button and ⌘P to keep the shelf expanded, including when empty.
- Selected/total item count, explicit accessibility labels and row actions, full-path tooltips, and a Paste from Clipboard button.
- Menu-bar shortcut guide and About dialog.
- `shelf --help`, `--version`, literal filenames after `--`, and acknowledged CLI delivery with meaningful exit codes.
- A private, expiring request/reply queue recovers CLI delivery when distributed wake-up notifications are missed.
- macOS CI, issue templates, contributor/security/release documentation, and reproducible light/dark README screenshots.

### Fixed

- Open file-monitor descriptors on a bounded background queue, preventing slow filesystem/permission checks from freezing the shelf and CLI processing.
- Reconcile missing files in the background while watcher setup is pending, so deleted entries do not linger behind a blocked descriptor open.
- Keep copied/exported temporary files alive until quit, allowing destinations to read them after their shelf entries are removed.
- Floating-window recovery after Desktop, fullscreen, wake, and display changes without disrupting in-progress Finder drops.
- A vertical row-reorder gesture can become a file drag when it exits any shelf side, retaining the original selected group and anchoring the preview to the cursor.
- Clipboard paste and CLI additions now use the same selection-clearing and feedback path as drops.
- Keyboard navigation scrolls off-screen rows into view without interfering with mouse selection or drag auto-scrolling.
- CLI retries acknowledge a request once instead of repeatedly moving/showing the shelf; invalid input is rejected before adding any paths.

### Distribution

- Version consistency checks, scoped packaging cleanup, bundled CLI smoke checks, and published ZIP/DMG checksums.
- Still macOS 13+, Apple Silicon release artifacts, and ad-hoc signed (not notarized).

## 0.6.0

Reliable full-panel native drops, consecutive Finder drops without an edge trigger, and expanded regression coverage for selection, reordering, scrolling, CLI, clipboard, appearance and packaging.

Earlier release notes are available on [GitHub Releases](https://github.com/brian4685380/OpenShelf/releases).
