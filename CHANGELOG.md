# Changelog

## 1.0.0
- Initial release, built against TeamSpeak 6 client UI (CEF, Vue).
- Selectors used: `.video-stream.is-fullscreen` (+ `::after` border), `.screen-overlay__video-border`,
  `.screen-overlay__hero-actions`, `.screen-overlay__bottom`, `.screen-host-indicators`, `.screen-fullscreen-callbar`.
- After a client update, if the border or overlay returns, re-check these in `html/client_ui/main.css`.

## 1.0.1
- Fix: keyword too long made the client reject package.json.
- Hide streamer name / channel header in fullscreen (`.popup.is-fullscreen-presented .tsv-header`, `.tsv-window.is-fullscreen-presented .tsv-header`).

## 1.0.2
- Hide `.always-visible-overlay` (streamer name) in fullscreen, in both themes.

- Added LICENSE, AI-INSTALL.md, release-zip install.
