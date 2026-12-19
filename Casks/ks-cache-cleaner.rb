cask "ks-cache-cleaner" do
  version "1.5.1"
  sha256 "dd8ae0fda24c1f11209661ff1ba8a7a05bc2e57c2b314c6bce2290b2c18e8485"

  url "https://github.com/ks-arm/ks-cache-cleaner/releases/download/v#{version}/KS-Cache-Cleaner-#{version}.dmg"
  name "KS Cache Cleaner"
  desc "Menu bar app that shows each app's cache size and clears it"
  homepage "https://github.com/ks-arm/ks-cache-cleaner"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "KS Cache Cleaner.app"

  zap trash: [
    "~/Library/Application Support/KS Cache Cleaner",
    "~/Library/Preferences/local.cachecleaner.plist",
  ]

  caveats <<~EOS
    KS Cache Cleaner is not notarized by Apple, so macOS blocks the first launch.
    Open it once in one of these ways:
      * Try to open the app, then go to System Settings > Privacy & Security
        and click "Open Anyway" next to "KS Cache Cleaner".
      * Or remove the download flag from this app only:
          xattr -dr com.apple.quarantine "#{appdir}/KS Cache Cleaner.app"
    You may need to do this again after `brew upgrade`.
  EOS
end
