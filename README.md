# Highrise Market — Android starter

This is a starter UI for an Android Flutter app. **It is not yet a fully online marketplace.** Accounts, cloud database, listings, chat, secure transactions, owner/admin access and bot integrations still require configuration, server-side rules, secrets and testing.

## Build an APK using GitHub Actions
1. Upload the contents of this ZIP to your existing `Highrise-Market` GitHub repository (including the `.github` folder).
2. Open the repository's **Actions** tab and allow workflows if prompted.
3. Select **Build Android APK**, then **Run workflow** if the workflow isn't triggered by the upload.
4. When the run finishes successfully, open it and download the artifact named `HighriseMarket-debug-apk`.
5. Extract the artifact and install the APK on Android. If Android asks, allow installation from this source.

The workflow creates a temporary Flutter project, copies in this starter screen, and builds a debug APK. It does not deploy a backend or make the app online yet.
