# Analog

An analog clock on the Lock Screen, for iOS 15 and later.

<p>
  <img src="Screenshots/minimal.png" width="240" alt="The Minimal clock face on the Lock Screen">
  <img src="Screenshots/cool.png" width="240" alt="The Cool clock face with a blurred background">
  <img src="Screenshots/roman.png" width="240" alt="The Roman clock face with a white border and a blurred background">
</p>

## Features

- **Replaces the digital clock.** The date stays above it, and widgets and notifications move down to make room.
- **Always-On display.** The clock keeps time there too, without its second hand.
- **Themes.** Choose from the Cool, Minimal and Roman faces, or add your own.
- **Appearance.** Tint the face, add a border or blur the wallpaper behind it.
- **Depth effect.** Works as usual, or you can keep the clock in front of the wallpaper (iOS 16 and later).

## Themes

Themes are folders of images in `/Library/Application Support/Analog`, or `/var/jb/Library/Application Support/Analog` on a rootless jailbreak:

- `Faces/<name>` has `Face.png`.
- `Hands/<name>` has `Hour.png`, `Minute.png`, `Seconds.png` and `Center.png`.

## Dependencies

- [Comet](https://github.com/ginsudev/Comet) 2.0.1 or later
- GSCore 2.0.4 or later
- PreferenceLoader

## Building

You'll need [Theos](https://theos.dev), a recent Xcode, the iOS 26.5 SDK in `$THEOS/sdks`, `ldid` and [Shook](https://github.com/ginsudev/Shook), with Comet and GSCore in `$THEOS/lib`.

```bash
make package              # Rootful
make package ROOTLESS=1   # Rootless
```

`./release.sh` builds both for release.
