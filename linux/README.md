# Holmes OS — Complete Cursor Set for Linux (XCursor)

Spider-Verse + Editorial Brutalist cursor themes (**Dark** and **Light**) built from SVG sources into multi-size (`24px`, `32px`, `48px`) Linux XCursor packages.

## Themes Included

* **holmes-dark**: Spider-Verse dark theme (cyan/red glitch) — built from `../holmes-dark/`
* **holmes-light**: Editorial light theme (cobalt/emerald/red) — built from `../holmes-light/`

## Included Cursors (15 types + X11 aliases)

| Source SVG | Primary XCursor | Description |
| :--- | :--- | :--- |
| `arrow.svg` | `left_ptr` | Normal Select |
| `help.svg` | `help` | Help Select |
| `work.svg` | `left_ptr_watch` | Working in Background |
| `busy.svg` | `watch` | Busy |
| `cross.svg` | `crosshair` | Precision Select |
| `text.svg` | `xterm` | Text Select |
| `hand.svg` | `pencil` | Handwriting |
| `unavail.svg` | `not-allowed` | Unavailable |
| `vert.svg` | `ns-resize` | Vertical Resize |
| `horz.svg` | `ew-resize` | Horizontal Resize |
| `dgn1.svg` | `nwse-resize` | Diagonal Resize 1 |
| `dgn2.svg` | `nesw-resize` | Diagonal Resize 2 |
| `move.svg` | `move` | Move |
| `alternate.svg` | `up_arrow` | Alternate Select |
| `pointer.svg` | `hand2` | Link Select (pointer) |

## Prerequisites

Install **ImageMagick** (`magick`) and **xcursorgen** before running the build script:

* **Fedora:**
  ```bash
  sudo dnf install ImageMagick xcursorgen
  ```
* **Ubuntu / Debian:**
  ```bash
  sudo apt install imagemagick x11-apps
  ```
* **Arch Linux:**
  ```bash
  sudo pacman -S imagemagick xorg-xcursorgen
  ```

## Build & Installation

From the `linux/` directory (or using `./linux/install-linux.sh` from the repository root):

```bash
chmod +x install-linux.sh
./install-linux.sh          # Builds and installs both Dark and Light
```

Or install a single variant:

```bash
./install-linux.sh dark
./install-linux.sh light
```

Themes are installed to `~/.icons/holmes-dark` and `~/.icons/holmes-light`. Re-running the script cleanly replaces any previous installation.

## Applying the Theme

* **GNOME:**
  ```bash
  gsettings set org.gnome.desktop.interface cursor-theme 'holmes-dark'
  # or
  gsettings set org.gnome.desktop.interface cursor-theme 'holmes-light'
  ```
* **KDE Plasma:** Open **System Settings > Appearance > Cursors** and select **holmes-dark** or **holmes-light**.
* **Hyprland / Wayland:** Set `env = XCURSOR_THEME,holmes-dark` (and `hyprctl setcursor holmes-dark 24`).

## Uninstallation

Remove either or both themes from `~/.icons/`:

```bash
./install-linux.sh uninstall        # Removes both themes
./install-linux.sh uninstall dark   # Removes only holmes-dark
./install-linux.sh uninstall light  # Removes only holmes-light
```