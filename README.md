# Tiger KlipperScreen Tag

**English** · [Français](README.fr.md) · [Deutsch](README.de.md) · [Español](README.es.md) · [Italiano](README.it.md)

An add-on and a theme for **KlipperScreen** that show TigerTag spools:

- **the spool in the top bar**, drawn in its colours, with its colour name (instead of
  Spoolman's);
- **a pop-up on scan**: when a TigerSpool assigns a spool (or when you edit it in Tiger
  Studio), a TigerTag window shows for 6 seconds in the middle of the screen with the
  spool, material, brand and temperatures. It wakes the screen and closes with a touch;
- **the Tiger KlipperScreen Tag theme**: orange, black and white, the logo as background,
  and at start-up a turning orange ring, then the Tiger KlipperScreen Tag animation,
  fitted to any screen size;
- **the Spoolman menus hidden**.

No KlipperScreen file is changed: its updates keep everything.

## Screenshots

**Start-up animation**

<img src="docs/splash.gif" alt="Start-up animation" width="720">

**Home screen: the spool in the top bar**

<img src="docs/home.png" alt="Home screen: the spool in the top bar" width="720">

**Pop-up when a spool is scanned**

<img src="docs/popup.png" alt="Pop-up when a spool is scanned" width="720">

## Install

On the machine that runs KlipperScreen (the printer, or a separate screen such as a
Raspberry Pi), over SSH:

```bash
curl -fsSL https://raw.githubusercontent.com/stellio-app/tiger-klipperscreen-tag/main/install.sh | bash
```

It asks for your password once (to restart KlipperScreen).

In order, it:

1. puts the add-on in `~/KlipperScreen/addons/tigertag.py`;
2. builds the theme in `~/KlipperScreen/styles/tigertag` (z-bolt icons, colours,
   background, logo, animation);
3. turns add-ons on and picks the theme in every `KlipperScreen.conf` it finds
   (`~/KlipperScreen.conf`, `~/printer_data/config`, `~/.config/KlipperScreen`), keeping a
   `.before-tigertag` copy of each;
4. restarts KlipperScreen.

If KlipperScreen runs on the printer itself, the install line of
[tigertag-klipper](https://github.com/stellio-app/tigertag-klipper) already installs it.

## What the printer needs

The spool comes from the printer's `TIGERTAG_SPOOL` macro. Install it with
[tigertag-klipper](https://github.com/stellio-app/tigertag-klipper) on every printer the
screen shows. Without it, the theme works, but the top bar and the pop-up stay as before.

With several printers on one screen, the top bar and the pop-up follow the printer shown.

## Update

Run the same line again.

## Uninstall

Pick another theme in KlipperScreen's settings, then:

```bash
rm -f ~/KlipperScreen/addons/tigertag.py
rm -rf ~/KlipperScreen/styles/tigertag
sudo systemctl restart KlipperScreen
```

## Without GitHub

Copy this repository to the machine (for example
`scp -r tiger-klipperscreen-tag pi@192.168.1.105:~/`), then:

```bash
bash ~/tiger-klipperscreen-tag/install.sh
```

## Requirements

KlipperScreen 0.4.8 or later (add-on support).

## Files

| File | Purpose |
|---|---|
| `install.sh` | One-line install |
| `klipperscreen-tigertag.py` | The add-on: top bar, pop-up on scan, animation, Spoolman menus hidden |
| `kstheme-style.css`, `kstheme-style.conf` | Theme colours |
| `kstheme-background.jpg` | Background |
| `kstheme-logo.png` | Home screen logo |
| `kstheme-splash.gif` | Start-up animation |

## Troubleshooting

| What you see | What to do |
|---|---|
| `No KlipperScreen in …` | Run the line as the user that runs KlipperScreen |
| `too old for add-ons` | Update KlipperScreen (0.4.8 or later), then run the line again |
| Theme without animation or background | Run the line again: it sets every `KlipperScreen.conf` |
| No spool in the top bar | Install tigertag-klipper on the printer, then `FIRMWARE_RESTART` |

## License

AGPL-3.0, like KlipperScreen: see [LICENSE](LICENSE) and [NOTICE.md](NOTICE.md).

"TigerTag" and the tiger head belong to the TigerTag Project; they are used here only
to name it.
