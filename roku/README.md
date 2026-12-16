# PREFLIX for Roku

PREFLIX for Roku is a native Roku SceneGraph channel with a widescreen 16:9 layout (1280×720 logical canvas), designed for a television/projector and Roku remote.

## Directory

- Includes the 112 entries shown in the United States TBCPL snapshot across Movies & Shows (24), Anime (23), Manga (25), Live TV & Sports (18), Paid Services (13), and Apps (9).
- Adds four separately labeled official Roku launch shortcuts: Tubi, Pluto TV, Plex, and YouTube.
- Search covers service names, domains, descriptions, and categories.
- TV-friendly four-at-a-time pagination keeps long categories navigable with the remote.
- Canada and United States are selectable. The imported TBCPL list is the US directory snapshot; a region toggle is not proof that every third-party site is available in Canada. Regional availability needs to be checked with each provider.
- Manga and ordinary website entries are directory listings, not a promise that a Roku channel can read or play them.

## Provider app spaces

Selecting any directory entry now opens a dedicated full-screen, 16:9 native PREFLIX provider app space. Each space displays the provider name, category, description, and integration status, with remote-friendly action and Back navigation. This is the native TV app shell for each TBCPL listing; it is not a webview and does not pretend an unsupported website is playable.

The official Roku app shortcuts now include The Roku Channel, Tubi, Pluto TV, Plex, YouTube, Netflix, Disney+, Hulu (US), Max (US), Apple TV, Prime Video, Paramount+, Peacock (US), and Crunchyroll through The Roku Channel (US only; Roku-billed Crunchyroll Premium is required). These are Roku channel IDs used by the Roku launch API; the destination app must be installed and available on the device/region. PREFLIX does not install subscriptions or sign users in—the provider's own app handles that. Hulu, Max, and Peacock are shown only in the US region. Entries with a configured authorized stream can use the native player.

Other TBCPL entries open their own app space but remain marked as awaiting a supported provider integration. Roku does not provide a general-purpose browser that can embed arbitrary websites inside a native channel. A website URL is not a video stream URL. Direct playback requires a provider-authorized Roku-compatible media stream (for example HLS, DASH, or MP4) and any required authentication/DRM support. PREFLIX does not scrape webpages, extract hidden streams, bypass DRM, or relay third-party content.

No direct TBCPL stream has been verified or wired into the native player. The full 16-region selector from TBCPL is also not implemented yet; the current selector is Canada/United States only.

## Native player

A SceneGraph Video player is included for future provider-authorized streams. A service can supply:
- `streamUrl`: a direct media manifest or file URL
- `streamFormat`: `hls`, `dash`, `mp4`, `mkv`, or `ism`

The player reports buffering, playback, completion, and errors. Press Back to return to the directory. The player component is infrastructure; it does not make unsupported websites playable.

## Packaging and installation

The GitHub Actions workflow packages `roku/` into a sideload ZIP with `manifest` at the ZIP root and checks the required files/XML. Packaging is not a BrightScript compile, Roku certification, or hardware test.

To install, enable Roku developer mode, find the device IP under Settings > Network > About, then upload the ZIP through the Roku developer installer from a browser on the same network.

The channel has not yet been installed or tested on the Boldever C100R projector. The final remote, video playback, focus, and screen-layout checks must happen on that device.

## Safety note

TBCPL is a directory of third-party destinations, not the operator of those sites. External destinations can change, show aggressive ads, request downloads, or collect information. PREFLIX does not install third-party apps or download files from those sites. Use official Roku channels and provider websites where possible.

Roku UI layout update: button groups are configured for horizontal navigation rows.

Remote navigation fix: directional focus transitions use focus-chain checks.


## Movies & TV discovery catalog

A native **DISCOVER** screen is included with Trending, Movies, and TV Shows views. It uses the TMDB API to load current popular/trending title metadata and poster artwork; it does not provide video streams or unlock paid services. TMDB requires an API key. Add a GitHub Actions repository secret named `TMDB_API_KEY`; the Roku package workflow injects it into the generated sideload ZIP. For a local package, replace `YOUR_TMDB_API_KEY` in `roku/source/CatalogConfig.brs`. For non-commercial use, follow TMDB's attribution requirements and terms; commercial use requires a separate license. This product uses the TMDB API but is not endorsed or certified by TMDB. See [TMDB API setup](https://developer.themoviedb.org/docs/getting-started) and [TMDB attribution requirements](https://developer.themoviedb.org/docs/faq).

The catalog is metadata-only at this stage. Selecting a title displays its overview; it does not claim that the title is playable in PREFLIX. Playback must be connected separately to authorized services.
