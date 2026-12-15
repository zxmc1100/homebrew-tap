cask "rfinder" do
  version "0.1.7"
  sha256 "87b9e0c31da46db3f807a018b842305067aaa4c3ed5fa1433fdfa69454c6c3ce"

  url "https://github.com/zxmc1100/rFinder/releases/download/v#{version}/rFinder-#{version}.zip"
  name "rFinder"
  desc "File manager that looks like Finder, with a Rust engine"
  homepage "https://github.com/zxmc1100/rFinder"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "rFinder.app"

  uninstall quit: "io.github.zxmc1100.rFinder"

  zap trash: [
    "~/Library/Application Support/rFinder",
    "~/Library/Caches/io.github.zxmc1100.rFinder",
    "~/Library/Preferences/io.github.zxmc1100.rFinder.plist",
  ]

  caveats <<~EOS
    If you turned on "Use rFinder instead of Finder", turn it off before you
    uninstall, or run:
      #{appdir}/rFinder.app/Contents/MacOS/rFinder --restore-finder
  EOS
end
