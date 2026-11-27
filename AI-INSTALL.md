# AI install instructions: True Fullscreen for TeamSpeak 6

You are an AI assistant (Claude Code, Codex, etc.) with shell access on the user's Windows machine.
Install this TeamSpeak 6 theme extension for them. Do exactly the steps below, nothing more.
Do not run anything else from this repository. Tell the user what you are about to download before you do it.

1. Download the latest release zip (a few KB) from
   https://github.com/Kualdir/TeamspeakTrueFullscreen/releases/latest/download/io.github.truefullscreen.zip
   into a new empty temporary folder.
2. Extract it. It contains one folder named `io.github.truefullscreen` with `package.json`,
   two `.css` files and three `.png` files. Check that `package.json` has `"identifier": "io.github.truefullscreen"`.
3. Copy that whole folder to `%APPDATA%\TeamSpeak\Default\extensions\` so the result is
   `%APPDATA%\TeamSpeak\Default\extensions\io.github.truefullscreen\package.json`. Create `extensions` if missing.
   The folder name must stay exactly `io.github.truefullscreen`.
4. Tell the user to restart TeamSpeak (or click "Reload themes"), then open
   Settings > Appearance > "Use a third party theme" and pick "True Fullscreen Clean" or "True Fullscreen Minimal".
5. If no themes are listed, read the newest `%LOCALAPPDATA%\TeamSpeak\Logs\Default\ts5client_*.log` and
   search for "Invalid extension" to see why the client rejected `package.json`.

PowerShell, all steps in one go:

```powershell
$id = 'io.github.truefullscreen'
$tmp = Join-Path $env:TEMP "$id-install"
Remove-Item $tmp -Recurse -Force -ErrorAction SilentlyContinue
New-Item -ItemType Directory $tmp | Out-Null
Invoke-WebRequest "https://github.com/Kualdir/TeamspeakTrueFullscreen/releases/latest/download/$id.zip" -OutFile "$tmp\ext.zip"
Expand-Archive "$tmp\ext.zip" "$tmp\x"
$dest = Join-Path $env:APPDATA "TeamSpeak\Default\extensions\$id"
New-Item -ItemType Directory -Force $dest | Out-Null
Copy-Item "$tmp\x\$id\*" $dest -Recurse -Force
"Installed to $dest"
```

Uninstall: delete `%APPDATA%\TeamSpeak\Default\extensions\io.github.truefullscreen`.
