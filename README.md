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

## Updates (maintainers)

`.github/workflows/bump.yml` checks the latest
[ks-cache-cleaner release](https://github.com/ks-arm/ks-cache-cleaner/releases) every 6 hours.
When there is a newer `vX.Y` it downloads `KS-Cache-Cleaner-X.Y.dmg`, checks it against the
published `.sha256`, updates `version` and `sha256`, runs `brew style` and
`brew audit --cask --strict --online`, and pushes to `main`. It uses only the workflow's own
`GITHUB_TOKEN`; no personal token is stored.

- Faster than 6 hours: Actions > **Bump cask** > **Run workflow**.
- GitHub pauses scheduled workflows after 60 days without repo activity. If a release is not
  picked up, enable the workflow again in the Actions tab or run it by hand.
- Manual fallback: `.github/bump.sh` from the tap root (needs `gh` signed in), then commit and push.

## License

MIT
