# futmcp browser

`plugin/futmcp-browser.mcpb` is the futmcp browser server in a bundle (a zip of `manifest.json` and `server/futmcp-browser`). It is built from the source in https://github.com/futmcp/browser at the tag `futmcp-browser--v0.6.0`.

```
6d7a0d3bbc11ba027142c59d95a6df403a949704c162051d0f4404e479d07dc8  futmcp-browser
63305aa9574e21b0e408351dee8c67db097740a0cc48e73a77fe1bfca6c94199  futmcp-browser.mcpb
```

How to check the file:

1. `unzip -p plugin/futmcp-browser.mcpb server/futmcp-browser | shasum -a 256` prints the `futmcp-browser` value above.
2. Check out the tag `futmcp-browser--v0.6.0` of https://github.com/futmcp/browser and build it as its README says. The build gives the same sha256.
3. The release `futmcp-browser--v0.6.0` of https://github.com/futmcp/browser has the asset `futmcp-browser-0.6.0.sha256` with the same value.

The CI of this repository compares the shipped file with this file and with that release asset.

On first use the server downloads the futmcp browser (Chromium, about 180 MB) once. See the README of https://github.com/futmcp/browser.
