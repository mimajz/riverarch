# riverarch

[![Powered by Mason](https://img.shields.io/endpoint?url=https%3A%2F%2Ftinyurl.com%2Fmason-badge)](https://github.com/felangel/mason)

A Mason brick for generating Flutter applications with Riverpod architecture, GoRouter navigation, and modern development practices.

## Overview

`riverarch` is a comprehensive Flutter project template that generates a production-ready app structure with:

- **Riverpod** for reactive state management
- **GoRouter** for declarative routing and navigation
- **Clean Architecture** with feature-based organization
- **Localization** support with slang
- **Material Design 3** with light and dark themes
- **Code Generation** for routes, providers, and models
- **Optional Backend** integration (AppWrite)
- **Optional Database** support (Hive or Drift)
- **riverpod_lint** via Dart's analysis_server_plugin (no `custom_lint`)

## Installation

```bash
mason add riverarch
```

Or install globally:

```bash
mason add -g riverarch
```

## Usage

Generate a new Flutter app:

```bash
mason make riverarch
```

The brick will prompt you for:

- **App Name**: The name of your application
- **Organization ID**: Your organization identifier (e.g., `com.example`)
- **Backend**: Choose between no backend or AppWrite integration
- **Database**: Choose between no database, Hive, or Drift local storage
- **Phone only**: Restrict the app to phones (no iPad or Android tablets). Default is yes.

## Generated Project Structure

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

When Drift is selected, a `lib/database/` folder is also generated with a starter schema and Riverpod provider. When Hive is selected, a `lib/hive/` folder is generated for adapters.

## Key Features

### State Management

- Riverpod with code generation for type-safe providers
- Reactive state management with hooks support

### Navigation

- GoRouter with code generation for type-safe routes
- Declarative routing configuration

### Localization

- Multi-language support with slang
- Code-generated translation files

### Architecture

- Feature-based modular structure
- Separation of concerns
- Clean architecture principles

### Development Tools

- Interactive build script for iOS/Android releases
- Automated version management
- Code generation for boilerplate reduction

## Dependencies

The generated project includes:

- `hooks_riverpod` - State management
- `go_router` - Navigation
- `slang` - Localization
- `material_ui` - Material Design widgets (replaces the deprecated `package:flutter/material.dart`)
- `freezed` - Immutable classes
- `flutter_hooks` - React hooks for Flutter
- `riverpod_lint` - Riverpod analyzer plugin (configured in `analysis_options.yaml`)
- Optional: `appwrite` (if backend selected)
- Optional: `hive_ce` (if Hive database selected)
- Optional: `drift` / `drift_flutter` (if Drift database selected)

## Requirements

- Flutter SDK 3.50 or higher (Dart 3.14; required by current Riverpod, GoRouter, and analyzer plugins)
- Dart SDK
- Mason CLI

## Resources

- [Mason Documentation][1]
- [Riverpod Documentation][2]
- [GoRouter Documentation][3]
- [Drift Documentation][4]

[1]: https://docs.brickhub.dev
[2]: https://riverpod.dev
[3]: https://pub.dev/packages/go_router
[4]: https://drift.simonbinder.eu
