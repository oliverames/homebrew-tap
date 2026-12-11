# Oliver Ames' Homebrew tap

Homebrew casks for Oliver Ames' own apps.

## Ping Warden

[Ping Warden](https://pingwarden.app) is a menu bar app for macOS that measures Wi-Fi latency and pauses AWDL to reduce lag spikes in cloud gaming.

```sh
brew install --cask oliverames/tap/ping-warden
```

Ping Warden updates itself through Sparkle, so you don't need `brew upgrade` to stay current. The cask's `livecheck` follows the same update feed, and the cask is bumped to each new release. After each GitHub release, run `scripts/check-cask-version.sh` to verify the cask matches it.

To remove it:

```sh
brew uninstall --cask oliverames/tap/ping-warden
# also delete preferences and caches
brew uninstall --zap --cask oliverames/tap/ping-warden
```

Learn more at [pingwarden.app](https://pingwarden.app).
