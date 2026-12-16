# PREFLIX for Roku

A dedicated Roku SceneGraph channel with a 16:9, TV-first interface (1280×720 logical layout). It is not a stretched phone app.

## Current build
- Large readable TV typography and Roku remote navigation.
- Quick-launch tiles for official Roku apps: Tubi, Pluto TV, Plex, YouTube, and The Roku Channel.
- Selecting a tile asks Roku to launch that installed channel by its Roku channel ID.
- Separate `roku-app` branch; Windows and mobile branches are untouched.

## TBCPL compatibility
TBCPL is a web directory linking to third-party streaming sites, not a Roku channel. Roku does not provide a general-purpose browser or webview for a channel to embed that site. This app therefore does not scrape or reproduce TBCPL's third-party streaming links. A Roku-native integration would require authorized content/provider APIs and playback rights.

## Packaging and installation
The GitHub Actions workflow packages the contents of this directory into a sideload ZIP with `manifest` at the ZIP root. To install, enable Roku developer mode, find the device IP under Settings > Network > About, then upload the ZIP through the Roku developer installer from a browser on the same network.

The package has not yet been tested on the Boldever C100R projector. The app launches channels only if they are installed and available in the device's region.
