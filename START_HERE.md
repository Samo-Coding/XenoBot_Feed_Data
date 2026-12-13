# START_HERE — XenoBot Original Tree + Inventory

This repository is the **original folder tree** of the author's XenoBot files
(folders + subfolders preserved) plus a full, verified inventory.

## What this repo contains

- `Files/` — the original tree, structure preserved exactly.
- `Inventory/`
  - `files.csv` — one row per file: path, relative path, name, title (without
    extension), extension, size, created/modified/accessed, parent folder, depth,
    hash (sha256).
  - `folders.csv` — one row per folder: path, relative path, depth, parent,
    created/modified/accessed, subfolder count, direct/recursive file counts and
    sizes.
  - `extensions.csv` — every extension found in the source, marked
    `included_in_archive = YES/NO`, with count and bytes.
  - `extensions.txt` — human-readable version of the above.
  - `inventory.json` — full nested tree + flat lists (for programmatic use).
  - `inventory.md` — human-readable summary.
- `SUMMARY.txt` — PASS/FAIL verification of the copy.

## Whitelist (what is included)

Only these extensions are copied to `Files/` and listed as `YES` in
`Inventory/extensions.csv`:

`.lua`, `.log`, `.txt`, `.xbst`, `.xblua`, `.xml`, `.dll`, `.ini`, `.bmp`, `.db`, `.url`

Excluded (present in the source but **not** in this repo):
`.rar`, `.wav`, `.jpg`, `.png`, `.exe`, `.msi`, `.zip`, `<no extension>`, `.csv`

## Guarantees (verified at creation time)

- Files included (src): 3,530
- Bytes included (src): 233,643,106
- Files copied:         3,530
- Bytes copied:         233,643,106
- Files excluded:       149
- Result:               PASS — copy matches filtered source exactly

## How an AI should use this repo

### To read a single file by path (preferred for one specific file)

Use the `Files/` tree directly with raw URLs:

`https://raw.githubusercontent.com/Samo-Coding/XenoBot_Feed_Data/main/Files/<relative-path>`

Example:
`https://raw.githubusercontent.com/Samo-Coding/XenoBot_Feed_Data/main/Files/Scripts/Follow Person.lua`

If the exact relative path is unknown, look it up first in:

`https://raw.githubusercontent.com/Samo-Coding/XenoBot_Feed_Data/main/Inventory/files.csv`

Search `rel_path` for the filename or subfolder. Then build the raw URL from the
matched `rel_path`.

### To find which folder contains a file or how big a folder is

Fetch:

`https://raw.githubusercontent.com/Samo-Coding/XenoBot_Feed_Data/main/Inventory/folders.csv`

Filter by `rel_path` or `parent_rel`.

### To check what extensions exist and what was excluded

Fetch:

`https://raw.githubusercontent.com/Samo-Coding/XenoBot_Feed_Data/main/Inventory/extensions.csv`

### To verify the archive is intact

Fetch:

`https://raw.githubusercontent.com/Samo-Coding/XenoBot_Feed_Data/main/SUMMARY.txt`

It must contain `RESULT: PASS — copy matches filtered source exactly`.

## Sibling repo

The **bundle archive** (503 bundles + `manifest.csv`) is in:
`https://github.com/Samo-Coding/xenobot-bundles`

Prefer `XenoBot_Feed_Data` for a single specific file by path.
Prefer `xenobot-bundles` when you need to fetch many files quickly
(one bundle can contain dozens of files).

## Do not

- Do not assume a file's path from its name. Use `Inventory/files.csv` to find the
  exact `rel_path`, then build the raw URL from it. Paths can include spaces,
  apostrophes, `#`, and subfolders.
- Do not assume the file you want is included — check `Inventory/extensions.csv`
  first if the extension is not in the whitelist above.