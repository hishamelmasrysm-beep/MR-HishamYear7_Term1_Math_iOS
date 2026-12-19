#!/bin/bash
set -e
echo "=== Smart School Year 7 Term 1 Math — iOS Xcode Setup ==="
npm install
if [ ! -d "ios" ]; then
  npx cap add ios
fi
if [ -f "assets/AppIcon-1024.png" ] && [ -d "ios/App/App/Assets.xcassets/AppIcon.appiconset" ]; then
  cp assets/AppIcon-1024.png ios/App/App/Assets.xcassets/AppIcon.appiconset/AppIcon-512@2x.png
fi
npx cap sync ios
npx cap open ios
