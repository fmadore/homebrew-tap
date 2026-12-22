# fmadore/tap

Homebrew casks for Frédérick Madore's apps.

| Cask | App | Systems |
| --- | --- | --- |
| `kalamu` | [Kalamu](https://github.com/fmadore/Kalamu): read scans, transcribe interviews and analyse texts with AI models or offline | macOS 14 or later, Apple Silicon |
| `live-translation` | [Live Translation & Subtitles](https://github.com/fmadore/Live-translation): offline speech subtitles and real-time translation overlay | macOS 15 or later, Apple Silicon |

## Install

```sh
brew install --cask fmadore/tap/kalamu
brew install --cask fmadore/tap/live-translation
```

Each cask installs the signed and notarised disk image from the app's GitHub releases page
into `/Applications`. `brew upgrade --cask <name>` follows new releases;
`brew uninstall --cask --zap <name>` removes the app and its data folder, logs and caches
(provider keys stay in the Keychain until you remove them in the app's Settings).

## Mac App Store

Live Translation & Subtitles is also
[free on the Mac App Store](https://apps.apple.com/us/app/live-translation-subtitles/id6831243754),
the easiest option for most people, with automatic updates. The cask is for those who prefer
Homebrew; it follows the GitHub releases, which can be ahead of the App Store version.
Install only one of the two: both use the bundle ID `io.github.fmadore.live-translation`.

To install the App Store version through `brew bundle`, add this to your Brewfile:

```ruby
mas "Live Translation & Subtitles", id: 6831243754
```

## Updates

Each app's release workflow sets its cask's `version` and `sha256` here once a release is
published, with a fine-grained token limited to this repository. The *Tests* workflow runs
`brew style`, `brew audit --cask --new` and an install on each change.
