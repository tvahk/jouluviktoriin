# Jõuluviktoriin

Estonian Christmas quiz for a big screen, with optional phone answering by QR code.

## Put it online (GitHub Pages)

**With the script** (needs Git and GitHub CLI installed):

- Windows: open PowerShell in this folder and run `.\deploy.ps1`
  (if Windows blocks it: `powershell -ExecutionPolicy Bypass -File .\deploy.ps1`)
- macOS / Linux: `./deploy.sh`

The script creates a public repository called `jouluviktoriin`, pushes these files and turns on GitHub Pages.
Run it again any time to publish an updated version.

**Without any tools:** on github.com create a new public repository, choose "uploading an existing file",
drag in `index.html`, `mqtt.min.js`, `qrcode.js` and `.nojekyll`, then go to Settings > Pages and deploy from branch `main`.

## On the night

1. Open the address on the computer connected to the big screen.
2. Choose "Telefoniga (QR)" and let everyone scan the code, or choose "Paberil" for paper answers.
3. Space or the right arrow moves forward, the left arrow goes back. Click any dot in the progress row to jump to that question; scores are kept.

Phone answering needs internet on the host computer and the phones. If it fails, switch to "Paberil" and carry on.
`index.html` also works offline by double-click (paper mode only).
