# Tiger KlipperScreen Tag

[English](README.md) · [Français](README.fr.md) · **Deutsch** · [Español](README.es.md) · [Italiano](README.it.md)

Ein Add-on und ein Theme für **KlipperScreen**, die TigerTag-Spulen anzeigen:

- **die Spule in der oberen Leiste**, in ihren Farben gezeichnet, mit ihrem Farbnamen
  (statt der von Spoolman);
- **ein Pop-up beim Scannen**: Wenn ein TigerSpool eine Spule zuweist (oder du sie in
  Tiger Studio bearbeitest), erscheint 6 Sekunden lang in der Mitte des Bildschirms ein
  TigerTag-Fenster mit Spule, Material, Marke und Temperaturen. Es weckt den Bildschirm
  und schließt sich bei Berührung;
- **das Theme Tiger KlipperScreen Tag**: Orange, Schwarz und Weiß, das Logo als
  Hintergrund, und beim Start ein drehender oranger Ring, dann die Animation Tiger
  KlipperScreen Tag, passend für jede Bildschirmgröße;
- **die Spoolman-Menüs ausgeblendet**.

Keine Datei von KlipperScreen wird verändert: Seine Updates behalten alles bei.

## Screenshots

**Startanimation**

<img src="docs/splash.gif" alt="Startanimation" width="720">

**Startbildschirm: die Spule in der oberen Leiste**

<img src="docs/home.png" alt="Startbildschirm: die Spule in der oberen Leiste" width="720">

**Pop-up beim Scannen einer Spule**

<img src="docs/popup.png" alt="Pop-up beim Scannen einer Spule" width="720">

## Installation

Auf dem Gerät, auf dem KlipperScreen läuft (der Drucker oder ein separater Bildschirm wie
ein Raspberry Pi), per SSH:

```bash
curl -fsSL https://raw.githubusercontent.com/stellio-app/tiger-klipperscreen-tag/main/install.sh | bash
```

Es fragt einmal nach deinem Passwort (um KlipperScreen neu zu starten).

Der Reihe nach:

1. legt es das Add-on in `~/KlipperScreen/addons/tigertag.py` ab;
2. baut es das Theme in `~/KlipperScreen/styles/tigertag` (z-bolt-Symbole, Farben,
   Hintergrund, Logo, Animation);
3. schaltet es die Add-ons ein und wählt das Theme in jeder gefundenen
   `KlipperScreen.conf` (`~/KlipperScreen.conf`, `~/printer_data/config`,
   `~/.config/KlipperScreen`), mit einer Kopie `.before-tigertag` von jeder;
4. startet es KlipperScreen neu.

Läuft KlipperScreen auf dem Drucker selbst, installiert es die Installationszeile von
[tigertag-klipper](https://github.com/stellio-app/tigertag-klipper) bereits mit.

## Was der Drucker braucht

Die Spule kommt aus dem Makro `TIGERTAG_SPOOL` des Druckers. Installiere es mit
[tigertag-klipper](https://github.com/stellio-app/tigertag-klipper) auf jedem Drucker, den
der Bildschirm anzeigt. Ohne Makro funktioniert das Theme, aber die obere Leiste und das
Pop-up bleiben wie vorher.

Mit mehreren Druckern auf einem Bildschirm folgen die obere Leiste und das Pop-up dem
angezeigten Drucker.

## Aktualisieren

Führe dieselbe Zeile erneut aus.

## Deinstallieren

Wähle in den Einstellungen von KlipperScreen ein anderes Theme, dann:

```bash
rm -f ~/KlipperScreen/addons/tigertag.py
rm -rf ~/KlipperScreen/styles/tigertag
sudo systemctl restart KlipperScreen
```

## Ohne GitHub

Kopiere dieses Repository auf das Gerät (zum Beispiel
`scp -r tiger-klipperscreen-tag pi@192.168.1.105:~/`), dann:

```bash
bash ~/tiger-klipperscreen-tag/install.sh
```

## Voraussetzungen

KlipperScreen 0.4.8 oder neuer (Unterstützung für Add-ons).

## Dateien

| Datei | Zweck |
|---|---|
| `install.sh` | Installation in einer Zeile |
| `klipperscreen-tigertag.py` | Das Add-on: obere Leiste, Pop-up beim Scannen, Animation, Spoolman-Menüs ausgeblendet |
| `kstheme-style.css`, `kstheme-style.conf` | Farben des Themes |
| `kstheme-background.jpg` | Hintergrund |
| `kstheme-logo.png` | Logo des Startbildschirms |
| `kstheme-splash.gif` | Startanimation |

## Fehlerbehebung

| Was du siehst | Was tun |
|---|---|
| `No KlipperScreen in …` | Führe die Zeile mit dem Benutzer aus, unter dem KlipperScreen läuft |
| `too old for add-ons` | Aktualisiere KlipperScreen (0.4.8 oder neuer), dann die Zeile erneut ausführen |
| Theme ohne Animation oder Hintergrund | Führe die Zeile erneut aus: Sie stellt jede `KlipperScreen.conf` ein |
| Keine Spule in der oberen Leiste | Installiere tigertag-klipper auf dem Drucker, dann `FIRMWARE_RESTART` |

## Lizenz

AGPL-3.0, wie KlipperScreen: siehe [LICENSE](LICENSE) und [NOTICE.md](NOTICE.md).

„TigerTag" und der Tigerkopf gehören dem TigerTag Project; sie werden hier nur verwendet,
um es zu benennen.
