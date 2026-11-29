# Tiger KlipperScreen Tag

[English](README.md) · [Français](README.fr.md) · [Deutsch](README.de.md) · **Español** · [Italiano](README.it.md)

Un complemento y un tema para **KlipperScreen** que muestran las bobinas TigerTag:

- **la bobina en la barra superior**, dibujada en sus colores, con el nombre de su color
  (en lugar de la de Spoolman);
- **una ventana emergente al escanear**: cuando una TigerSpool asigna una bobina (o cuando
  la editas en Tiger Studio), aparece durante 6 segundos en el centro de la pantalla una
  ventana TigerTag con la bobina, el material, la marca y las temperaturas. Despierta la
  pantalla y se cierra con un toque;
- **el tema Tiger KlipperScreen Tag**: naranja, negro y blanco, el logo de fondo y, al
  arrancar, un anillo naranja que gira y después la animación Tiger KlipperScreen Tag,
  adaptada a cualquier tamaño de pantalla;
- **los menús de Spoolman ocultos**.

No se modifica ningún archivo de KlipperScreen: sus actualizaciones lo conservan todo.

## Capturas

**Animación de arranque**

<img src="docs/splash.gif" alt="Animación de arranque" width="720">

**Pantalla de inicio: la bobina en la barra superior**

<img src="docs/home.png" alt="Pantalla de inicio: la bobina en la barra superior" width="720">

**Ventana emergente al escanear una bobina**

<img src="docs/popup.png" alt="Ventana emergente al escanear una bobina" width="720">

## Instalación

En la máquina donde funciona KlipperScreen (la impresora o una pantalla aparte, como una
Raspberry Pi), por SSH:

```bash
curl -fsSL https://raw.githubusercontent.com/stellio-app/tiger-klipperscreen-tag/main/install.sh | bash
```

Pide tu contraseña una vez (para reiniciar KlipperScreen).

En orden:

1. coloca el complemento en `~/KlipperScreen/addons/tigertag.py`;
2. construye el tema en `~/KlipperScreen/styles/tigertag` (iconos de z-bolt, colores,
   fondo, logo, animación);
3. activa los complementos y elige el tema en cada `KlipperScreen.conf` que encuentra
   (`~/KlipperScreen.conf`, `~/printer_data/config`, `~/.config/KlipperScreen`), con una
   copia `.before-tigertag` de cada uno;
4. reinicia KlipperScreen.

Si KlipperScreen funciona en la propia impresora, la línea de instalación de
[tigertag-klipper](https://github.com/stellio-app/tigertag-klipper) ya lo instala.

## Lo que necesita la impresora

La bobina viene de la macro `TIGERTAG_SPOOL` de la impresora. Instálala con
[tigertag-klipper](https://github.com/stellio-app/tigertag-klipper) en cada impresora que
muestre la pantalla. Sin ella, el tema funciona, pero la barra superior y la ventana
emergente quedan como antes.

Con varias impresoras en una pantalla, la barra superior y la ventana emergente siguen a
la impresora mostrada.

## Actualizar

Vuelve a ejecutar la misma línea.

## Desinstalar

Elige otro tema en los ajustes de KlipperScreen y luego:

```bash
rm -f ~/KlipperScreen/addons/tigertag.py
rm -rf ~/KlipperScreen/styles/tigertag
sudo systemctl restart KlipperScreen
```

## Sin GitHub

Copia este repositorio a la máquina (por ejemplo
`scp -r tiger-klipperscreen-tag pi@192.168.1.105:~/`), y luego:

```bash
bash ~/tiger-klipperscreen-tag/install.sh
```

## Requisitos

KlipperScreen 0.4.8 o posterior (compatibilidad con complementos).

## Archivos

| Archivo | Función |
|---|---|
| `install.sh` | Instalación en una línea |
| `klipperscreen-tigertag.py` | El complemento: barra superior, ventana al escanear, animación, menús de Spoolman ocultos |
| `kstheme-style.css`, `kstheme-style.conf` | Colores del tema |
| `kstheme-background.jpg` | Fondo |
| `kstheme-logo.png` | Logo de la pantalla de inicio |
| `kstheme-splash.gif` | Animación de arranque |

## Solución de problemas

| Lo que ves | Qué hacer |
|---|---|
| `No KlipperScreen in …` | Ejecuta la línea con el usuario que ejecuta KlipperScreen |
| `too old for add-ons` | Actualiza KlipperScreen (0.4.8 o posterior) y vuelve a ejecutar la línea |
| Tema sin animación ni fondo | Vuelve a ejecutar la línea: ajusta cada `KlipperScreen.conf` |
| No aparece la bobina en la barra superior | Instala tigertag-klipper en la impresora y luego `FIRMWARE_RESTART` |

## Licencia

AGPL-3.0, como KlipperScreen: ver [LICENSE](LICENSE) y [NOTICE.md](NOTICE.md).

«TigerTag» y la cabeza de tigre pertenecen al TigerTag Project; aquí solo se usan para
nombrarlo.
