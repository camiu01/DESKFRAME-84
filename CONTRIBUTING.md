# Contributing to DESKFRAME-84

First off, thank you for considering contributing to **DESKFRAME-84**! The design is still **untested**, so fit reports from real prints are the most valuable contribution right now.

Please take a moment to review this document to ensure a smooth workflow and keep the parametric model consistent.

---

## Code of Conduct

This project adheres to the [Contributor Covenant](CODE_OF_CONDUCT.md). Please be respectful, constructive, and considerate of other contributors in issues, discussions, and pull requests.

---

## Architecture Overview

DESKFRAME-84 is a single OpenSCAD file: Customizer parameters at the top, derived values, then one module per printed part and a `part` selector that outputs each part already oriented for the bed.

```text
DESKFRAME-84/
├── retro_monitor_case.scad            # Customizer parameters + geometry + part selector
├── stl/                               # Bed-oriented exports, one file per part
├── minipc.3mf                         # Bambu Studio project (11 named plates)
├── guide/
│   ├── make_guide.py                  # Builds the assembly guide PDF from step renders
│   └── step*.png                      # Renders made with -D asm_step=N
├── tools/
│   └── update_3mf.py                  # Pushes stl/, guide, pictures and BOM into minipc.3mf
├── docs/images/                       # README renders
└── BOM.txt                            # Bill of materials
```

Frame of reference (assembly, monitor upright): `X` = width seen from the front, `Y` = depth toward the back (0 = monitor glass), `Z` = height (0 = monitor bottom edge).

---

## Reporting Fit Results

Use the **Fitment & Tolerance Feedback** issue template. Include your monitor and PC models, filament, printer and the `tol` value used, plus caliper measurements when a cutout is misplaced.

---

## Adapting to Other Hardware

1. **Monitor:** adjust the *Monitor - Arzopa 15.6* tab (panel size, step profile, port zone, control cutout).
2. **Mini PC:** adjust the *Mini PC - Firebat F1P* tab (body size, VESA pattern, side holes, I/O and rear windows).
3. **Splitting:** keep every piece within 220 × 220 mm using the *Part Splitting* tab.
4. **Printability:** every part must print without supports. Keep overhangs at 45° or less and bridges short; open windows toward the bed-facing edge instead of bridging across them.

---

## Development & Testing Checklist

Before opening a pull request:

- [ ] Open `retro_monitor_case.scad` in OpenSCAD (v2021.01+) and ensure it renders without errors or `undefined` warnings.
- [ ] Preview `part = "assembly"` and check the console echo (stand length, total depth).
- [ ] Render (**F6**) every part you touched and export it to `stl/` with the same file name.
- [ ] Slice the changed parts with supports disabled and check the slicer reports no floating regions.
- [ ] If parts or docs changed, regenerate the guide (`python guide/make_guide.py`) and run `python tools/update_3mf.py`.
- [ ] Update `CHANGELOG.md` under `## [Unreleased]`.

---

## Submitting Pull Requests

1. Fork the repository and create your feature branch:
   ```bash
   git checkout -b feature/short-description
   ```
2. Commit your changes with clear, descriptive commit messages:
   ```bash
   git commit -m "feat(hump): add side vent for hotter mini PCs"
   ```
3. Push your branch to GitHub:
   ```bash
   git push origin feature/short-description
   ```
4. Open a Pull Request targeting the `main` branch. Describe the change, the hardware it was measured on, and any test prints.

## Documentation conventions

These rules are shared by every project under [camiu01](https://github.com/camiu01) and keep the
documentation consistent from one repository to the next. Follow them when you add or edit any
Markdown file, and update this section in every repository if a rule changes.

### README.md

- Starts with a centered header: title, one-line tagline (`###`), badges on one line, a hero image
  (photo, GIF, render or screenshot), then quick links separated by ` · `.
- The intro prose follows the header, before the first section.
- Top-level sections, in this order, omitting the ones that do not apply:
  **What it does**, **Getting started**, **Usage**, **Configuration**, **How it works**,
  **Limitations**, **Development**, **License**.
- When a section is renamed, keep the old anchor with `<a id="old-anchor"></a>` above the heading.

### TODO.md

- Title `# TODO`, followed by `> Last reviewed: YYYY-MM-DD`.
- One `##` section per **area** of the project (for example Firmware, Web dashboard, Docs, CI).
  Areas are ordered by how much open work they hold.
- Inside an area, open items come first as `- [ ] **Short title** — context`, then completed
  items as `- [x] ...`. Use `Blocked:` or `Needs hardware:` at the start of the context when an
  item cannot progress.
- Completed items that shipped in a release move to `CHANGELOG.md`; keep only recent ones here.

### CHANGELOG.md

- Follows [Keep a Changelog 1.1.0](https://keepachangelog.com/en/1.1.0/).
- Newest first: `## [Unreleased]`, then `## [x.y.z] - YYYY-MM-DD` (or `## YYYY-MM-DD` for projects
  without version numbers).
- Entries are grouped under `### Added`, `### Changed`, `### Deprecated`, `### Removed`,
  `### Fixed` and `### Security`, omitting empty groups.

### docs/

- `docs/README.md` is the index: the title, then a table of every document with a one-line
  description, then any reading paths.
- Every other file in `docs/` starts with its `# Title` followed by the navigation line
  `[← README](../README.md) · [Docs index](README.md)`.
- File-level comments required by a project (such as `@file`/`@brief`) stay above the title.

### Commits and files

- No AI attribution lines (such as `Co-Authored-By`) in commit messages or pull requests.
- Preserve each file's existing line endings and encoding.
