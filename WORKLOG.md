# Worklog

## 2026-11-30 - Limit the tap to Ping Warden

**What changed**: Removed every third-party cask and the `frames-cli` formula (commits `8dbbb03` and `bf88c15`), including a short-lived `claude@latest` cask and the `remctl-macstories` wrapper. Bumped Ping Warden from 4.4.2 to 4.4.3 with `scripts/bump_homebrew_tap.sh` from the Ping Warden repository (`d16d474`).

**Decisions made**: The tap holds only Oliver's own apps. A proposed automatic updater for third-party casks was dropped before it was committed.

**Verification**: After the bump, `brew style` and `brew audit` passed for `ping-warden`, and `brew livecheck` reported 4.4.3 as current.

**Left off at**: Nothing open in this repository. Follow-ups: [oliverames/Scripts#13](https://github.com/oliverames/Scripts/issues/13) (restore snapshot still lists removed items) and [oliverames/personal-plugins#36](https://github.com/oliverames/personal-plugins/issues/36) (release runbook omits the cask bump).

---
