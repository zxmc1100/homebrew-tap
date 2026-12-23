cask "keepawake" do
  version "2.1"
  sha256 "6a9b037228196a0db932dd44b7514416af23f24d1ca9e89de7f7cf6a0aaa7628"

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
