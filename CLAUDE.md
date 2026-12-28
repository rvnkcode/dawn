# CLAUDE.md

## Status

The repo is a colocated Jujutsu + Git repository (`.jj/` and `.git/`).  
Prefer `jj` commands for history operations.

No product code yet. Product and Architecture describe the target design.

## Product

**dawn** is a local-first GTD task manager (Taskwarrior-like CLI, Things3-like GUI) with these parts:

- Every device keeps its own local SQLite database. Devices sync through a central server that runs in Docker on a Raspberry Pi 4.
- Calendars are read-only inputs: Google Calendar (API + OAuth) and iCloud (CalDAV).
- Targets:
  - CLI: macOS, Arch Linux, WSL Ubuntu.
  - GUI: macOS, Arch Linux, iOS; Android later.
  - ESP32-S3 e-ink PDA (PocketMage).
- org-mode compatibility (import/export) is partial by design. Scope will be adjusted later.

## Architecture

Hexagonal (ports and adapters) in a Cargo workspace plus a C++ firmware.

```txt
docs/
lib/           Rust library crates ([lib], src/lib.rs)
  domain/
  outbound/    one crate per driven adapter (sqlite, org, calendar, ...)
    sqlite/    TaskRepository
bin/           Rust binary crates
  cli/
  gui/         Svelte
    src-tauri/
  server/
firmware/
  pocketmage/  PlatformIO/Arduino C++; outside the hexagon
```

- **GUI (Tauri 2):**
  - The frontend is Svelte.
  - iOS builds need macOS and Xcode, so use the Mac mini.
