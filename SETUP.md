# Quick Setup Guide

## Prerequisites Check

Before running the app, ensure you have:

1. ✅ Flutter SDK installed (run `flutter --version`)
2. ✅ An emulator/simulator or physical device connected
3. ✅ VS Code with Flutter and Dart extensions (recommended)

## Setup Steps

### 1. Install Dependencies
Open a terminal in the project directory and run:
```bash
flutter pub get
```

### 2. Verify Flutter Setup
```bash
flutter doctor
```
Fix any issues reported by Flutter Doctor.

### 3. Check Connected Devices
```bash
flutter devices
```

### 4. Run the App

**Option A: Using Terminal**
```bash
flutter run
```

**Option B: Using VS Code**
- Press `F5` or click the "Run and Debug" icon
- Select "Flutter: Run"

**Option C: Using Command Palette**
- Press `Ctrl+Shift+P` (Windows/Linux) or `Cmd+Shift+P` (Mac)
- Type "Flutter: Launch Emulator" to start an emulator
- Then press `F5` to run

## Project Structure Overview

```
lib/
├── main.dart                    # App entry point
├── providers/
│   └── counter_provider.dart    # State management
└── screens/
    └── home_screen.dart         # Main UI

pubspec.yaml                     # Dependencies configuration
README.md                        # Full project documentation
```

## Common Commands

```bash
# Install dependencies
flutter pub get

# Run the app
flutter run

# Run in release mode (optimized)
flutter run --release

# Run on specific device
flutter run -d <device_id>

# Hot reload (during development)
Press 'r' in terminal

# Hot restart (during development)
Press 'R' in terminal

# Clean build
flutter clean
flutter pub get
flutter run

# Build APK for Android
flutter build apk

# Build for iOS (Mac only)
flutter build ios
```

## Troubleshooting

### Dependencies Not Found
```bash
flutter clean
flutter pub get
```

### Emulator Not Starting
```bash
flutter emulators
flutter emulators --launch <emulator_id>
```

### Build Errors
```bash
flutter clean
flutter pub cache repair
flutter pub get
```

## Understanding the Code

### 1. Provider Setup (main.dart)
The `ChangeNotifierProvider` wraps the entire app, making the counter state available everywhere.

### 2. State Management (counter_provider.dart)
The `CounterProvider` class manages the counter value and notifies listeners when it changes.

### 3. UI Updates (home_screen.dart)
The `Consumer` widget listens to provider changes and rebuilds only when necessary.

## Next Steps

1. ✅ Run the app and test the counter functionality
2. 📖 Read the full README.md for detailed explanations
3. 🔧 Experiment with the code to understand Provider better
4. 🚀 Extend the app with your own features

## Resources

- [Flutter Documentation](https://docs.flutter.dev/)
- [Provider Package](https://pub.dev/packages/provider)
- [Dart Language Tour](https://dart.dev/guides/language/language-tour)

---

Need help? Check the main README.md file for comprehensive documentation!
