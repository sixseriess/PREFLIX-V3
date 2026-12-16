# PREFLIX for Roku

PREFLIX for Roku is a native Roku SceneGraph channel with a widescreen 16:9 layout (1280×720 logical canvas), designed for a television/projector and Roku remote.

## Current directory experience
- Six sections based on TBCPL: Movies & Shows, Anime, Manga, Live TV & Sports, Paid Services, and Apps.
- Search across the directory by service name, description, and category.
- Region filter for Canada and the United States.
- Service detail text and quick-launch mappings for Tubi, Pluto TV, Plex, and YouTube.
- Paid-service entries for the services listed by TBCPL, with region/availability notes.

## Scope and playback
TBCPL is a curated directory with third-party destinations. PREFLIX does not copy or enable unverified third-party streaming sources. It focuses on official services, legal free options, and Roku-compatible apps. Some TBCPL categories (especially manga and apps) include services that do not have a verified native Roku channel; those are informational directory entries only.

Roku channels do not provide a general-purpose browser for embedding arbitrary websites. A directory entry is not a promise that its website can play on Roku. Direct playback requires an official Roku channel or a provider-authorized Roku-compatible stream.

The current region filter contains Canada and the United States only; it is not yet the full 16-region selector shown on TBCPL. The catalogue is a curated Roku-compatible subset, not a byte-for-byte copy of TBCPL's changing site database.

## Packaging and installation
The GitHub Actions workflow packages this directory into a sideload ZIP with `manifest` at the ZIP root. It validates required files and creates an archive; it does not compile BrightScript or certify runtime compatibility.

To install, enable Roku developer mode, find the device IP under Settings > Network > About, then upload the ZIP through the Roku developer installer from a browser on the same network.

The channel has not yet been tested on the Boldever C100R projector. Final installation and remote testing must happen on that device.
