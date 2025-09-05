#!/bin/bash

echo "🚀 Starting Udemy Free Courses Flutter App..."
echo ""

# Check if Flutter is installed
if ! command -v flutter &> /dev/null; then
    echo "❌ Flutter is not installed. Please install Flutter first."
    echo "Visit: https://flutter.dev/docs/get-started/install"
    exit 1
fi

# Check Flutter version
echo "📱 Flutter version:"
flutter --version
echo ""

# Get dependencies
echo "📦 Getting Flutter dependencies..."
flutter pub get

# Check for connected devices
echo "🔍 Checking for connected devices..."
flutter devices

echo ""
echo "🎯 Starting the app..."
echo "Press 'r' to hot reload, 'R' to hot restart, or 'q' to quit"
echo ""

# Run the app
flutter run
