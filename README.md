# delasource Homebrew tap

```sh
brew tap delasource/tap
brew trust delasource/tap        # newer Homebrew versions only load trusted third-party taps
brew install --cask coral-calendar
```

## Casks

| Cask | App |
|---|---|
| `coral-calendar` | **Coral Calendar** — native macOS calendar focused on the week view, with Google and Microsoft 365 accounts, todo lists with time boxing and an MCP server for AI assistants. macOS 15 or later. |

Coral Calendar updates itself (Coral Calendar › Check for Updates…, feed: [`appcast.xml`](appcast.xml)); with Homebrew
use `brew upgrade --cask --greedy coral-calendar`. Remove with `brew uninstall --cask coral-calendar`
(add `--zap` to also delete settings, caches and todo lists).

The app downloads are attached to this repository's
[releases](https://github.com/delasource/homebrew-tap/releases). They are signed with a
Developer ID and notarized by Apple.
