# futmcp browser

`browser-plugin/futmcp-browser.mcpb` is the futmcp browser server in a bundle (a zip of `manifest.json` and `server/futmcp-browser`). Only the optional plugin `futmcp-browser` (the folder `browser-plugin/`) ships it: the plugin `futmcp` runs no local program. It is built from the source in https://github.com/futmcp/browser at the tag `futmcp-browser--v0.10.0`.

```
6edb8c9025943dc6cd5c11e3a7968516c024ceb4c294ffabb6f9f2e976d73347  futmcp-browser
fe429e75026e96bfaddb7399090fa2ddbe7b88257354919efbdf7148c26f4bbb  futmcp-browser.mcpb
```

How to check the file:

1. `unzip -p browser-plugin/futmcp-browser.mcpb server/futmcp-browser | shasum -a 256` prints the `futmcp-browser` value above.
2. Check out the tag `futmcp-browser--v0.10.0` of https://github.com/futmcp/browser and build it as its README says. The build gives the same sha256.
3. The release `futmcp-browser--v0.10.0` of https://github.com/futmcp/browser has the asset `futmcp-browser-0.10.0.sha256` with the same value.

The CI of this repository compares the shipped file with this file and with that release asset.

The server uses your Chrome or Edge in a separate window with its own profile. Only when the Mac has neither, and only after you say yes, it downloads the futmcp browser (Chromium, about 180 MB) once. See the README of https://github.com/futmcp/browser.
