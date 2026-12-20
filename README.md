# Visual FoxPro Code Comparison Tool

A fast, standalone Windows desktop utility for comparing **Visual FoxPro (VFP)** source code, visual class libraries, forms, reports, menus, projects, databases, and table schemas — **with zero prerequisites**.

> **Developed By:** SamKalp Labs LLP  
> **Contact:** [contact@sam-kalp.com](mailto:contact@sam-kalp.com)  
> **License:** Freeware — Provided "as-is" without warranty of any kind.

---

## Download

- **Latest Release (Windows 10/11 64-bit):** [FoxProCodeComparison-v1.0.0-win-x64.zip](https://github.com/kalpesh2804/FoxProCodeComparison/raw/main/FoxProCodeComparison-v1.0.0-win-x64.zip) *(63.12 MB — contains signed `FoxProCodeComparison.exe`, `README.txt`, and `SHA256SUMS.txt`)*
- **Releases Page:** [github.com/kalpesh2804/FoxProCodeComparison/releases](https://github.com/kalpesh2804/FoxProCodeComparison/releases)
- **SHA-256 Checksum (`FoxProCodeComparison.exe`):** `91E9585A10E4FE9DA24C542BC9F47B9F2A0EF02B9943E41322841F80DBA0AC01`

---

## Key Features

- **Zero Prerequisites:** Self-contained single-file 64-bit Windows executable. No Visual FoxPro 9, VFPOLEDB, FoxBin2Prg, or .NET Runtime installation required.
- **Strictly Read-Only & Safe:** Opens all FoxPro files in read-only mode. Never modifies, locks, or packs your production `.VCX`, `.SCX`, `.FRX`, `.DBC`, or `.DBF` files.
- **Smart Method-by-Method Comparison:**
  - **Class Libraries (`.VCX` / `.VCT`):** Two-step **Object → Method** comparison (plus properties & member declarations).
  - **Forms (`.SCX` / `.SCT`):** Direct one-step **Form Method** selector across the form and all controls.
  - **Programs (`.PRG`, `.MPR`, `.QPR`, `.SPR`):** Automatic detection — multi-procedure files open in **Procedure / Function** comparison mode; simple single-script files open directly in **Compare Entire File** view.
  - **Compare Entire File:** Switch between single-method diff and full-file side-by-side diff anytime in one click.
- **Accurate VFP Container Normalization:** Ignores noisy binary artifacts such as VFP `TIMESTAMP`, deleted memo records, unpacked `.VCT`/`.SCT` blocks, record ordering, and FoxBin2Prg `**` separator differences — highlighting only real code and property changes.
- **Side-by-Side Diff Viewer:**
  - Synchronized vertical and horizontal scrolling.
  - Inline character-level diff highlighting on modified lines.
  - Clear `+ row#` (added) and `- row#` (deleted) line-number markers.
  - Multi-line drag / `Shift+Click` / `Ctrl+A` selection and double-click (`F2`) inline text selection with clean `Ctrl+C` copy from either **Left** or **Right** pane.
  - Hunk-level navigation with `F7` (Next Change) and `Shift+F7` (Previous Change).
- **Re-compare Selected File(s):** Press `F5`, click **Re-compare (F5)**, or right-click selected rows to refresh individual files directly from disk without rescanning the entire folder.
- **Built-in Code Search (`Find Code` tab):** Search any FoxPro folder independently across `.PRG`, `.SCX`, `.VCX`, `.FRX`, `.MNX`, `.PJX`, `.DBC`, and `.H` files with case/whole-word/regex support and live highlighted preview.
- **Persistent Path History:** Remembers recently used Left, Right, and Search folders in `%LOCALAPPDATA%\FoxProCodeComparison\path_history.json` with dropdown history and inline autocomplete.
- **HTML Report Export:** Generate shareable summary reports for code reviews and release audits.
- **Digitally Signed & Tamper-Protected:** Signed with **SamKalp Labs LLP**'s commercial code-signing certificate (Certum / DigiCert timestamp) and protected by runtime Authenticode integrity verification.

---

## Supported File Types

| Category | Extensions | Comparison Mode |
|---|---|---|
| Programs & Scripts | `.prg`, `.mpr`, `.qpr`, `.spr`, `.fky` | Procedure/Function diff or Full-file diff |
| Class Libraries | `.vcx` (+ `.vct`) | Object → Method diff + Full-file diff |
| Forms | `.scx` (+ `.sct`) | Form Method diff + Full-file diff |
| Reports & Labels | `.frx` (+ `.frt`), `.lbx` (+ `.lbt`) | Structured metadata & expression diff |
| Menus & Projects | `.mnx` (+ `.mnt`), `.pjx` (+ `.pjt`) | Canonical sorted entry & snippet diff |
| Database Containers | `.dbc` (+ `.dct`) | Tables, views, connections & stored procedures |
| Tables | `.dbf` (+ `.fpt`) | Schema diff, field changes, record & memo check |
| Headers & Text | `.h`, `.ch`, `.txt`, `.ini`, `.xml`, `.json`, `.sql`, `.fpw`, `.cfg` | Full-file text diff |

> **Note:** Compiled Visual FoxPro bytecode files (`.fxp`, `.app`, `.exe`) where source `METHODS` memos are stripped are **not** supported.

---

## System Requirements

- **OS:** Windows 10 or Windows 11 (64-bit / `x64`)
- **Disk Space:** ~70 MB (single portable `.exe`)
- **Runtime:** None required (self-contained)

---

## Quick Start

1. Download and extract **[FoxProCodeComparison-v1.0.0-win-x64.zip](https://github.com/kalpesh2804/FoxProCodeComparison/raw/main/FoxProCodeComparison-v1.0.0-win-x64.zip)**.
2. Run **`FoxProCodeComparison.exe`**.
   - To verify integrity, check *Properties → Digital Signatures*: signer should be **SamKalp Labs LLP**.
3. Select **Left Folder (Base)** and **Right Folder (Target)** (or click **Load Sample Data** to explore immediately — sample files are created safely in your `%TEMP%` folder).
4. Click **Compare Folders**.
5. Double-click any file (or press `Enter`) to open **Method / Procedure Comparison** or **Compare Entire File**.

### Keyboard Shortcuts

| Shortcut | Action |
|---|---|
| `Enter` | Open selected file in Detailed Comparison Window |
| `F5` | Re-compare selected file(s) from disk |
| `F7` / `Shift+F7` | Jump to Next / Previous difference block |
| `Ctrl+A` | Select all lines in active Left/Right pane |
| `Ctrl+C` | Copy selected code from active Left/Right pane |
| `F2` / Double-click line | Enter read-only inline text selection inside a line |
| `Alt+Left` / `Alt+Right` | Navigate Previous / Next file in Detailed Window |
| `Esc` | Close Detailed Comparison Window |
| `F1` | Open About dialog |

---

## Security & Integrity Verification

The official release executable is digitally signed by **SamKalp Labs LLP** and timestamped via DigiCert. You can verify the download using PowerShell:

```powershell
Get-AuthenticodeSignature .\FoxProCodeComparison.exe
Get-FileHash .\FoxProCodeComparison.exe -Algorithm SHA256
```

Compare the SHA-256 hash against the included **`SHA256SUMS.txt`**.

If an executable has been modified, corrupted, or stripped of its signature, the built-in integrity check will refuse to launch it.

---

## License & Disclaimer

Copyright © 2026 **SamKalp Labs LLP**. All rights reserved.

This software is distributed as **freeware** for personal and commercial use. It may be redistributed only in its original, unmodified, digitally signed form. The software is provided **"as-is"**, without warranty of any kind, express or implied.

For feedback, bug reports, or commercial support, contact **[contact@sam-kalp.com](mailto:contact@sam-kalp.com)**.
