# PREFLIX for Roku

PREFLIX for Roku is a native Roku SceneGraph channel with a widescreen 16:9 layout (1280×720 logical canvas), designed for a television/projector and Roku remote.

## Current directory experience
- Six sections based on TBCPL: Movies & Shows, Anime, Manga, Live TV & Sports, Paid Services, and Apps.
- Search across the directory by service name, description, and category.
- Region filter for Canada and the United States.
- Service detail text and quick-launch mappings for Tubi, Pluto TV, Plex, and YouTube.
- Four-at-a-time paginated service results so longer categories fit the TV screen and remain navigable with a Roku remote.
- Paid-service entries for the services listed by TBCPL, with region/availability notes.

## Scope and playback
TBCPL is a curated directory with third-party destinations. PREFLIX does not copy or enable unverified third-party streaming sources. It focuses on official services, legal free options, and Roku-compatible apps. Some TBCPL categories (especially manga and apps) include services that do not have a verified native Roku channel; those are informational directory entries only.

Roku channels do not provide a general-purpose browser for embedding arbitrary websites. A directory entry is not a promise that its website can play on Roku. Direct playback requires an official Roku channel or a provider-authorized Roku-compatible stream.

The current region filter contains Canada and the United States only; it is not yet the full 16-region selector shown on TBCPL. The catalogue is a curated Roku-compatible subset, not a byte-for-byte copy of TBCPL's changing site database.

## Packaging and installation
The GitHub Actions workflow packages this directory into a sideload ZIP with `manifest` at the ZIP root. It validates required files and creates an archive; it does not compile BrightScript or certify runtime compatibility.

To install, enable Roku developer mode, find the device IP under Settings > Network > About, then upload the ZIP through the Roku developer installer from a browser on the same network.

The channel has not yet been tested on the Boldever C100R projector. Final installation and remote testing must happen on that device.


## Native playback layer

PREFLIX now includes a SceneGraph Video player component for provider-authorized direct streams. A directory entry can supply:

- `streamUrl`: a direct media manifest or file URL
- `streamFormat`: `hls`, `dash`, `mp4`, or `mkv`

When a selected entry has a compatible stream URL, **OPEN / PLAY** opens the native Roku player. The player reports buffering, playback, completion, and playback errors, and the Back button returns to the directory. Entries with a configured Roku channel ID use the same action to launch that channel instead.

This is playback infrastructure, not an automatic website extractor. A TBCPL webpage URL is not itself a playable stream URL. Each provider still needs to expose a compatible media stream and any required authorization, headers, cookies, or DRM integration. Roku's native player supports formats and protection schemes documented by Roku; unsupported browser-only players cannot be embedded as websites. No TBCPL site's direct stream has been verified or wired into this build yet.

Roku playback references: [Playing Videos](https://developer.roku.com/dev/docs/playing-videos) and [Streaming specifications](https://developer.roku.com/dev/docs/media).
