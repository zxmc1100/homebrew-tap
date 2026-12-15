cask "ultimate-vj" do
  version "1.0"
  sha256 "297187ae4f0d7ae0553b51934003cb6d331aa05b35fc1786258f96f9b1bdb6df"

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
