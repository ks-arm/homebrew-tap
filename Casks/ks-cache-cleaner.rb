cask "ks-cache-cleaner" do
  version "1.6"
  sha256 "be0c471f3c68fe1de74d439c336c6619b46770aff5e3730522223f772d9335e9"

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
