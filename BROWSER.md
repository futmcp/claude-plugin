# futmcp browser

`browser-plugin/futmcp-browser.mcpb` is the futmcp browser server in a bundle (a zip of `manifest.json`, `server/futmcp-browser` for macOS and `server/futmcp-browser.exe` for Windows). Only the optional plugin `futmcp-browser` (the folder `browser-plugin/`) ships it: the plugin `futmcp` runs no local program. It is built from the source in https://github.com/futmcp/browser at the tag `futmcp-browser--v0.11.1`.

```
570e476fba01ff39a329d9a8362dfddb06d383b9bcf508fd59df897d415173ec  futmcp-browser
8e6a4598ad860f9d5b8ad3d3cf95fc13cba2ed318e158b8c9a3a991985afd0ea  futmcp-browser.exe
e6d433b12e990f6d1e1a253fe99c3f95842b1c9b0f88179572fe737e62995d1f  futmcp-browser.mcpb
```

How to check the file:

1. `unzip -p browser-plugin/futmcp-browser.mcpb server/futmcp-browser | shasum -a 256` prints the `futmcp-browser` value above. `unzip -p browser-plugin/futmcp-browser.mcpb server/futmcp-browser.exe | shasum -a 256` prints the `futmcp-browser.exe` value.
2. Check out the tag `futmcp-browser--v0.11.1` of https://github.com/futmcp/browser and build it as its README says. The build gives the same sha256.
3. The release `futmcp-browser--v0.11.1` of https://github.com/futmcp/browser has the asset `futmcp-browser-0.11.1.sha256` with the same value.

The CI of this repository compares the shipped file with this file and with that release asset.

The server uses your Chrome or Edge in a separate window with its own profile. Only when a Mac has neither, and only after you say yes, it downloads the futmcp browser (Chromium, about 180 MB) once. Windows has no download: Edge comes with Windows. See the README of https://github.com/futmcp/browser.
