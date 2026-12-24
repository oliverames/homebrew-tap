# Oliver Ames' Homebrew tap

Homebrew casks for Oliver Ames' own apps.

## Ping Warden

[Ping Warden](https://pingwarden.app) is a menu bar app for macOS that measures Wi-Fi latency and pauses AWDL to reduce lag spikes in cloud gaming.

```sh
brew install --cask oliverames/tap/ping-warden
```

Ping Warden updates itself through Sparkle, so you don't need `brew upgrade` to stay current. The cask's `livecheck` follows the same update feed, and the cask is bumped to each new release. After each GitHub release, run `scripts/check-cask-version.sh` to verify that every cask matches its app's latest release.

To remove it:

```sh
brew uninstall --cask oliverames/tap/ping-warden
# also delete preferences and caches
brew uninstall --zap --cask oliverames/tap/ping-warden
```

Learn more at [pingwarden.app](https://pingwarden.app).

## iMCP+

[iMCP+](https://github.com/oliverames/iMCP-plus) connects AI apps to your Mac's Notes, Reminders, Mail, Messages, Safari and more. It's built on [iMCP](https://github.com/mattt/iMCP) by Mattt, and both apps are named `iMCP.app`, so only one can be installed at a time.

```sh
brew install --cask oliverames/tap/imcp-plus
```

iMCP+ is in beta and requires macOS 15.1 or later. It updates itself through Sparkle, and its release script updates the cask.

To remove it:

```sh
brew uninstall --cask oliverames/tap/imcp-plus
# also delete settings, saved access and caches
brew uninstall --zap --cask oliverames/tap/imcp-plus
```
