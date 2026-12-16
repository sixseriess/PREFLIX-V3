# PREFLIX for Roku

A separate Roku SceneGraph channel prototype designed for a widescreen TV interface (16:9), not a phone layout.

## Current prototype
- 1920x1080-style landscape composition
- Large readable typography and spacious service tiles
- Roku remote directional focus and selection feedback
- Separate from Windows and mobile project branches

## Important playback limitation
This prototype is a branded service launcher shell. Roku channels cannot reliably open arbitrary streaming websites as if they were Roku apps. Actual service launching requires supported Roku channel deep links / partner integrations, and playback must be provided by each service's authorized Roku app or content integration.

## Local sideloading
1. Enable Developer Application Installer on the Roku device using Roku's developer-mode procedure.
2. Find the Roku device IP address in Settings > Network > About.
3. Package the contents of this `roku/` directory as a ZIP with `manifest` at the ZIP root.
4. Open the device's developer installer page from a browser on the same local network and upload the ZIP.

This is a developer sideload prototype, not a Roku Channel Store release.
