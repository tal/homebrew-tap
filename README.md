# tal/tap

A Homebrew tap for my Mac apps.

| Cask | App | Install |
|---|---|---|
| `cue-tip` | [cue-tip](https://cuetip.dev), a menu bar app that reads coding agent replies, selections and clipboard text aloud. macOS 14 or later. | `brew install --cask tal/tap/cue-tip` |

- cue-tip updates itself, so `brew upgrade` normally leaves it alone.
- `brew uninstall --zap cue-tip` also removes its settings, history and downloaded voices.
- The `version` and `sha256` lines in `Casks/cue-tip.rb` are written by cue-tip's [release workflow](https://github.com/tal/cue-tip/blob/main/.github/workflows/release.yml). Keep each on its own line.
