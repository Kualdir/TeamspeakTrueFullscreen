# True Fullscreen for TeamSpeak 6

A TeamSpeak 6 theme extension that cleans up fullscreen screenshares: no accent border, no streamer name
overlay, no top fade. Normal (non-fullscreen) view is untouched.

| Theme | Effect |
|---|---|
| **True Fullscreen Clean** | No border, name overlay or top fade. The bottom control bar still appears when you move the mouse. |
| **True Fullscreen Minimal** | Hides every overlay, including the control bar and the window header. Leave fullscreen with Esc / double-click. |

> TeamSpeak 6 extensions are CSS-only themes (no JavaScript), so this is pure CSS.
> It targets class names from the current client UI; after a client update a selector may need fixing (see [CHANGELOG](CHANGELOG.md)).

## Install

### Option 1: Script (recommended)
Download the latest [release](https://github.com/Kualdir/TeamspeakTrueFullscreen/releases/latest) and run in PowerShell:
```powershell
Invoke-WebRequest https://github.com/Kualdir/TeamspeakTrueFullscreen/releases/latest/download/install.ps1 -OutFile install.ps1
.\install.ps1 -FromRelease
```
Or from a clone of this repo: `.\install.ps1`. Uninstall with `.\install.ps1 -Uninstall`.

### Option 2: Manual
1. Download `io.github.truefullscreen.zip` from the [latest release](https://github.com/Kualdir/TeamspeakTrueFullscreen/releases/latest).
2. Extract it so you have a folder `io.github.truefullscreen`.
3. Move that folder into `%APPDATA%\TeamSpeak\Default\extensions\` (paste that path in Explorer's address bar; create `extensions` if missing).
   Result: `...\extensions\io.github.truefullscreen\package.json`.
4. Restart TeamSpeak, or click **Reload themes**.
5. Open **Settings > Appearance**, choose **Use a third party theme**, then pick **True Fullscreen Clean** or **Minimal**.

### Option 3: Let an AI do it
Paste this into Claude Code / Codex / any agent with shell access on your PC:

> Install the TeamSpeak extension by following the instructions at
> https://raw.githubusercontent.com/Kualdir/TeamspeakTrueFullscreen/main/AI-INSTALL.md

## Troubleshooting
- "We didn't find any themes": check the newest `%LOCALAPPDATA%\TeamSpeak\Logs\Default\ts5client_*.log` for `Invalid extension`.
- Border or overlay is back after a TeamSpeak update: open an issue with your client version.

MIT licensed.
