# PREFLIX Mobile

A separate phone-first Capacitor app. The Windows Electron application remains unchanged.

## Local setup

1. Install Node.js 20 or newer.
2. From this directory run `npm install`.
3. For Android, run `npx cap add android`, then `npx cap sync android`.
4. Open Android Studio with `npx cap open android`.
5. For iOS, run `npx cap add ios`, then `npx cap sync ios`; open with `npx cap open ios` on a Mac with Xcode.

## Automated Android APK

The GitHub Actions workflow builds a debug APK and uploads it as an Actions artifact whenever files in `mobile/` change. A debug APK is suitable for testing and direct installation after enabling installation from the source; a signed release APK should be created for public distribution.

## iPhone IPA

An iOS archive can only be built on macOS with Xcode. To export an installable, signed IPA, an Apple Developer signing certificate, matching provisioning profile, and bundle identifier/team configuration are required. These credentials must be added as GitHub Actions secrets before the iOS release workflow can export an IPA. Never commit signing certificates or passwords to the repository.

## Notes

- Mobile opens third-party services in the system browser for compatibility. It does not bypass DRM, subscriptions, regional limits, or provider restrictions.
- The mobile app is intentionally separate from the Electron Windows build.
