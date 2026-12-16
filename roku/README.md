# PREFLIX for Roku

PREFLIX for Roku is a dedicated SceneGraph channel with a 16:9 TV-first interface (1280×720 logical layout). It is designed for a television/projector and Roku remote, not a stretched phone UI.

## Included
- Six TBCPL-inspired sections: Movies & Shows, Anime, Manga, Live TV & Sports, Paid Services, and Apps.
- On-device text search across the directory.
- Remote navigation between search, categories, and service listings.
- Quick-launch support for configured Roku channels: Tubi, Pluto TV, Plex, and YouTube.
- Informational entries for official services that do not yet have a verified launch mapping in this project.

## Directory and playback limits
TBCPL lists many third-party destinations. Their authorization and Roku compatibility are not established by the directory itself, so PREFLIX does not reproduce potentially unauthorized streaming links or scrape/embed third-party streams. The Roku app focuses on official services, legal free options, and supported Roku channels.

Roku channels do not provide a general-purpose browser for embedding arbitrary websites. Services without a verified Roku channel mapping are shown as information only; install their official Roku app separately if it is available in your region. Manga reading is not rendered inside PREFLIX.

## Build and install
The GitHub Actions workflow packages this directory into a sideload ZIP with `manifest` at the ZIP root. The package workflow checks required files and creates an archive; it does not compile BrightScript or certify runtime compatibility.

To install, enable Roku developer mode, find the device IP under Settings > Network > About, then upload the ZIP through the Roku developer installer from a browser on the same network.

The app has not been tested on the Boldever C100R projector. Final installation and remote testing must happen on that device.