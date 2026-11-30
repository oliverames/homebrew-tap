# Oliver Ames' Homebrew tap

Homebrew casks by Oliver Ames.

## Ping Warden

[Ping Warden](https://pingwarden.app) is a menu bar app for macOS that measures Wi-Fi latency and pauses AWDL to reduce lag spikes in cloud gaming.

```sh
brew install --cask oliverames/tap/ping-warden
```

Ping Warden updates itself through Sparkle, so you don't need `brew upgrade` to stay current. The cask's `livecheck` follows the same update feed, and the cask is bumped to each new release.

To remove it:

```sh
brew uninstall --cask oliverames/tap/ping-warden
# also delete preferences and caches
brew uninstall --zap --cask oliverames/tap/ping-warden
```

Learn more at [pingwarden.app](https://pingwarden.app).

## Third-party apps

Casks for apps made by other developers that Homebrew's main cask repository doesn't carry. They point at each developer's own download and follow its Sparkle update feed.

| Cask | App |
|---|---|
| `element-photo` | [Element](https://elementphoto.app), photo library and RAW editor |
| `jetty-pro` | [Jetty Pro](https://hypercritical.co/jetty-pro/), floating Dock-like palettes |
| `kier` | [Kier](https://getkier.com), tracks promises found in your chats |
| `local-code` | [Local Code](https://getlocalcode.app), private AI agent for Apple Silicon |
| `mapc` | [MaPC](https://mapc.games), Windows PC games on Apple Silicon Macs |
| `supercharge` | [Supercharge](https://sindresorhus.com/supercharge), opt-in macOS fixes |
| `tinystart` | [TinyStart](https://tinystart.app), tiny launcher and emoji picker |

```sh
brew install --cask oliverames/tap/supercharge
```

## Claude (Latest channel)

Homebrew's `claude` cask follows the Stable release channel of the Claude desktop app. `claude@latest` follows Anthropic's Latest channel instead, which publishes new builds more often.

```sh
brew uninstall --cask claude
brew install --cask oliverames/tap/claude@latest
```

Uninstalling quits Claude and removes the app, but keeps your settings. The two casks can't be installed together. Claude updates itself, so also set **Release channel** to **Latest** in the app's settings; the cask sets only the version installed by Homebrew.

## frames-cli

[frames-cli](https://github.com/viticci/frames-cli) by Federico Viticci frames screenshots and screen recordings with official Apple device bezels. This formula installs the tagged release with Python and Pillow.

```sh
brew install oliverames/tap/frames-cli
```

## RemCTL

[RemCTL](https://github.com/viticci/remctl) by MacStories is an Apple Reminders command-line tool and MCP server. This cask wraps RemCTL's own installer: it downloads the matching signed release, checks it against a pinned checksum, and runs the installer, which asks for your administrator password.

```sh
brew install --cask oliverames/tap/remctl-macstories
```

The cask is named `remctl-macstories` because Homebrew's `remctl` formula is an unrelated remote-execution tool. Uninstalling the cask does not remove RemCTL; use `uninstall.sh --keep-config` from the matching source release for that.

