# futmcp browser

`browser-plugin/futmcp-browser.mcpb` is the futmcp browser server in a bundle (a zip of `manifest.json`, `server/futmcp-browser` for macOS and `server/futmcp-browser.exe` for Windows). Only the optional plugin `futmcp-browser` (the folder `browser-plugin/`) ships it: the plugin `futmcp` runs no local program. It is built from the source in https://github.com/futmcp/browser at the tag `futmcp-browser--v0.11.0`.

```
1069ae85627561ed471dda2a7d0032092929c654913b60010e701909724e61b3  futmcp-browser
d5e48af8c64783bae59c237dd4afc0b04647536a36e1e5d3cbd3f56df1aeebf7  futmcp-browser.exe
84bc14c378c1f2b774be2994ae0a10c6b92f7d07e2f4e684223656e4aae356d0  futmcp-browser.mcpb
```

How to check the file:

1. `unzip -p browser-plugin/futmcp-browser.mcpb server/futmcp-browser | shasum -a 256` prints the `futmcp-browser` value above. `unzip -p browser-plugin/futmcp-browser.mcpb server/futmcp-browser.exe | shasum -a 256` prints the `futmcp-browser.exe` value.
2. Check out the tag `futmcp-browser--v0.11.0` of https://github.com/futmcp/browser and build it as its README says. The build gives the same sha256.
3. The release `futmcp-browser--v0.11.0` of https://github.com/futmcp/browser has the asset `futmcp-browser-0.11.0.sha256` with the same value.

The CI of this repository compares the shipped file with this file and with that release asset.

The server uses your Chrome or Edge in a separate window with its own profile. Only when a Mac has neither, and only after you say yes, it downloads the futmcp browser (Chromium, about 180 MB) once. Windows has no download: Edge comes with Windows. See the README of https://github.com/futmcp/browser.
