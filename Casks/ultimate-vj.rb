cask "ultimate-vj" do
  version "1.2"
  sha256 "b9a3e932c1dc87e9ab7904e4a9ffb52536f65a6eb5cfa41e071786d22672eec3"

  url "https://github.com/zxmc1100/homebrew-tap/releases/download/ultimate-vj-#{version}/Ultimate-VJ-#{version}.zip"
  name "Ultimate VJ"
  desc "Live visuals that follow the music"
  homepage "https://github.com/zxmc1100/homebrew-tap"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Ultimate VJ.app"

  uninstall quit: "com.cxmc.ultimatevj"

  zap trash: [
    "~/Library/Application Support/Ultimate VJ",
    "~/Library/Caches/com.cxmc.ultimatevj",
    "~/Library/HTTPStorages/com.cxmc.ultimatevj",
    "~/Library/Preferences/com.cxmc.ultimatevj.plist",
  ]
end
