# Changelog

All notable changes to this brick will be documented in this file.

## 1.3.0+1

### Changed

- Migrated the generated app from deprecated `package:flutter/material.dart` to `package:material_ui`
- Added a `phoneOnly` make prompt (default yes) that removes iPad orientations and iPad device family, and limits Android to phone screen sizes
- Aligned `android/gradle.properties` with the current Flutter template flags

## 1.2.0+1

### Changed

- Bumped generated-app dependencies to current pub.dev versions (Riverpod 3.5, GoRouter 18, freezed 4, Drift 2.36, Appwrite 29, very_good_analysis 11). `build_runner` stays on 2.16 because 2.17 requires `build` 5, which `slang_build_runner` 4.19 does not allow yet.
- Raised the SDK constraint to Dart 3.14 / Flutter 3.50
- Aligned Android Gradle with the Flutter 3.50 template (AGP 9.3.1, Kotlin 2.4.20, Gradle 9.5.0)
- Raised the iOS deployment target to 15.0
- Timezone setup uses the full IANA database and no longer blocks launch when the device zone cannot be resolved
- Drift starter database now implements `schemaVersion`

## 1.1.0+1

### Changed

- Migrated linting from `custom_lint` host to native `riverpod_lint` `analysis_server_plugin`
- Bumped template dependencies to current pub.dev versions (Riverpod 3.4 / annotation 4.x, GoRouter, slang, Appwrite, etc.)

### Added

- **Drift** as a database option (alongside none and Hive), with starter schema and Riverpod provider

### Fixed

- Replaced leftover Hive generated stubs from another app with a minimal empty template

## 1.0.0+1

### Initial Release

- **Riverpod Architecture Template**: Complete Flutter app template with Riverpod for state management
- **GoRouter Navigation**: Declarative routing with code generation support
- **Clean Architecture**: Feature-based modular structure with separation of concerns
- **Localization**: Multi-language support with slang code generation
- **Material Design 3**: Light and dark theme support
- **Optional Backend**: AppWrite integration option
- **Optional Database**: Hive local storage option
- **Code Generation**: Automated code generation for routes, providers, and models
- **Build Script**: Interactive build script for iOS and Android releases with version management
- **Development Tools**: Comprehensive development setup with logging, extensions, and utilities
