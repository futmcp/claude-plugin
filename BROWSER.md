# futmcp browser

`browser-plugin/futmcp-browser.mcpb` is the futmcp browser server in a bundle (a zip of `manifest.json`, `server/futmcp-browser` for macOS and `server/futmcp-browser.exe` for Windows). Only the optional plugin `futmcp-browser` (the folder `browser-plugin/`) ships it: the plugin `futmcp` runs no local program. It is built from the source in https://github.com/futmcp/browser at the tag `futmcp-browser--v0.12.0`.

```
240ba6d041714438a7365470ab25c3b712eebb006dcfef32109503aa58aac8ba  futmcp-browser
79ad4088104030786d33aff80fb879cc319db78e1be0dd62a869f7e85176a506  futmcp-browser.exe
125f1fe8e3f833640cb8c9ce63ede3a2c2bd72985c5c6c6536200536d7c824a4  futmcp-browser.mcpb
```

How to check the file:

1. `unzip -p browser-plugin/futmcp-browser.mcpb server/futmcp-browser | shasum -a 256` prints the `futmcp-browser` value above. `unzip -p browser-plugin/futmcp-browser.mcpb server/futmcp-browser.exe | shasum -a 256` prints the `futmcp-browser.exe` value.
2. Check out the tag `futmcp-browser--v0.12.0` of https://github.com/futmcp/browser and build it as its README says. The build gives the same sha256.
3. The release `futmcp-browser--v0.12.0` of https://github.com/futmcp/browser has the asset `futmcp-browser-0.12.0.sha256` with the same value.

The CI of this repository compares the shipped file with this file and with that release asset.

The server uses your Chrome or Edge in a separate window with its own profile. Only when a Mac has neither, and only after you say yes, it downloads the futmcp browser (Chromium, about 180 MB) once. Windows has no download: Edge comes with Windows. See the README of https://github.com/futmcp/browser.
