# Changelog

All notable changes to this project are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## [Unreleased]

## [0.1.0] - 2026-12-03

First public pre-release. **Untested:** no complete unit printed and assembled yet.

### Added

- Community files: CONTRIBUTING, CODE_OF_CONDUCT, SECURITY, bug / feature / fitment issue templates.
- Parametric OpenSCAD enclosure: retro bezel, stepped rear cover, VESA plate, rear hump, kickstand and cable channel.
- Customizer tabs, bed-oriented STL exports and a Bambu Studio project with 10 named plates.
- Assembly guide PDF, BOM and preview renders.

- Anti-lift discs (mouse ears, `ears` toggle) on the bezel quarter corners and an 8 mm brim in the Bambu project.
- Quick test parts (`test_coupon`, `test_bezel`), rubber-foot recesses, kickstand foot pad, DC zip-tie anchor, carry handle and inlaid logo badge.

### Changed

- Hump right side opens on the whole PC rear panel, so the exhaust vents and rear ports stay free.
- Hump side windows open down to the plate: no 120 mm bridges, prints without supports; side tabs removed.

- Cable channel and kickstand hinge now use screws and heat-set inserts instead of glue and a threaded rod.
- Front key and LED removed; right-side monitor controls share a single cutout.

### Fixed

- Quarter split now cuts on the seam lines instead of the origin.
- `cover_q0` prints flat: the cable channel is a separate part.

[Unreleased]: https://github.com/camiu01/DESKFRAME-84/compare/v0.1.0...HEAD
[0.1.0]: https://github.com/camiu01/DESKFRAME-84/releases/tag/v0.1.0
