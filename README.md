# ks-arm/homebrew-tap

Homebrew tap for [KS Cache Cleaner](https://github.com/ks-arm/ks-cache-cleaner), a macOS menu bar app that shows each app's cache size and clears it.

## Install

```sh
brew install --cask ks-arm/tap/ks-cache-cleaner
```

Update with `brew upgrade --cask ks-cache-cleaner`. Remove with `brew uninstall --cask ks-cache-cleaner`
(add `--zap` to also delete the app's settings and history).

## First launch

The app is not notarized by Apple, so macOS blocks the first launch. Either:

- open the app, then go to **System Settings > Privacy & Security** and click **Open Anyway**, or
- remove the download flag from this app only:
  `xattr -dr com.apple.quarantine "/Applications/KS Cache Cleaner.app"`

You may need to do this again after an upgrade. Do not turn off Gatekeeper for the whole Mac.

## License

MIT
