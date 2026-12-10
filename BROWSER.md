# futmcp browser

`browser-plugin/futmcp-browser.mcpb` is the futmcp browser server in a bundle (a zip of `manifest.json`, `server/futmcp-browser` for macOS and `server/futmcp-browser.exe` for Windows). Only the optional plugin `futmcp-browser` (the folder `browser-plugin/`) ships it: the plugin `futmcp` runs no local program. It is built from the source in https://github.com/futmcp/browser at the tag `futmcp-browser--v0.11.2`.

```
660a7e05dff14bc6a1054e6489f9952edbc1df9adf0851d9f2efb70a296399b1  futmcp-browser
8b0a07f1e7546e68f60117c884befea43b5fdd3d9f2da9489d0c230767308555  futmcp-browser.exe
c2eeda88340613fcca3d2dbccf44cac07b54cdb1c5dffc5594a964db78092f40  futmcp-browser.mcpb
```

How to check the file:

1. `unzip -p browser-plugin/futmcp-browser.mcpb server/futmcp-browser | shasum -a 256` prints the `futmcp-browser` value above. `unzip -p browser-plugin/futmcp-browser.mcpb server/futmcp-browser.exe | shasum -a 256` prints the `futmcp-browser.exe` value.
2. Check out the tag `futmcp-browser--v0.11.2` of https://github.com/futmcp/browser and build it as its README says. The build gives the same sha256.
3. The release `futmcp-browser--v0.11.2` of https://github.com/futmcp/browser has the asset `futmcp-browser-0.11.2.sha256` with the same value.

The CI of this repository compares the shipped file with this file and with that release asset.

The server uses your Chrome or Edge in a separate window with its own profile. Only when a Mac has neither, and only after you say yes, it downloads the futmcp browser (Chromium, about 180 MB) once. Windows has no download: Edge comes with Windows. See the README of https://github.com/futmcp/browser.
