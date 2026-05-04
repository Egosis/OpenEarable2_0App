# Open Wearable Flutter App

Flutter source for the OpenEarable 2.0 mobile app.

## Main Capabilities

- Bluetooth connection to OpenEarable devices
- Device detail page with name, battery, firmware, and left/right ear position
- Sensor configuration and live sensor visualization
- CSV recording workflows
- EgemenApp custom recording flow
- Android firmware update support
- Local logs and export tools

## Setup

```bash
flutter pub get
```

## Run

```bash
flutter run
```

Release mode:

```bash
flutter run --release
```

## Build Android APK

```bash
./scripts/android
```

The APK is copied to:

```text
~/Desktop/open_earable.apk
```

## Run iOS Release

```bash
./scripts/ios
```

## Clean Generated Files

Before pushing to GitHub, run:

```bash
./scripts/delete_unecessary
```

This removes generated build/cache outputs such as `.dart_tool/`, `build/`, `ios/Pods/`, Android Gradle caches, and local APK output folders.

## Important Source Areas

```text
lib/main.dart                                      App startup and providers
lib/router.dart                                    App routes
lib/view_models/wearables_provider.dart            Connected device state
lib/view_models/sensor_recorder_provider.dart      Recorder state
lib/widgets/devices/                               Device UI
lib/widgets/sensors/                               Sensor UI
lib/apps/heart_tracker/widgets/egemen_app_page.dart EgemenApp recording flow
```
