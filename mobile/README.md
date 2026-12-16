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

## iPhone IPA for SideInstaller

The **PREFLIX iOS IPA** workflow builds an unsigned iOS app on GitHub's macOS runner, packages it as `PREFLIX-unsigned.ipa`, and uploads it as the `preflix-ios-unsigned-ipa` Actions artifact. It does not require paid Apple Developer membership, signing certificates, provisioning profiles, or Apple credentials in GitHub.

To install it:

1. Open the repository's Actions tab and select the latest successful **PREFLIX iOS IPA** run.
2. Download the `preflix-ios-unsigned-ipa` artifact and extract the ZIP to get `PREFLIX-unsigned.ipa`.
3. Transfer the IPA to your iPhone (for example, through iCloud Drive or the Files app).
4. In the official SideInstaller app, choose **Custom .ipa**, select the file, and follow its on-device signing and install prompts.

SideInstaller uses your Apple Account on your device to sign and install the IPA. Free Apple Account provisioning has Apple's normal limits, including a short signing period and app-ID limits. Check SideInstaller's current help for iOS-version-specific setup requirements. Only install SideInstaller from https://sideinstaller.net/ or its official GitHub repository.

## Notes

- Mobile opens third-party services in the system browser for compatibility. It does not bypass DRM, subscriptions, regional limits, or provider restrictions.
- The mobile app is intentionally separate from the Electron Windows build.
- An unsigned IPA is not directly installable by iOS; it must be signed by SideInstaller or another compatible sideloading tool.
