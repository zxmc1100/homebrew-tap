cask "ultimate-vj" do
  version "1.1"
  sha256 "1aa5713d586a1a7455e3a0781a59799b4233bcb1e81fbf78031af7af4e19a237"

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
