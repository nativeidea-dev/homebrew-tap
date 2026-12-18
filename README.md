# NativeIDEA Homebrew Tap

Official [Homebrew](https://brew.sh) Cask tap for [NativeIDEA](https://github.com/nativeidea-dev/nativeidea) on macOS (Apple Silicon `arm64` and Intel `x64`, macOS 13 Ventura or newer).

## Install

```sh
brew install --cask nativeidea-dev/tap/nativeidea
```

Or tap first and install:

```sh
brew tap nativeidea-dev/tap
brew install --cask nativeidea
```

## Upgrade

NativeIDEA includes built-in signed auto-updates (**NativeIDEA › Check for Updates…**). You can also upgrade via Homebrew:

```sh
brew upgrade --cask nativeidea
```

## Uninstall

```sh
brew uninstall --cask nativeidea
```

To also remove application support files, caches, logs, and preferences:

```sh
brew uninstall --cask --zap nativeidea
```

## macOS Gatekeeper Note

Current releases are ad-hoc signed rather than notarized with an Apple Developer ID certificate. If macOS Gatekeeper prevents launching `NativeIDEA.app` on first run, you can clear the quarantine attribute:

```sh
xattr -dr com.apple.quarantine /Applications/NativeIDEA.app
```

Alternatively, install with `--no-quarantine`:

```sh
brew install --cask --no-quarantine nativeidea-dev/tap/nativeidea
```

## License

Apache License 2.0 — see [LICENSE](LICENSE).
