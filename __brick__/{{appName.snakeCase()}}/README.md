# {{appName}}

A Flutter application built with Riverpod, GoRouter, and modern Flutter architecture patterns.

## Overview

{{appName}} is a Flutter application that follows clean architecture principles and uses state-of-the-art Flutter packages for building scalable and maintainable mobile applications.

## Features

- **State Management**: Built with Riverpod for reactive state management
- **Navigation**: GoRouter for declarative routing and navigation
- **Localization**: Multi-language support with slang
- **Theme**: Material Design 3 with light and dark theme support
- **Architecture**: Clean, modular architecture with feature-based organization
- **Code Generation**: Automated code generation for routes, providers, and models

## Getting Started

### Prerequisites

- Flutter SDK (^3.10.4 or higher)
- Dart SDK
- Android Studio / Xcode (for mobile development)
- VS Code or Android Studio (recommended IDEs)

### Installation

1. Clone the repository:

```bash
git clone <repository-url>
cd {{appName.snakeCase()}}
```

2. Install dependencies:

```bash
flutter pub get
```

3. Generate code:

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

4. Run the app:

```bash
flutter run
```

## Project Structure

```
lib/
├── app.dart                 # Main app widget
├── main.dart                # Application entry point
├── config/                  # App configuration (routing, providers)
├── core/                    # Core utilities, extensions, and services
│   ├── extensions/          # Dart extensions
│   ├── providers/           # Core providers
│   ├── services/            # Core services
│   └── utils/               # Utility functions
├── features/                # Feature modules
│   ├── home/                # Home feature
│   ├── main/                # Main feature
│   └── settings/           # Settings feature
├── localization/            # Localization files and providers
├── logging/                 # Logging utilities
└── theme/                   # Theme configuration
```

## Development

### Code Generation

This project uses code generation for:

- Riverpod providers (`riverpod_generator`)
- GoRouter routes (`go_router_builder`)
- Localization (`slang_build_runner`)
- Freezed models (`freezed`)
- JSON serialization (`json_serializable`)

Run code generation:

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

Watch for changes:

```bash
flutter pub run build_runner watch --delete-conflicting-outputs
```

### Running Tests

```bash
flutter test
```

### Linting

```bash
flutter analyze
```

## Building

### iOS and Android

Use the interactive build script to build release versions for iOS and/or Android. The script will:

- Let you choose which platforms to build (iOS, Android, or both)
- Handle version number incrementing (build number, patch, minor, or major version)
- Build iOS IPA and/or Android App Bundle

```bash
./build.sh
```

The script will guide you through:

1. Platform selection (iOS only, Android only, or both)
2. Version increment type (build number, patch, minor, or major)
3. Confirmation before building

### Web

For web builds, use the standard Flutter command:

```bash
flutter build web --release
```

## Configuration

### App Icons

Generate app icons:

```bash
flutter pub run flutter_launcher_icons:main
```

### Splash Screen

Splash screen configuration is managed via `flutter_native_splash.yaml`.

```bash
flutter pub run flutter_native_splash:create
```

## Dependencies

Key dependencies:

- `hooks_riverpod` - State management
- `go_router` - Navigation
- `slang` - Localization
- `freezed` - Immutable classes
- `flutter_hooks` - React hooks for Flutter

See `pubspec.yaml` for the complete list of dependencies.

## License

[Add your license information here]

## Contributing

[Add contribution guidelines here]
