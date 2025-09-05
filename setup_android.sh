#!/bin/bash

echo "🚀 Setting up Android SDK for APK building..."
echo ""

# Check if Android Studio is installed
if ! command -v android-studio &> /dev/null; then
    echo "❌ Android Studio not found. Please install it first:"
    echo "   1. Go to: https://developer.android.com/studio"
    echo "   2. Download and install Android Studio"
    echo "   3. Run this script again"
    echo ""
    echo "Alternatively, you can use the web version which is already built!"
    echo "📁 Web version location: build/web/"
    exit 1
fi

echo "✅ Android Studio found!"
echo ""

# Set up environment variables
echo "🔧 Setting up environment variables..."

# Add to .zshrc
if [ -f ~/.zshrc ]; then
    if ! grep -q "ANDROID_HOME" ~/.zshrc; then
        echo "" >> ~/.zshrc
        echo "# Android SDK" >> ~/.zshrc
        echo "export ANDROID_HOME=\$HOME/Library/Android/sdk" >> ~/.zshrc
        echo "export PATH=\$PATH:\$ANDROID_HOME/emulator" >> ~/.zshrc
        echo "export PATH=\$PATH:\$ANDROID_HOME/platform-tools" >> ~/.zshrc
        echo "export PATH=\$PATH:\$ANDROID_HOME/tools" >> ~/.zshrc
        echo "export PATH=\$PATH:\$ANDROID_HOME/tools/bin" >> ~/.zshrc
        echo "✅ Environment variables added to ~/.zshrc"
    else
        echo "✅ Environment variables already set"
    fi
fi

# Add to .bash_profile
if [ -f ~/.bash_profile ]; then
    if ! grep -q "ANDROID_HOME" ~/.bash_profile; then
        echo "" >> ~/.bash_profile
        echo "# Android SDK" >> ~/.bash_profile
        echo "export ANDROID_HOME=\$HOME/Library/Android/sdk" >> ~/.bash_profile
        echo "export PATH=\$PATH:\$ANDROID_HOME/emulator" >> ~/.bash_profile
        echo "export PATH=\$PATH:\$ANDROID_HOME/platform-tools" >> ~/.bash_profile
        echo "export PATH=\$PATH:\$ANDROID_HOME/tools" >> ~/.bash_profile
        echo "export PATH=\$PATH:\$ANDROID_HOME/tools/bin" >> ~/.bash_profile
        echo "✅ Environment variables added to ~/.bash_profile"
    fi
fi

echo ""
echo "🔄 Reloading shell environment..."
source ~/.zshrc 2>/dev/null || source ~/.bash_profile 2>/dev/null

echo ""
echo "🔍 Checking Flutter doctor..."
flutter doctor

echo ""
echo "📱 Building APK..."
flutter build apk --release

if [ $? -eq 0 ]; then
    echo ""
    echo "🎉 APK built successfully!"
    echo "📁 Location: build/app/outputs/flutter-apk/app-release.apk"
    echo ""
    echo "📱 To install on Android device:"
    echo "   1. Transfer APK to your Android device"
    echo "   2. Enable 'Unknown Sources' in Android settings"
    echo "   3. Tap the APK file to install"
    echo "   4. Open the app and enjoy!"
else
    echo ""
    echo "❌ APK build failed. Please check the errors above."
    echo "💡 You can still use the web version: build/web/"
fi
