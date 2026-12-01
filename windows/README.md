# Holmes OS — Complete Cursor Set for Windows

Spider-Verse + Editorial Brutalist cursor themes (**Dark** and **Light**) pre-built as `.cur` packages for **Windows 10** and **Windows 11**, complete with an interactive installer, applier, and uninstaller.

## Themes Included

* **holmes-dark**: Spider-Verse dark theme (cyan/red glitch) — located in `dark/`
* **holmes-light**: Editorial light theme (cobalt/emerald/red) — located in `light/`

## Included Cursors (17 types)

| Cursor File | Registry Key | Windows Pointer Role |
| :--- | :--- | :--- |
| `holmes-arrow.cur` | `Arrow` | Normal Select |
| `holmes-help.cur` | `Help` | Help Select |
| `holmes-work.cur` | `AppStarting` | Working in Background |
| `holmes-busy.cur` | `Wait` | Busy |
| `holmes-cross.cur` | `Crosshair` | Precision Select |
| `holmes-text.cur` | `IBeam` | Text Select |
| `holmes-hand.cur` | `NWPen` | Handwriting |
| `holmes-unavail.cur` | `No` | Unavailable |
| `holmes-vert.cur` | `SizeNS` | Vertical Resize |
| `holmes-horz.cur` | `SizeWE` | Horizontal Resize |
| `holmes-dgn1.cur` | `SizeNWSE` | Diagonal Resize 1 |
| `holmes-dgn2.cur` | `SizeNESW` | Diagonal Resize 2 |
| `holmes-move.cur` | `SizeAll` | Move |
| `holmes-alternate.cur` | `UpArrow` | Alternate Select |
| `holmes-pointer.cur` | `Hand` | Link Select (pointer) |
| `holmes-location.cur` | `Pin` | Location Select |
| `holmes-person.cur` | `Person` | Person Select (Contacts) |

Zoom-in and zoom-out SVGs are also available in the repository's `holmes-dark/` and `holmes-light/` source folders. They are not assigned to standard Windows cursor roles.

## Requirements

* **Windows 10** or **Windows 11**.
* **Extracted folder**: Make sure you extract the ZIP archive before running the script (do not run `install-windows.bat` directly from inside a compressed file).
* **Administrator permission (UAC)**: Requested briefly during execution only to copy or remove cursor files inside `C:\Windows\Cursors\`.

## Installation

1. Open the `windows/` directory and double-click **`install-windows.bat`**.
2. Choose an option from the interactive menu:
   * **`[1]`** Install & Apply **holmes-dark**
   * **`[2]`** Install & Apply **holmes-light**
   * **`[3]`** Install **both** themes (with an option to apply one immediately)
3. Accept the **UAC (Administrator)** prompt when requested.
4. The selected cursor theme is applied immediately. You can also press **`Y`** at the end to open Windows **Mouse Pointer Settings** (`main.cpl`).

> **Clean Install:** If `C:\Windows\Cursors\holmes-dark` or `C:\Windows\Cursors\holmes-light` already exists, the script removes and recreates the folder automatically to avoid stale files.

## Switching Themes Manually

Once installed, you can switch between themes at any time:

1. Press `Win + R`, type `main.cpl`, and press **Enter**.
2. Open the **Pointers** tab.
3. Under **Scheme**, select **holmes-dark** or **holmes-light** and click **OK**.

## Uninstallationde

1. Run **`install-windows.bat`**.
2. Select **`[4]`** (holmes-dark), **`[5]`** (holmes-light), or **`[6]`** (Both).
3. The script cleanly removes:
   * The cursor folders inside `C:\Windows\Cursors\`
   * The scheme entries inside `HKCU\Control Panel\Cursors\Schemes`
4. If the removed theme was currently active, press **`Y`** when prompted to open **Mouse Pointer Settings** and switch back to the default Windows scheme.