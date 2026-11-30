# Todoist for Windows

[![Release](https://img.shields.io/github/v/release/taylorivanoff/todoist-windows)](https://github.com/taylorivanoff/todoist-windows/releases)
[![Downloads](https://img.shields.io/github/downloads/taylorivanoff/todoist-windows/total)](https://github.com/taylorivanoff/todoist-windows/releases)
[![License](https://img.shields.io/github/license/taylorivanoff/todoist-windows)](LICENSE)

Todoist desktop app for Windows. Loads app.todoist.com in a native Tauri / WebView2 shell.

## Features

- **System tray** - close hides to tray; left-click toggles the window
- **Chrome user-agent** - desktop web session compatibility
- **Cookie persistence** - stay signed in across restarts
- **Start with Windows** - installer registers a login item

## Installation

1. Download the latest installer from [Releases](https://github.com/taylorivanoff/todoist-windows/releases)
2. Run the installer (WebView2 Runtime is used if already installed; otherwise the bootstrapper downloads it)
3. Sign in with your Todoist account

## Security & authentication

This app is **not affiliated with Todoist**. It is an unofficial desktop wrapper around the official web UI.

- You sign in on the official pages inside the WebView2 window
- Your password is never collected by this app
- Session cookies for relevant domains are stored under this app's `%APPDATA%` folder only

## Development

Requires Rust (MSVC), WebView2, and Bun. Sibling crate [`tauri-tray-base`](https://github.com/taylorivanoff/tauri-tray-base) must sit at `../../tauri-tray-base` relative to this repo.

```bash
bun install
bun run icon          # regenerate icons from icon.png
bun run dev
```

### Release build

```bash
bun run release
```

Installer output: `src-tauri/target/release/bundle/nsis/`

## License

[MIT](LICENSE)
