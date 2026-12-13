## Browser answers of open

When `open` answers `{ downloading: true, percent }`, say once: "Downloading the FUTMCP browser (about 180 MB, only once)…". Wait about 20 seconds and call `open` again. Say the percent again only when it rose by 20 points or more since you last said it. After about 30 calls without `ok`, stop and say: "The FUTMCP browser did not download. Check the internet connection, then ask again."
When `open` answers `{ error: 'futmcp-download-failed' }`, `{ error: 'futmcp-download-checksum' }`, `{ error: 'futmcp-install-timeout' }` or `{ error: 'futmcp-install-stuck' }`, stop and say: "The FUTMCP browser did not download. Check the internet connection, then ask again."
When `open` answers `{ error: 'futmcp-install-failed' }`, stop and say: "The FUTMCP browser did not install. Make sure that the Mac has about 1 GB of free disk space, then ask again."
When `open` answers `{ error: 'futmcp-url-not-allowed' }`, stop and say: "The FUTMCP browser opens only EA and FUTMCP pages." When `open` answers `{ error: 'futmcp-unsupported-cpu' }`, stop and say: "The FUTMCP browser needs a Mac with Apple Silicon or Intel."
When `open` answers `{ error: 'futmcp-window-not-controlled' }`, stop and say: "Quit the Web App window that FUTMCP opened before (Cmd-Q on a Mac, Alt+F4 on Windows), then ask again." When `open` answers `{ error: 'futmcp-no-browser' }` (Windows with neither Chrome nor Edge), stop and say: "Install Edge or Chrome, then ask again."
When `open` answers any other `error`, stop and tell the user the code.
