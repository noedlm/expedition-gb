# Expedition GB

Working title / codename for a Game Boy (DMG/GBC) homebrew project: exploration and tactics vibes (Zelda / Pokémon / Advance Wars–style inspirations), built with **GBDK-2020**. The same `.gb` ROM you run in an emulator is what you copy to a flash cart for real hardware.

## Prerequisites

1. **GBDK-2020** (active community toolchain; this is the maintained fork of classic GBDK)  
   - Releases: <https://github.com/gbdk-2020/gbdk-2020/releases>  
   - Extract the archive; do **not** commit the SDK into this repo.

2. **Emulator** (pick one)  
   - [mGBA](https://mgba.io/) — recommended for development on Windows and macOS.

3. **Git** — for version control. [Git for Windows](https://git-scm.com/download/win) if needed.

4. **Optional:** GNU `make` — if you use the `Makefile` on Windows, install via [MSYS2](https://www.msys2.org/), Git Bash’s tools, or Chocolatey. Otherwise use `build.ps1` on Windows without Make.

## Environment variable

Point **`GBDK_HOME`** (or **`GBDKDIR`**) at the **root** of your extracted GBDK folder (the directory that contains `bin/lcc` / `bin/lcc.exe`).

**PowerShell (Windows):**

```powershell
$env:GBDK_HOME = "C:\path\to\gbdk-2020"
```

**bash / zsh (macOS, Linux, Git Bash):**

```bash
export GBDK_HOME="$HOME/gbdk-2020"
```

## Build

### Windows (PowerShell, no Make)

```powershell
cd D:\Projects\expedition-gb
$env:GBDK_HOME = "C:\path\to\gbdk-2020"
.\build.ps1
```

Output: `expedition-gb.gb` in the project root.

### Make (macOS / Linux / Git Bash on Windows)

```bash
export GBDK_HOME="$HOME/gbdk-2020"
make
```

## Run

Open **`expedition-gb.gb`** in mGBA (File → Open, or drag the file onto the window). You should get a running ROM (blank screen is normal for this starter).

Same file can be loaded in **RetroArch**, **Delta**, etc., or copied to a **Game Boy flash cart** when you are ready for hardware.

## Create the GitHub repository

GitHub could not be created automatically from this environment. On your machine (with `git` and `gh` or the website):

```bash
cd D:\Projects\expedition-gb
git init
git add .
git commit -m "Initial GBDK-2020 boilerplate"
```

Then create a remote named **`expedition-gb`** (or your preferred name) and push:

```bash
gh repo create expedition-gb --private --source=. --remote=origin --push
# or create an empty repo on github.com and:
git remote add origin https://github.com/YOUR_USER/expedition-gb.git
git branch -M main
git push -u origin main
```

## Layout

| Path | Purpose |
|------|---------|
| `src/main.c` | Entry point: display on, joypad + vsync loop |
| `Makefile` | `lcc` build via `GBDK_HOME` |
| `build.ps1` | Windows build without Make |
| `.gitignore` | Ignores ROMs and intermediate files (adjust if you want to ship `.gb` in releases) |

## License

MIT — see [LICENSE](LICENSE).
