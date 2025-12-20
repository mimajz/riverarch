#!/bin/bash

# Script to increment build number and build iOS IPA and/or Android App Bundle
# Interactive script that lets you choose which platforms to build

set -e  # Exit on any error

echo "🔨 Build Release Script"
echo "======================"
echo ""

# Interactive platform selection
BUILD_IOS=false
BUILD_ANDROID=false

echo "Select platforms to build:"
echo ""

# Use select menu for platform choice
echo "1) Build iOS only"
echo "2) Build Android only"
echo "3) Build both iOS and Android (default)"
echo "4) Cancel"
echo ""
read -p "Enter your choice [1-4] (default: 3): " choice

# Set default to 3 if user just hits enter
if [ -z "$choice" ]; then
  choice="3"
fi

case $choice in
  1)
    BUILD_IOS=true
    BUILD_ANDROID=false
    ;;
  2)
    BUILD_IOS=false
    BUILD_ANDROID=true
    ;;
  3)
    BUILD_IOS=true
    BUILD_ANDROID=true
    ;;
  4)
    echo "❌ Build cancelled by user"
    exit 0
    ;;
  *)
    echo "❌ Invalid choice. Exiting."
    exit 1
    ;;
esac

echo ""
echo "✅ Selected platforms:"
if [ "$BUILD_IOS" = true ]; then
  echo "  ✅ iOS"
fi
if [ "$BUILD_ANDROID" = true ]; then
  echo "  ✅ Android"
fi
echo ""

# Read the current version line from pubspec.yaml
CURRENT_VERSION=$(grep "^version:" pubspec.yaml)
echo "Current version: $CURRENT_VERSION"
echo ""

# Extract version parts
VERSION_STRING=$(echo $CURRENT_VERSION | sed -n 's/version: \(.*\)+.*/\1/p')
BUILD_NUMBER=$(echo $CURRENT_VERSION | sed -n 's/.*+\(.*\)/\1/p')
IFS='.' read -r MAJOR MINOR PATCH <<< "$VERSION_STRING"

echo "Current version: $MAJOR.$MINOR.$PATCH"
echo "Current build number: $BUILD_NUMBER"
echo ""
echo "Select version increment type:"
echo "1) Increment build number only (default)"
echo "2) $MAJOR.$MINOR.$PATCH -> $MAJOR.$MINOR.$((PATCH + 1))"
echo "3) $MAJOR.$MINOR.$PATCH -> $MAJOR.$((MINOR + 1)).0"
echo "4) $MAJOR.$MINOR.$PATCH -> $((MAJOR + 1)).0.0"
echo ""
read -p "Enter your choice [1-4] (default: 1): " version_choice

# Set default to 1 if user just hits enter
if [ -z "$version_choice" ]; then
  version_choice="1"
fi

# Calculate new version based on user choice
case $version_choice in
  1)
    # Increment build number only
    NEW_MAJOR=$MAJOR
    NEW_MINOR=$MINOR
    NEW_PATCH=$PATCH
    NEW_BUILD_NUMBER=$((BUILD_NUMBER + 1))
    ;;
  2)
    # Increment patch version and reset build number
    NEW_MAJOR=$MAJOR
    NEW_MINOR=$MINOR
    NEW_PATCH=$((PATCH + 1))
    NEW_BUILD_NUMBER=1
    ;;
  3)
    # Increment minor version and reset patch and build number
    NEW_MAJOR=$MAJOR
    NEW_MINOR=$((MINOR + 1))
    NEW_PATCH=0
    NEW_BUILD_NUMBER=1
    ;;
  4)
    # Increment major version and reset minor, patch and build number
    NEW_MAJOR=$((MAJOR + 1))
    NEW_MINOR=0
    NEW_PATCH=0
    NEW_BUILD_NUMBER=1
    ;;
  *)
    echo "❌ Invalid choice. Exiting."
    exit 1
    ;;
esac

echo ""
echo "New version: $NEW_MAJOR.$NEW_MINOR.$NEW_PATCH+$NEW_BUILD_NUMBER"
echo ""
read -p "Proceed with version update and building? (Y/n): " confirm

# Set default to Y if user just hits enter
if [ -z "$confirm" ]; then
  confirm="y"
fi

if [ "$confirm" != "y" ] && [ "$confirm" != "Y" ]; then
  echo "❌ Build cancelled by user"
  exit 0
fi

# Update the version line in pubspec.yaml
sed -i.bak "s/version: .*/version: $NEW_MAJOR.$NEW_MINOR.$NEW_PATCH+$NEW_BUILD_NUMBER/" pubspec.yaml

# Remove backup file created by sed
rm pubspec.yaml.bak

echo ""
echo "✅ Version updated to $NEW_MAJOR.$NEW_MINOR.$NEW_PATCH+$NEW_BUILD_NUMBER"
echo ""

# Build iOS IPA
if [ "$BUILD_IOS" = true ]; then
  echo "🍎 Building iOS IPA..."
  flutter build ipa --release
  echo "✅ iOS build complete!"
  echo ""
fi

# Build Android AppBundle
if [ "$BUILD_ANDROID" = true ]; then
  echo "🤖 Building Android App Bundle..."
  flutter build appbundle --release
  echo "✅ Android build complete!"
  echo ""
fi

echo "✨ All builds complete! New version: $NEW_MAJOR.$NEW_MINOR.$NEW_PATCH+$NEW_BUILD_NUMBER"

