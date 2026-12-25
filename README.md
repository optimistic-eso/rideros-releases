# RiderOS

> [!NOTE]
> Native Swift apps for macOS, iOS and iPadOS are in development.

The sport bike ownership suite for macOS. Plan mods, track maintenance, log costs and keep your specs straight across 42 sport bikes. It works fully offline, and everything stays on your Mac.

## Install

**Easiest:** paste this into Terminal.

```bash
curl -fsSL https://raw.githubusercontent.com/optimistic-eso/rideros-releases/main/install.sh | bash
```

It downloads the latest release, puts RiderOS in Applications, and opens it.

**Or download the DMG** from [Releases](https://github.com/optimistic-eso/rideros-releases/releases/latest) and drag RiderOS into Applications.

RiderOS is a free project without a paid Apple developer account, so macOS will block the first launch of a downloaded DMG. If macOS says the app **"is damaged and can't be opened"**, it isn't damaged. Run this once:

```bash
xattr -dr com.apple.quarantine /Applications/RiderOS.app
```

After that, RiderOS updates itself from inside the app (RiderOS ▸ Check for Updates…).

## Requirements

- macOS on Apple Silicon (M1 or newer)

## Feedback

Found a bug or want a bike added? [Open an issue](https://github.com/optimistic-eso/rideros-releases/issues/new).
