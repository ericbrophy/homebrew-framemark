# homebrew-framemark

Homebrew tap for Framemark, a screenshot and annotation app for macOS 14 or later.

The app itself has no network access. Once a day, a separate small program inside it asks GitHub for the newest version
number, and sends nothing else. You can turn that off in the settings.

This repository holds only the finished app. The source code is private.

## Install

```bash
brew install --cask ericbrophy/framemark/framemark
```

On first launch, allow Screen Recording and choose where to save screenshots.

Without Homebrew: download the zip from [Releases](https://github.com/ericbrophy/homebrew-framemark/releases/latest),
open it, and drag Framemark to Applications.

## Take a screenshot

| Keys | Captures |
|---|---|
| Control+Option+4 | An area |
| Control+Option+3 | The full screen |
| Control+Option+5 | A window |
| Control+Option+6 | A scrolling area: select it, scroll down by hand, then click Done |

You can change these in Framemark's settings.

## Update

```bash
brew update && brew upgrade --cask framemark
```

Save your open screenshots first: Homebrew closes Framemark to update it.

If you installed it by hand, switch to Homebrew once with
`brew install --cask --force ericbrophy/framemark/framemark`.

## Uninstall

```bash
brew uninstall --cask framemark          # the app only
brew uninstall --zap --cask framemark    # its settings too
```

Your screenshots are never removed.
