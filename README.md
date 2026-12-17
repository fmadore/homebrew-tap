# fmadore/tap

Homebrew casks for Frédérick Madore's apps.

| Cask | App | Systems |
| --- | --- | --- |
| `kalamu` | [Kalamu](https://github.com/fmadore/Kalamu): read scans, transcribe interviews and analyse texts with AI models or offline | macOS 14 or later, Apple Silicon |

## Install

```sh
brew install --cask fmadore/tap/kalamu
```

The cask installs the signed and notarised disk image from Kalamu's
[releases page](https://github.com/fmadore/Kalamu/releases) into `/Applications`, and puts
`kalamu-cli` on your `PATH`. `brew upgrade --cask kalamu` follows new releases;
`brew uninstall --cask --zap kalamu` removes the app and its data folder, logs and caches
(provider keys stay in the Keychain until you remove them in Kalamu's Settings).

## Updates

Kalamu's release workflow sets the cask's `version` and `sha256` here once a release is
published, with a fine-grained token limited to this repository. The *Tests* workflow runs
`brew style`, `brew audit --cask --new` and an install on each change.
