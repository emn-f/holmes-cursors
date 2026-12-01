# HOLMES_ Cursors

Pack of **15 core cursor types** plus four additional SVG icons inspired by the *Spider-Verse + Editorial Brutalist* aesthetic of the [EMANUEL FERREIRA aka HOLMES_](https://emn-f.github.io/holmes/pt-br/) portfolio.

Available in two variants:
- **`holmes-dark`** — cyan (`#00e5ff`) + red (`#ff0033`) glitch
- **`holmes-light`** — editorial cobalt (`#1d4ed8`) + emerald (`#6ee7b7`) + red (`#e62429`)

> Extra experimental SVG variants are also available in [`alternatives/`](./alternatives) (SVG only for now).

---

## Preview (15 cursors)

| Cursor | Role | Dark | Light | Hotspot (`32×32`) |
| :--- | :--- | :---: | :---: | :--- |
| `arrow` | Normal Select | ![dark arrow](./holmes-dark/arrow.svg) | ![light arrow](./holmes-light/arrow.svg) | `(2, 2)` |
| `pointer` | Link Select / hover (reticle) | ![dark pointer](./holmes-dark/pointer.svg) | ![light pointer](./holmes-light/pointer.svg) | `(12, 12)` |
| `help` | Help Select | ![dark help](./holmes-dark/help.svg) | ![light help](./holmes-light/help.svg) | `(2, 2)` |
| `work` | Working in Background | ![dark work](./holmes-dark/work.svg) | ![light work](./holmes-light/work.svg) | `(2, 2)` |
| `busy` | Busy | ![dark busy](./holmes-dark/busy.svg) | ![light busy](./holmes-light/busy.svg) | `(16, 16)` |
| `cross` | Precision Select | ![dark cross](./holmes-dark/cross.svg) | ![light cross](./holmes-light/cross.svg) | `(16, 16)` |
| `text` | Text Select (`I-Beam`) | ![dark text](./holmes-dark/text.svg) | ![light text](./holmes-light/text.svg) | `(16, 16)` |
| `hand` | Handwriting / drawing | ![dark hand](./holmes-dark/hand.svg) | ![light hand](./holmes-light/hand.svg) | `(4, 28)` |
| `unavail` | Unavailable | ![dark unavail](./holmes-dark/unavail.svg) | ![light unavail](./holmes-light/unavail.svg) | `(16, 16)` |
| `vert` | Vertical Resize | ![dark vert](./holmes-dark/vert.svg) | ![light vert](./holmes-light/vert.svg) | `(16, 16)` |
| `horz` | Horizontal Resize | ![dark horz](./holmes-dark/horz.svg) | ![light horz](./holmes-light/horz.svg) | `(16, 16)` |
| `dgn1` | Diagonal Resize (`↖↘`) | ![dark dgn1](./holmes-dark/dgn1.svg) | ![light dgn1](./holmes-light/dgn1.svg) | `(16, 16)` |
| `dgn2` | Diagonal Resize (`↗↙`) | ![dark dgn2](./holmes-dark/dgn2.svg) | ![light dgn2](./holmes-light/dgn2.svg) | `(16, 16)` |
| `move` | Move | ![dark move](./holmes-dark/move.svg) | ![light move](./holmes-light/move.svg) | `(16, 16)` |
| `alternate` | Alternate Select | ![dark alternate](./holmes-dark/alternate.svg) | ![light alternate](./holmes-light/alternate.svg) | `(16, 4)` |

### Additional SVG icons

These are source SVGs for zoom controls and Windows' newer pointer roles; the zoom icons are not assigned to a standard Windows cursor role.

| Icon | Dark | Light | Windows role |
| :--- | :---: | :---: | :--- |
| Zoom In | ![dark zoom in](./holmes-dark/zoom-in.svg) | ![light zoom in](./holmes-light/zoom-in.svg) | — |
| Zoom Out | ![dark zoom out](./holmes-dark/zoom-out.svg) | ![light zoom out](./holmes-light/zoom-out.svg) | — |
| Location Select | ![dark location](./holmes-dark/location.svg) | ![light location](./holmes-light/location.svg) | `Pin` |
| Person Select (Contacts) | ![dark person](./holmes-dark/person.svg) | ![light person](./holmes-light/person.svg) | `Person` |

---

## Installation

### Linux (GNOME / KDE / Hyprland)

The [`linux/install-linux.sh`](./linux/install-linux.sh) script converts all SVGs into **XCursor** themes (`24px`, `32px`, `48px`) with exact hotspots and installs them to `~/.icons/holmes-dark` and `~/.icons/holmes-light`.

1. Install `ImageMagick` and `xcursorgen`:
   ```bash
   # Fedora
   sudo dnf install ImageMagick xcursorgen

   # Ubuntu / Debian
   sudo apt install imagemagick x11-apps
   ```
2. Clone and run the installer:
   ```bash
   git clone https://github.com/emn-f/holmes-cursors.git
   cd holmes-cursors
   chmod +x linux/install-linux.sh
   ./linux/install-linux.sh all    # or: dark | light
   ```
3. Apply the theme:
   ```bash
   # GNOME
   gsettings set org.gnome.desktop.interface cursor-theme 'holmes-dark'
   gsettings set org.gnome.desktop.interface cursor-size 32
   ```
   - **KDE Plasma:** *System Settings → Appearance → Cursors* → select **holmes-dark** or **holmes-light**.
   - **Hyprland:** add to `~/.config/hypr/hyprland.conf`:
     ```ini
     env = XCURSOR_THEME,holmes-dark
     env = XCURSOR_SIZE,32
     ```
4. To uninstall anytime:
   ```bash
   ./linux/install-linux.sh uninstall all    # or: dark | light
   ```

See [`linux/README.md`](./linux/README.md) for full details.

---

### Windows 10 / 11

1. Download the latest ZIP from the **Releases** tab (or clone this repository) and **extract all files**.
2. Open the `windows/` folder and double-click **[`install-windows.bat`](./windows/install-windows.bat)**.
3. Use the interactive menu to install & apply **`holmes-dark`**, **`holmes-light`**, or **both** — or uninstall them cleanly anytime.
4. Accept the **Administrator (UAC)** prompt when requested (used only to copy files into `C:\Windows\Cursors\`).

To switch themes manually later, press `Win + R`, run `main.cpl`, open the **Pointers** tab, and select **`holmes-dark`** or **`holmes-light`** under **Scheme**.

See [`windows/README.md`](./windows/README.md) for full details.

---

### macOS

macOS does not natively support global `.cur` or `XCursor` themes. To use these cursors on Mac:

1. Convert the SVGs from [`holmes-dark/`](./holmes-dark) or [`holmes-light/`](./holmes-light) to high-resolution PNGs:
   ```bash
   brew install imagemagick
   magick -background none -density 384 holmes-dark/arrow.svg -resize 64x64 arrow@2x.png
   ```
2. Import the PNGs using [**Mousecape**](https://github.com/alexzielenski/Mousecape), using the hotspots from the table above (multiplied by `2` for Retina `@2x`).

---

## License

MIT — [Emanuel Ferreira (`emn-f`)](https://github.com/emn-f).
