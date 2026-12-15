cask "rfinder" do
  version "0.1.4"
  sha256 "bbb754fc6ecc268a8061405005458fc0fb702d71854e38885b71cf6c16fcab32"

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
    rFinder is not notarized by Apple, so macOS blocks it the first time.
    Allow it in System Settings > Privacy & Security > Open Anyway.

    If you turned on "Use rFinder instead of Finder", turn it off before you
    uninstall, or run:
      #{appdir}/rFinder.app/Contents/MacOS/rFinder --restore-finder
  EOS
end
