# PREFLIX — Windows starter

A dark, cinematic Electron desktop starter with an in-app browser panel.

## Run on Windows
1. Install Node.js LTS from https://nodejs.org/
2. Extract this folder.
3. Open PowerShell in the `PREFLIX` folder.
4. Run:
   ```powershell
   npm install
   npm start
   ```

## Playback behavior
- Selecting a service loads it in the app's embedded browser panel.
- Use **Open externally** if a provider blocks embedded playback.
- This does not bypass DRM, subscriptions, region restrictions, or provider policies.
- TBCPL is a directory of third-party links, not a video host. A listing is not proof that a stream is authorized. Use only sources you have rights to access.
- Official free services included as starting points: Tubi, Pluto TV, Plex, CBC Gem, and NFB. Availability and catalogs can vary by region.

This is a starter implementation, not a signed installer. It requires internet access and Node.js.
