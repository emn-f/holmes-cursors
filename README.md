# Holmes Cursors

Spider-Verse + Editorial Brutalist cursor themes (**Dark** and **Light**) built for **Linux (XCursor)** and **Windows 10/11**.

## Themes Included

* **holmes-dark**: Spider-Verse dark theme (cyan/red glitch).
* **holmes-light**: Editorial light theme (cobalt/emerald/red).
* **Alternatives**: Extra SVG cursor variants available in `alternatives/` (SVG only for now).

## Repository Structure

```text
holmes-cursors/
├── alternatives/           # Alternative SVG cursor designs
├── holmes-dark/    # Source SVGs for the Dark theme
├── holmes-light/   # Source SVGs for the Light theme
├── windows/                # Pre-built .cur files (dark/ & light/) + install-windows.bat
├── linux/                  # Linux XCursor build + install-linux.sh
├── LICENSE
└── README.md

```


## Linux Installation (Primary)

### Prerequisites

Install **ImageMagick** (`magick`) and **xcursorgen**:

* **Fedora:** `sudo dnf install ImageMagick xcursorgen`
* **Ubuntu / Debian:** `sudo apt install imagemagick x11-apps`

### Build & Install

Run the script from the repository root:

```bash
chmod +x install-linux.sh
./linux/install-linux.sh    # Installs both Dark and Light

# or choose a single variant:
./install-linux.sh dark
./install-linux.sh light

```

Themes are installed to `~/.icons/holmes-dark` and `~/.icons/holmes-light`.

### Apply on GNOME

```bash
gsettings set org.gnome.desktop.interface cursor-theme 'holmes-dark'
# or
gsettings set org.gnome.desktop.interface cursor-theme 'holmes-light'

```


## Windows 10 / 11 Installation

1. Download or clone the repository and **extract the ZIP file**.
2. Open the `windows/` folder and double-click **`install-windows.bat`**.
3. Use the interactive menu to:
* Install & apply **holmes-dark**, **holmes-light**, or **both**.
* Uninstall either or both themes cleanly (removes both `C:\Windows\Cursors\holmes-*` and the `HKCU` registry entries).


4. Accept the **UAC (Administrator)** prompt when requested.

See `windows/README.md` for the full list of the 15 included cursor types.
