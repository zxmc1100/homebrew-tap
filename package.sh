#!/bin/bash
# Signs, notarizes and zips an app, then writes its version and checksum into its cask. Publishes nothing.
#   ./package.sh path/to/App.app cask-name [entitlements.plist]
# Needs, once:
#   a "Developer ID Application" certificate: Xcode > Settings > Accounts > Manage Certificates > +
#   xcrun notarytool store-credentials notary --apple-id YOU --team-id TEAM
# IDENTITY=- signs ad hoc and skips Apple, to try a build: macOS blocks it on other Macs until allowed by hand.
set -euo pipefail
app=$1
cask="$(cd "$(dirname "$0")" && pwd)/Casks/$2.rb"
identity=${IDENTITY:-Developer ID Application}
version=$(plutil -extract CFBundleShortVersionString raw "$app/Contents/Info.plist")
name=$(basename "$app" .app)
zip="$(dirname "$app")/${name// /-}-$version.zip"
pack() { rm -f "$zip"; ditto -c -k --norsrc --noextattr --keepParent "$app" "$zip"; }

codesign --force --options runtime --timestamp ${3:+--entitlements "$3"} --sign "$identity" "$app"
pack
if [[ $identity != - ]]; then
  xcrun notarytool submit "$zip" --keychain-profile notary --wait
  xcrun stapler staple "$app"   # fails if Apple refused it
  pack
fi
sha=$(shasum -a 256 "$zip" | cut -d ' ' -f 1)
sed -i '' -e "s/^  version .*/  version \"$version\"/" -e "s/^  sha256 .*/  sha256 \"$sha\"/" "$cask"
echo "$zip"
