# Tiger KlipperScreen Tag

[English](README.md) · **Français** · [Deutsch](README.de.md) · [Español](README.es.md) · [Italiano](README.it.md)

Un add-on et un thème pour **KlipperScreen** qui affichent les bobines TigerTag :

- **la bobine dans la barre du haut**, dessinée dans ses couleurs, avec le nom de sa
  couleur (à la place de celle de Spoolman) ;
- **un popup au scan** : quand une TigerSpool attribue une bobine (ou quand tu la
  modifies dans Tiger Studio), une fenêtre TigerTag s'affiche 6 secondes au milieu de
  l'écran avec la bobine, la matière, la marque et les températures. Elle réveille
  l'écran et se ferme d'un toucher ;
- **le thème Tiger KlipperScreen Tag** : couleurs orange, noir et blanc, logo en fond,
  et au démarrage un rond orange qui tourne puis l'animation Tiger KlipperScreen Tag,
  adaptée à toute taille d'écran ;
- **les menus Spoolman cachés**.

Rien n'est modifié dans les fichiers de KlipperScreen : ses mises à jour gardent tout.

## Captures

**Animation au démarrage**

<img src="docs/splash.gif" alt="Animation au démarrage" width="720">

**Accueil : la bobine dans la barre du haut**

<img src="docs/home.png" alt="Accueil : la bobine dans la barre du haut" width="720">

**Popup au scan d'une bobine**

<img src="docs/popup.png" alt="Popup au scan d'une bobine" width="720">

## Installation

Sur la machine où tourne KlipperScreen (l'imprimante, ou un écran à part comme un
Raspberry Pi), en SSH :

```bash
curl -fsSL https://raw.githubusercontent.com/stellio-app/tiger-klipperscreen-tag/main/install.sh | bash
```

Il demande ton mot de passe une fois (pour redémarrer KlipperScreen).

Il fait, dans l'ordre :

1. il pose l'add-on dans `~/KlipperScreen/addons/tigertag.py` ;
2. il construit le thème dans `~/KlipperScreen/styles/tigertag` (icônes z-bolt, couleurs,
   fond, logo, animation) ;
3. il active les add-ons et choisit le thème dans chaque `KlipperScreen.conf` qu'il trouve
   (`~/KlipperScreen.conf`, `~/printer_data/config`, `~/.config/KlipperScreen`), en
   gardant une copie `.before-tigertag` de chacun ;
4. il redémarre KlipperScreen.

Si KlipperScreen tourne sur l'imprimante elle-même, la ligne d'installation de
[tigertag-klipper](https://github.com/stellio-app/tigertag-klipper) l'installe déjà.

## Ce qu'il faut sur l'imprimante

La bobine vient de la macro `TIGERTAG_SPOOL` de l'imprimante. Installe-la avec
[tigertag-klipper](https://github.com/stellio-app/tigertag-klipper) sur chaque imprimante
que l'écran affiche. Sans elle, le thème marche, mais la barre du haut et le popup
restent comme avant.

Avec plusieurs imprimantes sur le même écran, la barre du haut et le popup suivent
l'imprimante affichée.

## Mettre à jour

Relance la même ligne.

## Désinstaller

Choisis un autre thème dans les réglages de KlipperScreen, puis :

```bash
rm -f ~/KlipperScreen/addons/tigertag.py
rm -rf ~/KlipperScreen/styles/tigertag
sudo systemctl restart KlipperScreen
```

## Sans GitHub

Copie ce dépôt sur la machine (par exemple
`scp -r tiger-klipperscreen-tag pi@192.168.1.105:~/`), puis :

```bash
bash ~/tiger-klipperscreen-tag/install.sh
```

## Prérequis

KlipperScreen 0.4.8 ou plus récent (gestion des add-ons).

## Fichiers

| Fichier | Rôle |
|---|---|
| `install.sh` | Installation en une ligne |
| `klipperscreen-tigertag.py` | L'add-on : barre du haut, popup au scan, animation, menus Spoolman cachés |
| `kstheme-style.css`, `kstheme-style.conf` | Couleurs du thème |
| `kstheme-background.jpg` | Fond |
| `kstheme-logo.png` | Logo de l'écran d'accueil |
| `kstheme-splash.gif` | Animation au démarrage |

## Dépannage

| Ce que tu vois | Que faire |
|---|---|
| `No KlipperScreen in …` | Lance la ligne avec l'utilisateur qui fait tourner KlipperScreen |
| `too old for add-ons` | Mets KlipperScreen à jour (0.4.8 ou plus), puis relance la ligne |
| Thème sans animation ni fond | Relance la ligne : elle règle tous les `KlipperScreen.conf` |
| Pas de bobine en haut | Installe tigertag-klipper sur l'imprimante, puis `FIRMWARE_RESTART` |

## Licence

AGPL-3.0, comme KlipperScreen : voir [LICENSE](LICENSE) et [NOTICE.md](NOTICE.md).

« TigerTag » et la tête de tigre appartiennent au TigerTag Project ; ils servent ici
seulement à le nommer.
