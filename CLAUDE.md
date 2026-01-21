# Flutter Template

A minimal Flutter template with reusable boilerplate for personal apps.

## Features

- Multi-provider initialization pattern
- Persistent settings with SharedPreferences
- PWA install support (web)
- Platform-agnostic service abstraction
- Material 3 theming with dark mode support

## Build Commands

### Debug APK (for phone testing)
```bash
flutter build apk --debug
```
Output: `build/app/outputs/flutter-apk/app-debug.apk`

### Release APK (smaller, optimized)
```bash
flutter build apk --release --split-per-abi
```
Output: `build/app/outputs/flutter-apk/app-arm64-v8a-release.apk`

### Web Build (PWA with offline support)
```bash
flutter build web --release --pwa-strategy offline-first
```
Output: `build/web/` directory with static files

### Run Tests
```bash
flutter test
```

### Analyze Code
```bash
flutter analyze
```

## Project Structure

```
lib/
├── main.dart                 # Multi-provider app setup
├── models/
│   └── app_settings.dart     # Settings data model
├── services/
│   ├── pwa_service.dart      # Platform-agnostic PWA wrapper
│   ├── pwa_service_web.dart  # Web implementation
│   └── pwa_service_stub.dart # Mobile/desktop stub
└── ui/
    ├── providers/
    │   └── settings_provider.dart  # Persistent settings
    └── screens/
        └── home_screen.dart  # Placeholder home screen
```

## Key Patterns

### 1. Provider Initialization
```dart
main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final settings = SettingsProvider();
  await settings.initialize();
  runApp(MyApp(settingsProvider: settings));
}
```

### 2. Platform-Agnostic Services (Conditional Imports)
```dart
export 'pwa_service_stub.dart'
    if (dart.library.js_interop) 'pwa_service_web.dart';
```

### 3. Persistent Settings
- Async `initialize()` method
- SharedPreferences storage
- `notifyListeners()` on changes

## Customization

1. Update `pubspec.yaml` with your app name
2. Update `web/manifest.json` with app details
3. Replace icons in `web/icons/`
4. Modify `lib/models/app_settings.dart` for your settings
5. Add screens to `lib/ui/screens/`

## Dependencies

- `provider` - State management
- `shared_preferences` - Persistent storage
- `cupertino_icons` - iOS-style icons
