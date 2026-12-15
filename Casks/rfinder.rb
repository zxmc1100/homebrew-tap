cask "rfinder" do
  version "0.1.0"
  sha256 "afb6b420fef563a602d519b28814d19a7b5f01b5f8227f7d205c97ea2183421c"

  url "https://github.com/zxmc1100/rFinder/releases/download/v#{version}/rFinder-#{version}.zip"
  name "rFinder"
  desc "File manager that looks like Finder, with a Rust engine"
  homepage "https://github.com/zxmc1100/rFinder"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "rFinder.app"

  zap trash: [
    "~/Library/Application Support/rFinder",
    "~/Library/Caches/app.rfinder.rFinder",
    "~/Library/Preferences/app.rfinder.rFinder.plist",
  ]

  caveats <<~EOS
    rFinder is not notarized by Apple, so macOS blocks it the first time.
    Allow it in System Settings > Privacy & Security > Open Anyway.

    If you turned on "Use rFinder instead of Finder", turn it off before you
    uninstall, or run:
      #{appdir}/rFinder.app/Contents/MacOS/rFinder --restore-finder
  EOS
end
