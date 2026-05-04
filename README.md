# OpenEarable 2.0 App

A Flutter app for connecting to OpenEarable devices, configuring sensors, viewing live sensor data, updating firmware, and running research-oriented example apps.

This repository contains the OpenEarable mobile app under `app-main/open_wearable`.

## Features

- Connect to OpenEarable devices over Bluetooth
- View connected device details, battery status, firmware version, and left/right ear position
- Configure sensor streaming frequencies
- View live sensor values and charts
- Record sensor data as CSV files
- Run built-in apps:
  - Posture Tracker
  - Heart Tracker
  - EgemenApp for custom multi-sensor recording
- Android firmware update flow
- Local log viewing and export utilities

## Project Structure

```text
app-main/
  open_wearable/          Flutter application
    lib/                  Dart source code
    android/              Android project files
    ios/                  iOS project files
    scripts/              Helper scripts for build and cleanup
```

## Requirements

- Flutter SDK installed and available in `PATH`
- Android Studio or Xcode, depending on target platform
- An OpenEarable device with compatible firmware
- A physical Android or iOS device for Bluetooth testing

## Getting Started

Clone the repository:

```bash
git clone https://github.com/Egosis/OpenEarable2_0App.git
cd OpenEarable2_0App/app-main/open_wearable
flutter pub get
```

Run in debug mode:

```bash
flutter run
```

Run in release mode:

```bash
flutter run --release
```

## Helper Scripts

From `app-main/open_wearable`:

```bash
./scripts/ios
```

Runs the app in release mode with `flutter run --release`.

```bash
./scripts/android
```

Builds a release APK and copies it to:

```text
~/Desktop/open_earable.apk
```

```bash
./scripts/delete_unecessary
```

Removes generated/cache folders before committing or uploading to GitHub.

## Notes

Generated folders such as `build/`, `.dart_tool/`, `ios/Pods/`, Android Gradle caches, and release APK outputs should not be committed. They are ignored or can be removed with the cleanup script.

## License

See `app-main/LICENSE`.
