# futmcp browser

An optional add-on to the futmcp plugin, for macOS and Windows (x64). Install it only when Claude has no browser for the EA FC Web App:
no Claude in Chrome and no built-in browser.

It opens the Web App in a separate window of your own Chrome or Edge, with its own profile. Your normal browser
profile stays untouched. If the Mac has neither Chrome nor Edge, it asks you first. After your yes, it downloads the
futmcp browser (Chromium, about 180 MB) once. On Windows it downloads no browser: install Edge or Chrome.

On Windows, Claude does not start this plugin. Add it to the Claude desktop app as an extension instead: download
[futmcp-browser.mcpb](https://github.com/futmcp/claude-plugin/raw/main/browser-plugin/futmcp-browser.mcpb), then in Claude open Settings (Ctrl and ,) → Desktop app, scroll down
to Extensions and click Manage → Advanced settings → Install extension. Select the file, click Preview, then Install
(Update if it is already there). When Claude asks to use a tool of futmcp browser, click Always allow.

It is a local program: Claude tells you at install that the plugin runs code on your computer. Its source is in
https://github.com/futmcp/browser. `BROWSER.md` in the root of `futmcp/claude-plugin` gives the sha256 of the file and
how to check it.

Free. Unofficial. Not affiliated with Electronic Arts.

## Install

Claude Code:

    /plugin marketplace add futmcp/claude-plugin
    /plugin install futmcp-browser@futmcp

Claude Desktop: Customize → Plugins → the futmcp marketplace → next to futmcp-browser, click **Install**.

## Tools

| Tool | What it does |
|---|---|
| `open` | opens the EA FC Web App in the separate window |
| `resize` | sets the page area to 1440x900 |
| `run_js` | runs JavaScript in the Web App page and returns the result as JSON |
| `screenshot` | takes a JPEG screenshot of the Web App page |

The tools open only EA and futmcp pages.
