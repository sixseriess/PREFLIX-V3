# PREFLIX for Roku

A dedicated Roku SceneGraph channel with a 16:9 TV-first interface (1280×720 logical layout), designed for a television/projector and Roku remote rather than a phone screen.

## Current interface
- TBCPL-inspired category navigation: Movies & Shows, Anime, Manga, Live TV & Sports, Paid Services, and Apps.
- Separate category and service rows with up/down remote focus.
- Quick-launch targets for selected official Roku apps (Tubi, Pluto TV, Plex, and YouTube).
- The app launch action only works when the relevant channel is installed and available in the device's region.

## Important TBCPL limitations
TBCPL is a web directory containing links to many third-party sites. Roku channels do not provide a general-purpose browser or webview for embedding arbitrary websites. This Roku build recreates the directory-style navigation, but does not scrape, embed, or reproduce third-party streams. Only legitimate services with Roku app support can be launched natively. Manga browsing and a full TBCPL website/search mirror are not implemented yet.

## Packaging and installation
The GitHub Actions workflow packages this directory into a sideload ZIP with `manifest` at the ZIP root. To install, enable Roku developer mode, find the device IP under Settings > Network > About, then upload the ZIP through the Roku developer installer from a browser on the same network.

The package has not been tested on the Boldever C100R projector. The packaging workflow creates a ZIP; it does not compile or certify the app for Roku.
