# Tiger KlipperScreen Tag

[English](README.md) · [Français](README.fr.md) · [Deutsch](README.de.md) · [Español](README.es.md) · **Italiano**

Un add-on e un tema per **KlipperScreen** che mostrano le bobine TigerTag:

- **la bobina nella barra in alto**, disegnata nei suoi colori, con il nome del suo
  colore (al posto di quella di Spoolman);
- **un pop-up alla scansione**: quando una TigerSpool assegna una bobina (o quando la
  modifichi in Tiger Studio), compare per 6 secondi al centro dello schermo una finestra
  TigerTag con la bobina, il materiale, la marca e le temperature. Risveglia lo schermo e
  si chiude con un tocco;
- **il tema Tiger KlipperScreen Tag**: arancione, nero e bianco, il logo come sfondo e,
  all'avvio, un anello arancione che gira e poi l'animazione Tiger KlipperScreen Tag,
  adattata a ogni dimensione di schermo;
- **i menu di Spoolman nascosti**.

Nessun file di KlipperScreen viene modificato: i suoi aggiornamenti conservano tutto.

## Screenshot

**Animazione all'avvio**

<img src="docs/splash.gif" alt="Animazione all'avvio" width="720">

**Schermata iniziale: la bobina nella barra in alto**

<img src="docs/home.png" alt="Schermata iniziale: la bobina nella barra in alto" width="720">

**Pop-up alla scansione di una bobina**

<img src="docs/popup.png" alt="Pop-up alla scansione di una bobina" width="720">

## Installazione

Sulla macchina dove gira KlipperScreen (la stampante, o uno schermo separato come un
Raspberry Pi), via SSH:

```bash
curl -fsSL https://raw.githubusercontent.com/stellio-app/tiger-klipperscreen-tag/main/install.sh | bash
```

Chiede la password una volta (per riavviare KlipperScreen).

Nell'ordine:

1. mette l'add-on in `~/KlipperScreen/addons/tigertag.py`;
2. costruisce il tema in `~/KlipperScreen/styles/tigertag` (icone z-bolt, colori, sfondo,
   logo, animazione);
3. attiva gli add-on e sceglie il tema in ogni `KlipperScreen.conf` che trova
   (`~/KlipperScreen.conf`, `~/printer_data/config`, `~/.config/KlipperScreen`), con una
   copia `.before-tigertag` di ciascuno;
4. riavvia KlipperScreen.

Se KlipperScreen gira sulla stampante stessa, la riga di installazione di
[tigertag-klipper](https://github.com/stellio-app/tigertag-klipper) lo installa già.

## Cosa serve sulla stampante

La bobina viene dalla macro `TIGERTAG_SPOOL` della stampante. Installala con
[tigertag-klipper](https://github.com/stellio-app/tigertag-klipper) su ogni stampante
mostrata dallo schermo. Senza, il tema funziona, ma la barra in alto e il pop-up restano
come prima.

Con più stampanti sullo stesso schermo, la barra in alto e il pop-up seguono la stampante
mostrata.

## Aggiornare

Esegui di nuovo la stessa riga.

## Disinstallare

Scegli un altro tema nelle impostazioni di KlipperScreen, poi:

```bash
rm -f ~/KlipperScreen/addons/tigertag.py
rm -rf ~/KlipperScreen/styles/tigertag
sudo systemctl restart KlipperScreen
```

## Senza GitHub

Copia questo repository sulla macchina (per esempio
`scp -r tiger-klipperscreen-tag pi@192.168.1.105:~/`), poi:

```bash
bash ~/tiger-klipperscreen-tag/install.sh
```

## Requisiti

KlipperScreen 0.4.8 o successivo (supporto per gli add-on).

## File

| File | Ruolo |
|---|---|
| `install.sh` | Installazione in una riga |
| `klipperscreen-tigertag.py` | L'add-on: barra in alto, pop-up alla scansione, animazione, menu di Spoolman nascosti |
| `kstheme-style.css`, `kstheme-style.conf` | Colori del tema |
| `kstheme-background.jpg` | Sfondo |
| `kstheme-logo.png` | Logo della schermata iniziale |
| `kstheme-splash.gif` | Animazione all'avvio |

## Risoluzione dei problemi

| Cosa vedi | Cosa fare |
|---|---|
| `No KlipperScreen in …` | Esegui la riga con l'utente che fa girare KlipperScreen |
| `too old for add-ons` | Aggiorna KlipperScreen (0.4.8 o successivo), poi esegui di nuovo la riga |
| Tema senza animazione né sfondo | Esegui di nuovo la riga: imposta ogni `KlipperScreen.conf` |
| Nessuna bobina nella barra in alto | Installa tigertag-klipper sulla stampante, poi `FIRMWARE_RESTART` |

## Licenza

AGPL-3.0, come KlipperScreen: vedi [LICENSE](LICENSE) e [NOTICE.md](NOTICE.md).

«TigerTag» e la testa di tigre appartengono al TigerTag Project; qui sono usati solo per
nominarlo.
