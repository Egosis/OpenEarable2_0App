# OpenEarable 2.0 App

A Flutter app for connecting to OpenEarable devices, configuring sensors, viewing live sensor data, updating firmware, and running research-oriented example apps.

This repository contains the Flutter application at the repository root.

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
lib/                  Dart source code
android/              Android project files
ios/                  iOS project files
scripts/              Helper scripts for build and cleanup
Makefile              Short development commands
```

## Requirements

- Flutter SDK installed and available in `PATH`
- Android Studio or Xcode, depending on target platform
- An OpenEarable device with compatible firmware
- A physical Android or iOS device for Bluetooth testing

## Getting Started

### 1. Download the Project

Run this command in the folder where you want to keep the project:

```bash
git clone https://github.com/Egosis/OpenEarable2_0App.git
```

### 2. Enter the Project Folder

Run this after cloning:

```bash
cd OpenEarable2_0App
```

All commands below assume you are inside this folder.

### 3. Install Flutter Dependencies

Run this once after downloading the project:

```bash
flutter pub get
```

### 4. Run the App in Debug Mode

Use this during development:

```bash
flutter run
```

### 5. Run the App in Release Mode

Use this when you want to test the optimized app on a connected phone:

```bash
flutter run --release
```

## Common Commands

Run these commands from the repository root folder: `OpenEarable2_0App`.

### iOS Release Run

```bash
make ios
```

This runs:

```bash
flutter run --release
```

### Android APK Build

```bash
make android
```

This builds a release APK and copies it to your Desktop:

```text
~/Desktop/open_earable.apk
```

### Clean Generated Files

```bash
make clean
```

Run this before committing or uploading to GitHub. It removes generated/cache folders such as `build/`, `.dart_tool/`, `ios/Pods/`, Android Gradle caches, and local APK output folders.

### Show All Make Commands

```bash
make help
```

### Run Flutter Analyze

```bash
make analyze
```

## Direct Script Commands

The `make` commands above call scripts inside the `scripts/` folder. You can also run the scripts directly if needed.

Run iOS release:

```bash
./scripts/ios
```

Build Android APK:

```bash
./scripts/android
```

Clean generated files:

```bash
./scripts/delete_unecessary
```

## Notes

Generated folders such as `build/`, `.dart_tool/`, `ios/Pods/`, Android Gradle caches, and release APK outputs should not be committed. They are ignored or can be removed with the cleanup script.

## License

See `LICENSE`.
