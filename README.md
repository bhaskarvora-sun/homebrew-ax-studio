# Homebrew Tap for AX Studio

Official Homebrew tap for [AX Studio](https://github.com/defai-digital/ax-studio) — AI workspace for macOS (Apple Silicon).

## Installation

The tap is available, but the cask is disabled until the signed macOS Apple
Silicon `.dmg` is published on GitHub Releases.

After the release asset is published:

```bash
brew tap defai-digital/ax-studio
brew install --cask ax-studio
```

## Update

```bash
brew upgrade --cask ax-studio
```

## Uninstall

```bash
brew uninstall --cask ax-studio
brew untap defai-digital/ax-studio
```

## Requirements

- macOS Ventura (13.0) or later
- Apple Silicon (M1/M2/M3/M4)
