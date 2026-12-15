cask "keepawake" do
  version "2.0"
  sha256 "c45ef9a267e49cb69e2783abf4273c2ab5a886e33b43719021f445cec0f357d4"

  url "https://github.com/zxmc1100/keepawake/releases/download/v#{version}/KeepAwake-#{version}.zip"
  name "KeepAwake"
  desc "Menu bar app that prevents sleep with the lid closed"
  homepage "https://github.com/zxmc1100/keepawake"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "KeepAwake.app"

  # The root helper the app installs the first time Keep Awake is turned on. Stopping it gives sleep back.
  uninstall launchctl: [
              "com.zxmc.keepawake.guard",
              "com.zxmc.keepawake.reset",
            ],
            quit:      "com.zxmc.keepawake"

  zap trash: "~/Library/Preferences/com.zxmc.keepawake.plist"
end
