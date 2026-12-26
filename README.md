<h1 align="center">Homebrew tap</h1>

<p align="center">
  <strong>Install my Mac apps with Homebrew</strong>
</p>

<p align="center">
  <a href="https://github.com/oliverames/homebrew-tap/actions/workflows/casks.yml">
    <img src="https://img.shields.io/github/actions/workflow/status/oliverames/homebrew-tap/casks.yml?style=flat-square&color=f5a542&label=casks" alt="Casks workflow">
  </a>
  <a href="https://www.buymeacoffee.com/oliverames">
    <img src="https://img.shields.io/badge/Buy_Me_a_Coffee-support-f5a542?style=flat-square&logo=buy-me-a-coffee&logoColor=white" alt="Buy Me a Coffee">
  </a>
</p>

---

This is my Homebrew tap, the place Homebrew looks to install my own apps. It has casks for Ping Warden and iMCP+.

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

---

<p align="center">
  <a href="https://www.buymeacoffee.com/oliverames">
    <img src="https://img.shields.io/badge/Buy_Me_a_Coffee-support-f5a542?style=for-the-badge&logo=buy-me-a-coffee&logoColor=white" alt="Buy Me a Coffee">
  </a>
</p>

<p align="center">
  <sub>
    Built by <a href="https://ames.consulting">Oliver Ames</a> in Vermont
    &bull; <a href="https://github.com/oliverames">GitHub</a>
    &bull; <a href="https://linkedin.com/in/oliverames">LinkedIn</a>
    &bull; <a href="https://bsky.app/profile/oliverames.bsky.social">Bluesky</a>
  </sub>
</p>
