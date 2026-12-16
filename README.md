# lottshin/homebrew-tap

Personal Homebrew Tap for macOS apps (`Casks/`) and CLI tools (`Formula/`) by [@lottshin](https://github.com/lottshin).

## Quick Start

```bash
brew tap lottshin/tap
```

## Available Casks

| Cask | Description | Install |
|------|-------------|---------|
| `profile-isolator` | Isolated config & credential profiles for Codex CLI, Claude Code, Gemini CLI, OpenCode, and Qwen Code | `brew install --cask lottshin/tap/profile-isolator` |

### Upgrade / Uninstall

```bash
brew upgrade --cask profile-isolator
brew uninstall --cask profile-isolator
```

## Note on macOS Gatekeeper & Quarantine

Open-source apps in this tap that are not yet Apple-notarized pin every download to its exact upstream `SHA-256` checksum and clear `com.apple.quarantine` via Homebrew's `postflight_steps` after verification so the app launches cleanly without macOS showing a false "app is damaged" alert.

If you prefer Gatekeeper to remain in charge, download the `.dmg` directly from each project's GitHub Releases page instead.
