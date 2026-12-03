<div align="center">

# DESKFRAME-84
### Retro desk all-in-one for a 15.6" portable monitor and a mini PC

[![License CC BY-SA 4.0](https://img.shields.io/badge/License_CC_BY--SA_4.0-blue)](LICENSE)
![OpenSCAD](https://img.shields.io/badge/OpenSCAD-A67C00?logo=openscad&logoColor=white)
![Bambu Studio](https://img.shields.io/badge/Bambu_Studio-00AE42?logoColor=white)
![Python](https://img.shields.io/badge/Python-3776AB?logo=python&logoColor=white)
![Status: untested](https://img.shields.io/badge/Status-untested-orange)

<img src="docs/images/render_front.png" alt="OpenSCAD render of the DESKFRAME-84 front bezel with louvered lower band" height="360" />
<img src="docs/images/render_back.png" alt="OpenSCAD render of the DESKFRAME-84 rear hump, louvers and kickstand" height="360" />

[What it does](#what-it-does) · [Getting started](#getting-started) · [Usage](#usage) · [Configuration](#configuration) · [Limitations](#limitations) · [License](#license)

</div>

> [!WARNING]
> **Untested design.** No complete unit has been printed and assembled yet. Dimensions for monitor buttons, ports and PC I/O come from photos. Print the test parts first and please report fit results through a [Fitment & Tolerance issue](../../issues/new?template=fitment---tolerance-feedback.md).

A parametric, supportless 3D-printable enclosure in OpenSCAD that merges an Arzopa 15.6" portable monitor and a Firebat F1P mini PC into a single 80s-style desk monitor.

<a id="overview"></a>
## What it does

DESKFRAME-84 wraps the monitor in an inward-chamfered retro bezel and hides the mini PC in a slim rear hump instead of a CRT-deep shell. One USB-C cable carries video and power from the PC to the monitor, routed through a hidden channel.

### Key Highlights

* **Minimum-Depth Profile:** The frame hugs the monitor's stepped back (4.7 / 10.3 mm); only the central hump sticks out (~82 mm total depth).
* **Load Path on the Step:** A rear-cover riser rests on the 71.2 mm electronics step, so the PC weight never loads the thin upper panel.
* **70° Desk Stance:** Flat 20° foot cut on the bezel plus a flip-out kickstand with a printed stop tab.
* **Passive Cooling:** 8 mm air gap behind the PC, slotted mounting plate and horizontal rear louvers over the PC's top vents.
* **Interlocking Split:** Bezel and cover are cut into quarters on offset seams, so the cover locks the bezel together; every part fits a 220 × 220 mm bed.
* **Glue-Free, Rod-Free Assembly:** M3 heat-set inserts and countersunk screws only; the cable channel slides under the plate and the kickstand pivots on two screws.
* **Rear Panel Fully Open:** The PC's back (DC, HDMI, DP, LAN, 4× USB-A and its exhaust vents) faces an open side window; the DC cable is held by a zip-tie anchor.
* **Desk Details:** Recessed rubber feet, a flat kickstand pad, a retro carry handle on the hump and an inlaid `DESKFRAME-84` badge.
* **Supportless Printing:** Every part is exported already oriented for the bed, with 45° gussets and short bridges only.

### Supported Hardware & Cutouts

| Category | Component | Location | Notes |
| :--- | :--- | :--- | :--- |
| **Display** | Arzopa 15.6" (355 × 220 mm) | Bezel | Stepped back 4.7 / 10.3 mm, step at 71.2 mm |
| | Monitor ports (mini-HDMI, 2× USB-C) | Bezel left cavity | Room for a flat 90° USB-C plug, cable exits through the cover |
| | OSD buttons + AUX jack | Bezel right side | Single rounded cutout |
| **Computer** | Firebat F1P (128 × 128 × 47 mm) | Rear hump | VESA 75 plate + 2 side screws at 34 mm |
| | I/O panel (USB4, 2× USB-A, jack, power) | Hump left side | Open window |
| | Rear panel (DC, HDMI, DP, LAN, 4× USB-A, exhaust) | Hump right side | Full open window + zip-tie anchor |
| **Cabling** | USB-C ↔ USB-C, 90° | Cover channel | Video + power on one cable |

<a id="quick-start"></a>
## Getting started

### Prerequisites

* [OpenSCAD](https://openscad.org/) (v2021.01 or later)
* [Bambu Studio](https://bambulab.com/en/download/studio) or any slicer (the `.3mf` is a Bambu Studio project)
* [Python](https://www.python.org/) (v3.10+ with Pillow, required only to rebuild the assembly guide)

### Workflow

1. **Open the project:**
```bash
openscad retro_monitor_case.scad
```

2. **Configure parameters:**
   In OpenSCAD, open **Window** > **Customizer** to tune tolerances, monitor and PC dimensions, cutout heights and split lines.

3. **Verify design:**
   * Press `F5` with `part = "assembly"` to preview the full build with the kickstand open.
   * Watch the console for the computed kickstand length and total depth:
```text
ECHO: "Stand length=43.6657  open angle=125  hump depth=76.8  total depth=81.8"
```

4. **Print test parts first:** `test_coupon` (inserts, countersinks, VESA standoff) and `test_bezel` (monitor step fit + control cutout), about 30 min each.

<a id="manufacturing-guide"></a>
## Usage

### STL Export

Pre-exported, bed-oriented parts are in `stl/`. To regenerate one, set `part` in the Customizer, render (`F6`) and export (`F7`):

| Part | Qty | Material | Notes |
| :--- | :--- | :--- | :--- |
| `bezel_q0` … `bezel_q3` | 4 | PLA+ white | Front face down, anti-lift discs + 8 mm brim (peel off after printing) |
| `cover_q0` … `cover_q3` | 4 | PLA+ grey | Back face down, waffle ribs bridge the upper zone |
| `hump` | 1 | PLA+ (PETG if it runs hot) | Back face down |
| `plate` | 1 | PETG | Carries the PC |
| `stand` | 1 | PETG | Printed on edge, 6 mm brim |
| `channel` | 1 | Any | Printed with the hump |
| `logo_inlay` | 1 | PLA+ grey | Inlaid in `bezel_q0`, first 3 layers |
| `test_coupon`, `test_bezel` | 1 each | Any | Quick fit tests before the full print |

`minipc.3mf` holds all 10 named plates with filaments assigned, plus the assembly guide, preview pictures and BOM under **Project** > **Auxiliaries**. Total ≈ 20.7 h, ≈ 710 g.

### Recommended Slicer Settings

* **Filament:** PLA+ for bezel and cover, PETG for plate and kickstand.
* **Wall Loops / Perimeters:** `4` (keeps material around the heat-set inserts solid).
* **Infill:** `15%` Gyroid.
* **Supports:** None, on every part.
* **Bed:** Textured PEI; enable elephant-foot compensation (`0.15 mm`) for the bezel chamfer.

### Assembly Hardware

Full list in [`BOM.txt`](BOM.txt), step-by-step guide in [`DESKFRAME-84_assembly_guide.pdf`](DESKFRAME-84_assembly_guide.pdf).

* **Heat-Set Inserts:** 28× M3x6x5 + 3× M3x5x5 (OD 5 mm, hole 4.6 mm); the shorter ones go in the channel boss and the kickstand.
* **Countersunk Screws (DIN 7991):** 12× M3x8, 17× M3x12, 4× M3x20 (VESA, M4x20 if your PC uses M4), 2× M3x16 (kickstand hinge), 2× M3x6 (PC side holes).
* **Other:** 4× adhesive rubber feet Ø10 mm (≥ 1.5 mm thick), 1× 2.5 mm zip tie.
* **Cable:** USB-C ↔ USB-C, 25–30 cm, one end 90° flat, with video (DisplayPort Alt Mode), 10 Gbps+ and 60 W+ PD. USB 2.0 / 480 Mbps / charge-only cables carry no video.

<a id="extending-ports--vents"></a>
## Configuration

All dimensions live in the Customizer tabs at the top of `retro_monitor_case.scad`:

* **Render & Tolerances:** fit clearance, wall thickness, insert and screw holes.
* **Monitor - Arzopa 15.6:** panel size, step profile, bezel overlap, port zone and control cutout heights.
* **Bezel:** borders, chamfer, louvers.
* **Logo Badge:** logo mark (`assets/logo_mark.svg`), text, size, position and inlay depth.
* **Rubber Feet:** foot diameter, recess depth, kickstand pad.
* **Carry Handle:** height, depth, span.
* **Tilt & Kickstand:** screen angle, stand angle and size.
* **Rear Cover:** skin, riser and waffle ribs.
* **Mini PC - Firebat F1P:** PC size, VESA, side holes, I/O and DC windows, hump height, channel height.
* **Part Splitting:** split lines (keep pieces ≤ 220 mm).

To rebuild the assembly guide after a change, render each step with `-D asm_step=N` into `guide/stepN.png`, then run:
```bash
python guide/make_guide.py
```

To push re-exported STLs, guide, pictures and BOM into the Bambu project (plates and settings are kept):
```bash
python tools/update_3mf.py
```

## Limitations

* Monitor button, port and PC I/O positions were estimated from photos: measure your units before printing.
* The PC VESA thread (M3 or M4), its depth and the side-hole position along the PC edge are assumptions.
* The hump is sized for a low-power N100-class PC; PLA+ may soften with hotter hardware.

<a id="license--authors"></a>
## License

Maintained by **Camiu** ([@camiu01](https://github.com/camiu01)). Distributed under the [Creative Commons Attribution-ShareAlike 4.0 International (CC BY-SA 4.0)](LICENSE). Contributions and fit reports are welcome, see [CONTRIBUTING.md](CONTRIBUTING.md).
