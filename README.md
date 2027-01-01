# Dr. Sladic — "Official Second Opinion to Dr. Google" Apothecary Scale (v45.7 — 100% Pure-PLA Edition)

> **v45.7 100% Pure-PLA Bambu Lab X2D Edge-Safe 4-Plate & Individually Editable `.3mf` Edition:**
> Re-engineered from the ground up for **100% PLA** (Basic, Matte & Silk PLA): requires only **`2× 696ZZ` (`6 × 15 × 5 mm`)** bearings + **`3× 4 × 14 mm`** stainless dowels (**0 screws, 0 inserts, 0 glue, 0 AMS swaps on Plates 1–2**, all 8 inlays **`>= 2.00 mm`** deep). Includes a **0.41%-strain Horseshoe PLA Rear C-Clip**, **26 mm 0.34%-strain Zero-Creep PLA Ballast Latch**, **Ø4.12 mm / Ø15.15 mm steel-in-PLA press fits**, **`0.16 mm` Plate 4 PLA-on-PLA support Z-gap** (prevents welding!), **vented `< 40 °C` chamber** guidance, and **5 auto-merged `.3mf` plates** (`build_bambu_3mf.py`) where **every object is independently movable and editable**!

---

## v45.7 Hardware BOM & Pre-Flight PLA Jig

| Item (v45.7 Pure-PLA Default) | Specification | Qty | Purpose |
| :--- | :--- | :---: | :--- |
| **Center Pivot Bearings** | **696ZZ** (`6 × 15 × 5 mm` double-shielded) | **2** | Press-fit square into `Ø15.15 mm` chamfered PLA saddle ears using the Plate 0 `696ZZ` Press Puck |
| **Stainless Dowel Pins** | **4 × 14 mm** centerless-ground 304 SS *(immune to `13.0–14.5 mm` variance)* | **3** | `1×` center Double-D shaft core (`Ø4.12 mm` bore), `2×` tolerance-proof `Ø5.80 mm` beam-end axles |
| **Adhesive** | **None (`0` glue joints)** | **0** | Monolithic 2-color stand fuses Base + Trim + Bezel + Column + Saddle + Reinforced Finial in 1 print |
| **Optional Ballast / Cushions** | `1/2"` fender washers + `4× Ø16 mm` rubber feet + `2× Ø12 mm` felt dots | — | Inside 26 mm zero-creep PLA latch vault + bun-foot/landing recesses |
| **First Calibration Print** | `Plate0_Coupon_PressJig_PLA.3mf` (`fit_and_insert_test`) | **1** | 4 editable objects: PLA Coupon (`Ø15.15 / Ø4.12 mm`) + `696ZZ` Press Puck + Dowel Collar w/ **PLA C-Clip Snap Post** + Dovetail Gauge |

---

## 100% Pure-PLA Mechanical & Physical Engineering Changes (v45.7 vs. v44.1)

| Component / Parameter | v44.1 (PETG) | v45.7 (100% PLA) | Engineering Rationale |
| :--- | :---: | :---: | :--- |
| **Tool-Free Rear C-Clip** | Solid wall `OD 12.6 mm` (`4.22%` strain) | **Horseshoe Spring `OD 14.0 mm` (`0.41%` strain)** | Inner `Ø8.80 mm` hub + `1.00 mm` air gap + `1.60 mm` outer spring bow (`3.7×` Basic / `2.9×` Silk PLA SF) |
| **Ballast Lid Snap-Latch** | `20 mm × 2.0 mm` (`0.83%` strain) | **`26 mm × 1.60 mm` + `Ø2.8 mm` root relief (`0.34%` strain)** | `4.4×` Basic / `3.6×` Silk PLA SF; `0.85 mm` barb rests at `0.0 mm` deflection in `1.20 mm` pocket (**zero PLA creep**) |
| **`tolerance_mm` / Steel Press-Fits** | `0.22 mm` / `Ø4.08` / `Ø15.12 mm` | **`0.20 mm` / `Ø4.12` / `Ø15.15 mm` + `0.60 mm` chamfer** | Crisp PLA mating while preventing hardened steel pins & bearings from cracking rigid PLA bosses |
| **Beam Shoulder Boss / Lyre Bore** | `Ø5.60 / Ø6.15 mm` | **`Ø5.80 / Ø6.30 mm`** | `0.84 mm` solid PLA wall around `Ø4.12 mm` dowel bore + `+0.25 mm/side` silky free-spin play |
| **PLA Crush Ribs & Detents** | `0.22 / 0.36 / 0.65 / 0.42 mm` | **Parametric `+0.06 mm/side` (`0.26 / 0.28 / 0.50 / 0.52 mm` @ `0.20 mm` tol)** | Gentle PLA press-fit across `0.14–0.32 mm` tolerances w/ zero socket cracking & 45° ramped screen pips |
| **Asclepius Finial Staff** | `Ø3.6 → Ø2.6 mm` | **`Ø4.0 → Ø3.0 mm` (`Ø3.5 mm` tip)** | **+77% tip bending stiffness** for weaker Z-layer Silk Gold PLA |
| **Plate 4 Support Z-Gap (CRITICAL)** | `0.0 mm` (PLA on PETG) | **`0.16 mm` (`0.12 mm` layers, 2 interface layers)** | Prevents PLA supports from welding to the PLA Dr. Sladic statue & monitor chin! |
| **Pure-PLA Balance (`1.24 g/cm³`)** | `16.8 g` vs. `14.8 g` (`+2.0 g`) | **`16.4 g` vs. `14.5 g` (`+1.9 g` Right-Heavy)** | Dr. Sladic tips low (`+31.4°`); lifting shoots right pan up (`-14.5 g` to `-31.4°`) |

---

## Edge-Safe Pure-PLA Auto-Merged `.3mf` Plate Map (5 Pure-PLA Plates, 100% Editable!)

> **CRITICAL BAMBU X2D PLA THERMAL RULE:** Turn the X2D active chamber heater **OFF** (keep chamber vented **`< 35–40 °C`** — never `65 °C`!) to prevent PLA heat-creep clogs. Run bed at **`55 °C`** (Smooth PEI on Plate 3; **`55–60 °C`** Textured PEI on Plates 0–2 & 4).

| `.3mf` Plate File | Editable Objects | Footprint (`X × Y`) | Min Edge Margin (`256 mm`) | Main Nozzle (Direct + AMS 2 Pro) | Aux Nozzle (Bowden) | Pre-Configured Per-Object PLA Settings |
| :--- | :---: | :---: | :---: | :--- | :--- | :--- |
| **`Plate0_Coupon_PressJig_PLA.3mf`** | **4** | `116 × 103 mm` | `70.0 mm` | Mahogany/Dark PLA | — | Coupon (`Ø15.15 / Ø4.12 mm`) + `696ZZ` Press Puck + Dowel Collar (**w/ PLA C-Clip Snap Post**) + Dovetail Rail |
| **`Plate1_Stand_Lid_Feet_PLA.3mf`** | **6** | `200 × 186.5 mm` | **`28.0 mm`** *(Front `40 mm`)* | **Mahogany PLA** | **Silk/Antique Brass PLA** *(0 AMS swaps)* | Monolithic Stand **`4 mm` outer brim** (`8 mm` clear of Lid, `5.5 mm` clear of Bun Feet), `3` walls, `20%` gyroid; rear corners free for Prime Tower! |
| **`Plate2_Mechanics_Nested_PLA.3mf`** | **10** | `197 × 200.3 mm` | **`27.6 mm`** *(Dual-X `19.3 mm`)* | **Silk/Antique Brass PLA** | **Mahogany PLA** *(bottom `2 mm` only)* | Beam **`4 mm` outer brim** (`4` walls, `35%` gyroid), Lyres (`4` walls, `35%` gyroid), Pans (`Octagram Spiral`, **ironing OFF** for Silk sheen), Center Shaft (`5 mm` brim, `4` walls, `100%` infill), Horseshoe C-Clip (`4` walls, `100%` infill) — all nested inside Hollow-Lyre arches (`12–18 mm` clear!) |
| **`Plate3_SmoothPEI_Graphics_PLA.3mf`** | **3** | `133.1 × 67.3 mm` | **`61.5 mm`** | Ivory, Gold, Red, Amber, Green PLA | **Mahogany / Navy PLA** | **Smooth PEI face-down** (`>= 2.00 mm` inlays, `0.20 mm` or `0.2 mm` nozzle): Front Plaque + 5-Body LCD + Chronometer Dial |
| **`Plate4_Payloads_PLA.3mf`** | **3** | `121.4 × 96.1 mm` | **`64.6 mm`** | Mahogany, Bisque Ivory, Brass, Slate PLA | *(Same PLA or Bambu Support for PLA)* | `0.12 mm` Fine: Dr. Sladic + Plinth **`100%` rectilinear** (`~16.4 g`, Tree Auto Build-Plate Supports **`0.16 mm` Z-gap**) + **Support-Free Left Workstation Desk** & **Flat-Back Monitor Frame** (`10%` Lightning, `2` walls, **`0` supports**!) |

**Unified AMS 2 Pro Extruder Slots Across All 5 Pure-PLA Plates:** `Slot 1` = Mahogany/Dark Navy · `Slot 2` = Brass/Silk Gold · `Slot 3` = Ivory/White Marble · `Slot 4` = Slate · `Slots 5/6/7` = Red/Amber/Green *(Plates 1 & 2 stay strictly on Slots 1–2 for 0 AMS swaps; all `100%` infill objects explicitly set `rectilinear`, Plate 3 enables `arachne` + `detect_thin_wall`, and Plate 0 Coupon matches Stand `wall_loops = 3`).*

---

## All 8 Verified `>= 2.00 mm` Deep Inlays

| Inlay Component | Inlay Depth | Total Part Thickness | Solid Backing & Clearance |
| :--- | :---: | :---: | :--- |
| **Front Base Plaque** | **`2.00 mm`** | `3.20 mm` | `1.20 mm` (6 layers) solid backing |
| **5-Body Monitor LCD** | **`2.00 mm`** | `3.00 mm` | `1.00 mm` (5 layers) solid backing (`2.95 mm` monitor rear wall past louvers) |
| **Chronometer Arc Dial** | **`2.00 mm`** | `2.80 mm` | `0.80 mm` (4 layers) solid backing (`+3.30 mm` clear behind pointer needle) |
| **Base Tier 3 Deck Stringing** | **`2.00 mm`** | `2.00 mm` flush | `> 4.20 mm` solid mahogany above `Z = 25.8 mm` vault |
| **Base Tier 1/2 Gold Pinstripe** | **`2.00 × 2.00 mm`** | `2.00 mm` radial × `2.00 mm` tall | Embedded cleanly at `Z = 5.0..7.0 mm` inside Tier 2 (`2.00 mm` mahogany above) |
| **Pivot Cap Cabochons** | **`2.00 mm`** | `6.60 mm` ctr / `8.40 mm` ends | Exact `1.00 mm` solid brass web behind every cabochon |
| **Left Pan Marble Coaster** | **`2.00 mm`** | `2.00 mm` | `4.60 mm` pan boss projects `+2.60 mm` cleanly above coaster into `4.95 mm` socket |
| **Optional Plinth Name Tile** | **`2.00 mm`** | `2.80 mm` | `0.80 mm` backing inside `3.80 mm` bezel (`0.95 mm` bezel rear wall) |

---

## Quick Start: 1-Click STL Export + Auto-Merged Pure-PLA `.3mf` Plates

1. Install **OpenSCAD Nightly** from [OpenSCAD Development Snapshots](https://openscad.org/downloads.html#snapshots) to `C:\Program Files\OpenSCAD (Nightly)\` (auto-enables `--backend=Manifold`).
2. Double-click **`EXPORT_STLS_WINDOWS.bat`** (or run `.\EXPORT_STLS_WINDOWS.bat` in PowerShell) — **zero-arg auto-mode** automatically selects `dr_sladic_scale_v45_7_custom.scad` (or newest `.scad`), runs the Windows-native 170-check `audit_scale_kit.py`, renders the **33 Pure-PLA STLs + 5 Auto-Merged .3mf Plates** (`5 / 5` Pure-PLA `.3mf` plates)! *(Pass `--menu` for the interactive menu, `--plate0` for rapid Plate 0 re-tests, `--3mf-only` to repack without OpenSCAD, `--no-audit` to skip audit, or `--clean` to prune stale exports.)*
3. Open **`Bambu_X2D_3MF_Plates\Plate0_Coupon_PressJig_PLA.3mf`** through **`Plate4_Payloads_PLA.3mf`** in **Bambu Studio** — zero global machine/AMS overrides mean zero filament-grouping errors; map your AMS 2 Pro PLA slots, keep the X2D chamber vented (`< 40 °C`), and slice!

---

## 5-Step Zero-Glue Assembly Guide (100% Pure-PLA)

1. **Finish the Monolithic Stand (Plate 1 + Plate 3):** Pack `1/2"` washers into the base vault if desired, hook the ballast lid's `45°` left tongue under the base bevel, and click the **26 mm zero-creep PLA flex-latch** shut. Press in the `4×` brass bun feet (+ stick-on `Ø16 mm` rubber pads & `Ø12 mm` felt landing cushions). Snap the Smooth-PEI Front Plaque into the fused front gold bezel and snap the Smooth-PEI Chronometer Arc Dial into the front saddle pocket.
2. **Seat Bearings & Center Fulcrum (`2× 696ZZ` + `1× 4 × 14 mm` Dowel):** Use the **Plate 0 Press Puck** to press both `696ZZ` bearings dead-square into the `Ø15.15 mm` chamfered PLA ears against the `0.70 mm` inner lips. Push `1× 4 × 14 mm` dowel into the front bore (`Ø4.12 mm`) of the `Ø5.95 mm` Double-D shaft until the internal stop, lower the arched beam into the `9.4 mm` slot, slide the shaft through, press on the fused-cabochon pointer cap, and **click the PLA Horseshoe Spring C-Clip** into the rear shaft groove.
3. **Attach Free-Spin Lyres (`2× 4 × 14 mm` Dowels, Immune to `13.0–14.5 mm` Pins):** Press `2× 4 × 14 mm` dowels into the beam's integral `Ø5.80 × 5.40 mm` shoulder bosses, slip both lyres (`Ø6.30 mm` bores) onto the bosses, and press on the fused-cabochon end caps until they bottom cleanly on the boss shoulders (`+0.50 mm` guaranteed play).
4. **Slide-Lock Both Octagonal Pans (`45°` Dovetail, 0 Dowels):** Slide each octagonal pan from rear to front onto its lyre pad's `45°` dovetail rail until the softened PLA center detent clicks against the blind front stop.
5. **Drop In Both Payloads & Fine-Tune Balance (Plate 3 + Plate 4):** Press the flat-printed Slate Monitor Frame into the beveled neck socket on the support-free Left Workstation Desk (`+0.06 mm/side` tool-free fit), snap the 5-body Smooth-PEI LCD screen into the monitor bezel, and drop the workstation onto the left pan; drop Dr. Sladic + her tapered mahogany plinth onto the right pan. *(Fine-tune balance post-print using the hidden twin `Ø12.2 × 4.2 mm` micro-trim pockets underneath the left desk if mixing Basic & Matte PLA.)*

---

## Troubleshooting FAQ
* **WebGL Z-Slicer inside saddle:** The browser preview draws the saddle without boolean cuts; inspect actual hollow `Ø15.15 mm` `696ZZ` pockets by opening `Plate1_Stand_Lid_Feet_PLA.3mf` in Bambu Studio or dragging `part_monolith_stand_gold.stl` into the configurator's Multi-STL Inspector.
* **Never overwrite `.bat` mid-run:** Close any active `EXPORT_STLS_WINDOWS.bat` window before overwriting it (`cmd.exe` tracks script execution by byte offset).
* **Silk Gold PLA Top-Surface Luster:** Ironing is explicitly disabled on Plate 2 pans (`no ironing`) so Silk Gold PLA keeps its crisp `Octagram Spiral` metallic sheen; slow top-surface speed to `40–50 mm/s` for mirror-like reflections.

---

## What's New in v45.7 r19 (Textured-PEI Unified All-Plate Layout, Larger 0.40 mm Fonts & Crisp-Text Plate 3 Slicer Overrides)
* **Unified Textured PEI Across All 5 Plates:** Updated `build_bambu_3mf.py` so every plate in `All_Plates_X2D_PLA.3mf` (including Plate 3 / Plate 04 Graphics) uses `bed_type = "textured_plate"` — zero build-plate swaps required.
* **Larger `0.40 mm`-Nozzle Crisp Lettering & Fixed Monitor Geometry (`dr_sladic_scale_v45_7.scad` + HTML Configurator):**
  * **Front Base Plaque:** Enlarged Line 1 (`5.00 -> 5.35 mm`) and Line 2 (`3.75 -> 4.35 mm`, `+16%` thicker strokes, `spacing = 1.03`), equalizing both lines at `~109 mm` wide with `0.83 mm` vertical breathing room.
  * **Monitor LCD Screen:** Expanded URL omnibox inner height (`3.40 -> 4.50 mm`) to eliminate text-frame contact and bumped `"DR. GOOGLE"` to `3.85 mm` (`0.41 mm` white halo top/bottom); widened the red notification pill (`9.7 x 5.0 mm`) with `3.90 mm` `"14"`; bumped `"14 OPEN"` to `5.70 mm`; and fixed `"BROWSER TABS"` width (`4.35 mm`, `spacing = 1.02`) so it stays `+2.0 mm` clear of both the left bezel and scrollbar.
  * **Plinth Name Tile:** Enlarged `"Dr. Sladic"` (`4.60 -> 4.85 mm`).
* **Baked Plate 3 Crisp-Text Slicer Overrides:** All 3 Plate 3 graphics objects now carry `layer_height = 0.16`, `wall_generator = arachne`, `detect_thin_wall = 1`, `min_bead_width = 75%`, `min_feature_size = 15%`, `only_one_wall_first_layer = 1`, `outer_wall_line_width = 0.36`, `line_width = 0.38`, `outer_wall_speed = 50`, and `elefant_foot_compensation = 0.05` (while Plate 0 Coupon keeps `0.15 mm` elephant-foot comp for bearing/dowel press-fit calibration).

---

## What's New in v45.7 r18 (Bambu Studio 2.8.2+ `check_project_config` Fix & Bulletproof Batch Exit/Transcript Logging)
* **Fixed `The 3mf file has invalid config, load geometry data only` in Bambu Studio 2.8.2+:** Removed the partial 2-entry `nozzle_diameter` / `extruder_colour` arrays from `All_Plates_X2D_PLA.3mf`'s `Metadata/project_settings.config` (which tripped `Plater::check_project_config()` when `extruder_type` wasn't paired) and added `_detect_x2d_filament_preset()` defaulting to `Bambu PLA Basic @BBL X2D 0.4 nozzle`, so Bambu Studio cleanly inherits your installed X2D dual-nozzle hardware, keeps the `256x256x256 mm` bed, and separates all 5 plates onto the `307.2 mm` / `-307.2 mm` grid with zero errors.
* **Eliminated End-of-Batch Crash & Silent Close (`EXPORT_STLS_WINDOWS.bat`):** Removed all 3 literal `^` carets inside quoted strings (restoring `200 / 200 PASS`), flattened the final `[SUCCESS]` block (eliminating compound `else if` parse risk), added `EXPORT_LAST_RUN.log` phase logging + `build_bambu_3mf.py` error capture into `EXPORT_LAST_ERROR.log`, made `:FATAL_EXIT` pause unconditionally (unless `--no-pause` is passed), and enabled custom `.scad` auto-detection during `--3mf-only`.

---

## What's New in v45.7 r17 (True Bambu Studio Multi-Plate X2D Fix, Live Fit Verification & Non-Crashing Batch Logger)
* **Fixed `All_Plates_X2D_PLA.3mf` Bed Size, Multi-Plate Separation & Infill Enums:** Added complete `Bambu Lab X2D 0.4 nozzle` machine/process/filament settings (`printable_area = 256x256`, `printable_height = 256`, 12-slot `Bambu PLA Basic @BBL X2D`) so Bambu Studio never falls back to a generic `200x200` bed; placed Plates 1–5 on Bambu Studio's exact `307.2 mm` 3-column grid (`+307.2 mm` X, `-307.2 mm` Row-2 Y) with `printable="1"` and globally unique `identify_id`; switched `<plate>` bed keys to `bed_type="textured_plate"` / `"hot_plate"`; and switched infill pattern enums to Bambu Studio's native lowercase keys (`"zig-zag"` for Rectilinear, `"gyroid"`, `"lightning"`) for zero import popups.
* **Live X2D Plate-Fit & Dual-Nozzle Verification:** `build_bambu_3mf.py` now checks and prints exact Left/Right/Front/Back/Z margins (`[FIT OK]`) against the X2D `256x256x256 mm` plate and `235.5 mm` dual-nozzle zone.
* **Zero-Silent-Crash Batch Exporter (`EXPORT_STLS_WINDOWS.bat`):** Pre-flight audits are strictly non-fatal in export mode, and every fatal error routes through `:FATAL_EXIT` to print the exact failure reason, save it to `EXPORT_LAST_ERROR.log`, and hold the Explorer window open with `pause`.

---

## What's New in v45.7 r16 (Non-Fatal Batch Audit & P065/P068/P162 Enum Alignment)
* **Removed Batch Audit Abort:** `EXPORT_STLS_WINDOWS.bat` now warns and continues instead of exiting when `audit_scale_kit.py` returns non-zero.
* **Audit Enum Alignment:** Updated `P065`, `P068`, and `P162` checks in `audit_scale_kit.py` to match capitalized Bambu Studio infill enums (`Rectilinear`).

---

## What's New in v45.7 r15 (Multi-Plate Namespace & Spatial Bed Separation Fix)
* **Fixed XML Namespace & Plate Separation in `All_Plates_X2D_PLA.3mf`:** Declared `xmlns:BambuStudio` on `<model>` in `build_all_plates_3mf()` and offset each plate's `<item>` coordinates onto its own plate grid slot so Bambu Studio imports all 5 plates cleanly.

---

## What's New in v45.7 r14 (Non-Fatal Pre-Flight Audit in Batch Exporter)
* **Audit Failures No Longer Crash `EXPORT_STLS_WINDOWS.bat`:** Made the pre-flight `audit_scale_kit.py` check log a `[WARN]` and continue exporting STLs and `.3mf` plates instead of exiting the batch window.

---

## What's New in v45.7 r13 (Combined 5-Plate Import Boundary & Plate-Assignment Fix)
* **Fixed Multi-Plate Overlap & Boundary Warning:** Updated `build_all_plates_3mf()` to declare `xmlns:BambuStudio`, tag each `<item>` with `BambuStudio:plater_id`, and set `printable="0"` on plates 2–5 during import so Bambu Studio does not dump all 5 plates onto Plate 1 or trigger boundary/height warnings.

---

## What's New in v45.7 r12 (Bambu Studio Infill Pattern Enum Fix)
* **Fixed `rectilinear` → `Rectilinear` Replacement Warning:** Updated `sparse_infill_pattern` metadata values in `build_bambu_3mf.py` to Bambu Studio's capitalized enum casing (`Rectilinear`, `Lightning`, `Gyroid`) so `All_Plates_X2D_PLA.3mf` loads with zero replacement dialogs.

---

## What's New in v45.7 r11 (Bambu Studio Name Sanitizer & 12-Slot X2D Project Filament Alignment)
* **Fixed Bambu Studio Invalid-Name Error:** Added `_safe_plater_name()` in `build_bambu_3mf.py` so `<plate>` names never contain characters rejected by Bambu Studio (`<>:"/\|?*(),&`), and aligned `Metadata/project_settings.config` filament arrays to 12 slots for X2D multi-AMS compatibility.

---

## What's New in v45.7 r10 (Combined 5-Plate `All_Plates_X2D_PLA.3mf` Project w/ Full Pure-PLA Settings)
* **1-Click All-in-One 5-Plate Bambu Studio Project (`All_Plates_X2D_PLA.3mf`):** `build_bambu_3mf.py` (called automatically by `EXPORT_STLS_WINDOWS.bat`) now generates a combined 5-plate native Bambu Studio project (`All_Plates_X2D_PLA.3mf`) alongside the 5 individual plate `.3mf` files. Includes `Application=BambuStudio-02.00.00.00`, all 5 `<plate>` entries (`Textured PEI` on Plates 0–2 & 4, `Smooth PEI` on Plate 3), `layer_height = 0.12` on Plate 4 objects, every per-object infill/brim/Arachne/support override, and a strictly balanced 7-slot `Metadata/project_settings.config` (chamber heater OFF, `55 °C` bed, `220 °C` PLA).

---

## What's New in v45.7 r9 (100% Pure-PLA Hardware Edition — All Threaded-Fastener Options Removed)
* **Zero Obsolete Hardware Across Every File:** Removed all deprecated screw, nut, threaded-rod, insert, miniature bearing, and fastener-cover options from `dr_sladic_scale_v45_7.scad` (`100` declared views, `99` unique printable STLs), `dr_sladic_scale_v45_7.json`, `Dr_Sladic_Scale_Configurator.html` (re-synced `EMBEDDED_SCAD_GZ_B64`), `EXPORT_STLS_WINDOWS.bat`, `export_stls.sh`, `README.md`, and `EXPORT_STLS_WINDOWS_README.md`.
* **Upgraded Plate 0 Calibration Coupon:** Replaced the old threaded-fastener gauges on `part_coupon_block_only.stl` with a **3-Step `4 × 14 mm` Stainless Dowel Press-Fit Gauge** (`4.08 / 4.12 / 4.16 mm`) and a **`Ø6.30 mm` Chamfered Lyre Free-Spin Bore Gauge**—matching the exact **`2× 696ZZ` + `3× 4 × 14 mm` dowel** BOM.

---

## What's New in v45.7 r8 (Option A Support-Free Plate 4 Split Monitor & Slicer Usability Polish)
* **Plate 4 Option (A) — 100% Support-Free Left Desk & Flat-Back Monitor (`dr_sladic_scale_v45_7.scad` & `build_bambu_3mf.py`):** Split `Plate4_Payloads_PLA.3mf` into **3 editable objects** (`>= 64.6 mm` edge margins, `13.3–19.0 mm` inter-object gaps): `Dr_Sladic_Statue_and_Plinth` (`100%` rectilinear, Tree Auto Build-Plate Supports @ `0.16 mm` Z-gap), `Left_Workstation_Desk` (`10%` Lightning, `2` walls, **`enable_support = 0`**), and `Monitor_Frame_Flat` (`part_left_workstation_slate.stl` printed **dead-flat on its back** at `Z = 0.00..6.80 mm`, **`enable_support = 0`**, `arachne` + `detect_thin_wall` for crisp webcam/louvers). Added `0.45 mm` 45° lead-in bevels on both the desk socket mouth and bed-flush monitor neck tip for effortless tool-free `+0.06 mm/side` assembly—and above `Z = 15.8 mm`, only Ivory PLA prints, slashing Plate 4 AMS swaps.
* **Slicer Printability & Configurator Usability Polish:** Added `elefant_foot_compensation = 0.15 mm` to Plate 0's `Calibration_Coupon` (keeps the `Z = 0` female pan dovetail channel free of first-layer squish) and all 3 Plate 3 Smooth-PEI graphic objects (keeps face-down text razor-sharp), added `top_surface_speed = 45 mm/s` to Plate 2's Silk Gold `Octagram Spiral` pans, updated the WebGL Configurator `x2d_plate4` 3D preview to show the split flat monitor layout, and streamlined the WebGL Configurator strictly around Pure-PLA `696ZZ` + `4×14 mm` dowel hardware.

---

## What's New in v45.7 r7 (Pass-2 OpenSCAD Toggle, Multi-Body & Vertical-Overhang Audit)
* **Toggle-Safe Multi-Body & Overhang Fixes (`dr_sladic_scale_v45_7.scad`):** Gated the deep `2.25 × 2.20 mm` Tier 1/2 pinstripe trench in `base_plinth()` on `add_base_pinstripe` (leaving a clean `0.60 mm` shadow reveal when disabled instead of an unsupported 90° moat), gated plaque/tile border exports strictly on `add_plaque_borders` (eliminating overlapping dual-extruder border meshes when borders are turned off), and gated `left_workstation_multibody()` white coaster & slate monitor bodies on `add_left_marble_coaster` and `browser_style == "computer_monitor"` (preventing desk/coaster overlap and stray monitor exports).
* **Vertical Side-Escutcheon `<= 45°` Profile, Parametric Bezel Ribs & Preview Polish:** Widened the outer bevel of `side_escutcheon_local()` (`[12.0, 0.45], [10.6, 1.10], [9.4, 1.4]`) so vertically fused Plate 1 escutcheons stay at `44.0° <= 45°` (down from `57.4°`), upgraded `dr_plinth_gold_bezel_core()` dovetail ribs to parametric `d = 2 * (tolerance_mm + 0.06)` (`+0.06 mm/side`), added `convexity=6` to `scr_inlay_extrude()` and `dr_plinth_name_tile_local()`, updated stale `PETG` and `0.60 mm` inlay comments, locked fixes with Asserts `#110–#111`, and synced `OPTIONAL_STLS` / `OPTIONAL_VIEWS` across `build_bambu_3mf.py`, `EXPORT_STLS_WINDOWS.bat`, `export_stls.sh`, and `EMBEDDED_SCAD_GZ_B64`.

---

## What's New in v45.7 r6 (Deep OpenSCAD Geometry & Printability Audit)
* **Rear C-Clip Jaw Bridge Integrity (`center_696zz_rear_cclip_local`):** Raised the upper air-gap mask cube from `z = -1.0` (which stopped at `Z = +1.50 mm` and sliced a `0.50 mm` notch across both upper jaw bridges) to `z = +1.30`, preserving 100% of the full `2.00 mm` hinge bridge thickness.
* **Bed-Flush Plate 2 Pan Dovetail Rail & Wall-Parallel Detents (`lyre_hanger_local`, `octagonal_pan_local`, `dovetail_test_rail_single`):** Shifted the male 45° pan dovetail rail flush to `Z_bed = 0.00 mm` on `lyre_single_printable()` (eliminating the `0.70 mm` mid-air 90° overhang), synced the pan's blind front stop to `Y_pan = -5.80 mm` so the pan remains dead-centered, and tilted both click-detent cylinders `45°` parallel to the dovetail flanks so they stay uniformly rooted (`+0.11` to `+0.24 mm` embed across `tolerance_mm = 0.14–0.32 mm`) with zero floating overhang.
* **Parametric Dial Pips, `<= 45°` Overhangs & F5 Preview `convexity`:** Upgraded Chronometer Arc Dial crush pips to parametric `d = tolerance_mm + 0.12` (`+0.06 mm/side`), tightened the ballast latch pocket roof (`48.2° → 44.0°`), snap barb (`46.1° → 43.8°`), `faceted_urn` cap flare (`90° → 45.0°`), and Plate 0 upright C-clip test post flange (`90° → 45.0°` bevel above the `2.45 mm` groove), added `convexity = 6` across `rotate_extrude()` and text inlays, locked all fixes with 4 new SCAD `assert()` guards (109 total), and re-synced `EMBEDDED_SCAD_GZ_B64` in the HTML Configurator.

---

## What's New in v45.7 r5 (WebGL Configurator UI Recursive Hardening)
* **True X2D 4-Plate Pure-PLA 3D Previews & Safe-Zone Overlay (`Dr_Sladic_Scale_Configurator.html`):** Added native `x2d_plate1`–`x2d_plate4` layouts to **3D View Layout** alongside single-color 6-plate previews, added the dashed cyan `235.5 mm` X2D dual-nozzle safe-zone overlay on the PEI bed texture, added the live **Unified AMS 2 Pro Slots (1–7)** legend synced to the active PLA swatch, and added a real-time **Plate 0 Crush-Rib & Tolerance Guide** (`rib_proud = tol + 0.06 mm`) under the **Mating Tolerance** slider.
* **Offline Reliability, Parser & UX Hardening:** Added `.catch()` prompt fallback on `Copy Share Link` for local `file://` opens, hardened `parseSTLBuffer()` for padded binary STLs, uppercase ASCII `VERTEX` tokens, and `NaN`/`Infinity` rejection, matched `defaultStlHex()` to v45.7 Pure-PLA parts & active swatches, fixed `btnResetCfg` to fully reset Caliper/Snapshot/Shading controls, fixed overlapping `toast()` timers, clamped `#tiltDeg` on **Short ±12° Stop**, guarded `4K PNG` and `360° WebM` exports against GPU/codec errors, added `Escape` dismissal and a **Hide Panel (`H`)** full-viewport toggle, restored mobile accessibility zoom, and removed the final lowercase `petgG` JS identifier.

---

## What's New in v45.7 r4 (40-Pass Exporter/3MF Hardening & Zero-Arg Auto-Workflow)
* **1-Click Zero-Arg Auto-Workflow (`EXPORT_STLS_WINDOWS.bat` & `export_stls.sh`):** Running with no parameters now auto-selects `dr_sladic_scale_v45_7_custom.scad` (or newest `.scad`, pipe-free `.orig.scad` skip), runs the Windows-native 170-check `audit_scale_kit.py` pre-flight, renders all 33 Pure-PLA STLs, and packs all `5 / 5` Pure-PLA `.3mf` plates. Added `--plate0`–`--plate4`, `--3mf-only`, `--audit`, `--audit-only`, `--no-audit`, `--skip-custom`, `--clean`, CWD-independent `.scad` resolution, `py -3`-first probe, statue pre-flight guard, per-part `_fail_<mode>.log` retention, Explorer drag-and-drop pause, `--all` staged STL reuse, and `[SKIP-OPT]` handling for disabled optional sub-parts.
* **Unified AMS Slots & Hardened `.3mf` Packer (`build_bambu_3mf.py`):** Standardized Extruder Slots `1–7` across all plates (with console `[AMS MAP]` legend), added explicit `rectilinear` infill on all `100%`-infill objects, enabled `arachne` + `detect_thin_wall` on Plate 3 Smooth-PEI graphics, matched Plate 0 Coupon to `3` walls, embedded native Bambu Studio `<plate>` names, hardened binary/ASCII STL parsing (trailing-padding safe, case-insensitive ASCII, rejects `NaN`/`Inf`, normalizes `-0.0`), enforced strict non-zero exit codes on missing expected plates, and pinned deterministic ZIP timestamps.

---

## What's New in v45.7 (Pass-9 Windows Store Stub Guard & Final Studio/Doc Polish)
* **Windows 10/11 Microsoft Store `python.exe` Stub Guard (`EXPORT_STLS_WINDOWS.bat`):** Replaced `where python` / `where py` with live interpreter probes (`python -c "import sys"` and `py -3 -c "import sys"`), preventing the Windows Store alias stub from hijacking `.3mf` packing with exit code `9009`.
* **README & WebGL Studio Parity Polish:** Updated the top Pure-PLA summary table's crush-rib row to reflect the Pass-6 parametric `+0.06 mm/side` values (`0.26 / 0.28 / 0.50 / 0.52 mm` @ `0.20 mm` tol), updated the downloaded `.scad` banner command from `--plates-only` to `--x2d-4plate`, and synced WebGL `ballastCover` (`2.6 mm`) and `centerShaft6` (`27.8 mm`) preview dimensions.

---

## What's New in v45.6 (Full-Package Recursive Audit — Windows CMD, 3MF Error Handling & Studio Parity)
* **Fixed 5 Unescaped `&` Command-Split Bugs in `EXPORT_STLS_WINDOWS.bat`:** Escaped every literal `&` (`^&`) in `--help`, the interactive menu, and the `export_manifest.txt` header so Windows `cmd.exe` never splits `echo` commands or truncates the manifest.
* **Windows `py -3` Fallback, Strict `.3mf` Exit-Code Checking & Accurate Pure-PLA `--dry-run`:** Added automatic `py -3` detection alongside `python` in `EXPORT_STLS_WINDOWS.bat`, enforced non-zero exit on `build_bambu_3mf.py` failure in both `.bat` and `export_stls.sh`, and gated `--dry-run` Plate 5 TPU output accurately on `--all`.
* **WebGL Configurator Tilt-Display & `PART_BOM` Parity:** Fixed `metricsGrid` and the `fasteningMode` change handler in `Dr_Sladic_Scale_Configurator.html` to report `±31.4°` in default `dovetail_lock` mode (`±29.0°` only in `dowel_pin` mode), and updated all click-to-inspect `PART_BOM` tooltips to match v45.6 Pure-PLA 4-Plate geometry (`2.00 mm` inlays, `6.60 / 8.40 mm` caps, `27.8 mm` shaft, `Ø6.30 mm` lyre bore, `45°` dovetail pans).

---

## What's New in v45.5 (Pass-7 Alternate-Mode Hardening & 16/16 Support-Free Lathe Audit)
* **`zero_hardware` Axle Pins & `statue_mount_mode = "dowels"` Press-Fits Fixed:** Rotated `zero_hardware` printed pin crush ribs from `[0, 180]` (where the `Z = 0` bed shave cut off the bottom rib) to horizontal flanks `[90, 270]` with parametric `d = 0.16 + tolerance_mm` (`+0.06 mm/side`, `2.6 mm` end-cleared for snap collars), and upgraded `statue_dowel_pins_printable()` to `dp_core = peg_d_safe + 2*tolerance_mm - 0.16` + `Ø0.28 mm` ribs (`+0.06 mm/side`, locked by Assert #105).
* **Fixed-Mode `eff_tilt_deg` Sync, `16 / 16` Support-Free Lathe Profiles (`≤ 45.0°`) & Parametric Classic Windows:** Synced all 5 fixed-mode beam keyways and the pointer needle to `eff_tilt_deg` (preventing base touchdown in `fixed + dowel_pin` mode), reduced the optional apothecary weight knob flare (`50.2° → 40.3°`) and side escutcheon inner rim (`56.3° → 45.0°`) so all 16 `rotate_extrude()` profiles are strictly `≤ 45.0°`, and parameterized `classic_stack` browser window ribs to `2 * (tolerance_mm + 0.06)`.

---

## What's New in v45.4 (Pass-6 Parametric Press-Fit & Snap-Retention Audit)
* **Front & Rear Plaque Tenons Now Parametric (`+0.06 mm/side` Across All Tolerances):** Upgraded `crush_rib_peg()` and all plaque/coupon/pan-peg calls from fixed `rib_proud = 0.16` (which left a `-0.04 mm` air gap at `tolerance_mm = 0.20`) to `rib_proud = tolerance_mm + 0.06` (`0.26 mm` at `0.20 mm` clearance → exact `+0.06 mm/side` gentle tool-free PLA press-fit across `0.14–0.32 mm`, locked by Assert #102).
* **Support-Free 45° Ramped Monitor LCD Snap Pips (`Plate 3 → Plate 4`):** Replaced the mid-air non-engaging `Ø0.34 mm` screen pips (`-0.03 mm` gap) with 45° self-supporting ramped parametric pips (`pip_d = 2 * (tolerance_mm + 0.06)` = `Ø0.52 mm` → `+0.06 mm/side` snap fit), positioned strictly inside the solid white backing (`Z_bed = 2.00..2.90 mm`) with zero overhang and zero contact with the front dark chrome inlay.
* **Optional Plinth Bezel Pocket (`2.80 mm` Flush), Modular Landing Pad/Monitor Neck Press-Fits & Preview Sync:** Deepened `dr_plinth_gold_bezel_core()` and the Plate 0 mini bezel pocket from `1.60 mm` → `p_tile_t` (`2.80 mm`, leaving `1.00 mm` solid gold rear lip, locked by Assert #103) with parametric `+0.06 mm/side` tile ribs; upgraded standalone modular `landing_pad_local()` (`lp_plug_d = 16.24 mm` + `Ø0.28 mm` ribs) and `computer_monitor_frame_local()` neck ribs (`2 * (1.5 * tolerance_mm + 0.06)`) to exact `+0.06 mm/side` press-fits; synced `assembled_preview()` beam rotation to `eff_tilt_deg`.

---

## What's New in v45.3 (Pass-5 Deep Physical & Multi-Body Fit Audit)
* **Plate 4 Left Workstation Micro-Trim Pockets Unsealed & Gold Ring Overhang Eliminated:** Carved matching `Ø12.2 mm` through-bores at `X = ±21.5 mm` in `left_pan_marble_coaster_local()` (`3.8 mm` outer wall, `2.2 mm` inner wall) so both M6-washer balance pockets remain accessible from beneath the fused workstation; trimmed `left_workstation_gold_ring_geo()` outer width from `63.5 mm` → `62.5 mm` (bottom flat `61.8 mm` inside `62.4 mm` coaster top flat with `ch_z = 0.20 mm` → zero 90° overhang, `3.0 mm` radial gold wall; locked by Assert #101).
* **Plate 1 Bun Feet Press-Fit Fixed & Front Plaque Bezel Perimeter Trench Sealed:** Upgraded `bun_foot_local()` shoulder from `Ø20.10 mm` → `Ø20.64 mm` (`foot_pad_d + 0.64`) with smooth `9.3°` inverted belly transition and `Ø0.28 mm` softened PLA crush ribs (`Ø20.92 mm` peak → `+0.06 mm/side` gentle tool-free press-fit into the `Ø20.80 mm` base sockets; locked by Assert #100); added a hollow perimeter-frame plug in `monolith_stand_only("navy")` and `base_multibody_part("navy")` sealing the `0.20 mm/side` outer bezel trench at `0.00 mm` flush while keeping the front plaque opening and tenon sockets 100% open.
* **Plate 0 Calibration Coupon 1:1 Parity:** Added the exact 1:1 female 45° pan dovetail slide channel (`10.4 → 13.9 mm × 1.75 mm`, `13.25 mm` blind depth at `X = +20, Y = -25..-11.75, Z = 0..1.75`) and `0.60 mm` 45° 696ZZ entry chamfer to both coupon modules, plus the parametric `+0.125 mm` PLA click detent to `dovetail_test_rail_single()`.

---

## What's New in v45.2 (Pass-4 Deep OpenSCAD & Multi-Body Recursive Audit)
* **Fused Monolithic Stand (`Plate 1`) & Left Workstation (`Plate 4`) Internal Air Gaps Eliminated:** Added solid internal bonding cores inside `monolith_stand_only("navy")` (fusing `base_plinth()` and `fluted_column()` into one unbroken manifold navy shell with exact `0.00 mm` flush gold collar/saddle interfaces), sealed the trapped internal crown bore under the fused finial in `monolith_stand_gold_geometry()`, and plugged the monitor neck socket inside `left_workstation_multibody("navy")` (eliminating a `0.10 mm` Z / `0.30 mm` XY floating air gap under the slate monitor on Plate 4).
* **Parametric Pan Dovetail Detent, Clean Ballast Latch CGAL Overlap & Flush Cabochon Bonds:** Made the pan dovetail click detent parametric (`±(5.0 + tolerance_mm + pan_dove_h*0.50 - 0.125)`, giving exact `+0.125 mm` PLA click engagement across the full `0.14–0.32 mm` tolerance range, locked by live Assert #99), overlapped the ballast latch release slot by `+0.20 mm` (`Y = 11.65`, `h = 2.70`) to eliminate a zero-width coplanar CGAL edge, matched dual-nozzle fused Plate 2 cabochons to `Ø5.25 mm` (`5.15 + tol*0.5`) for a `0.00 mm` flush bond, auto-clamped `eff_tilt_deg` to `±29.0°` in `dowel_pin` pan mode, normalized all 4 JSON presets to uniform OpenSCAD Customizer strings, and pruned dead variables.

---

## What's New in v45.1 (Pass-3 Recursive Audit — Critical Axial Clearance Fix)
* **Center Shaft C-Clip Groove Widened (`2.15 mm` → `2.45 mm`, `z = +10.40..+12.85 mm`):** Fixed a critical `-0.15 mm` axial interference where the `2.30 mm` PLA Horseshoe C-Clip (`2.00 mm` body + `0.30 mm` inner-race thrust shoulder) would have pinched inside the old `2.15 mm` groove and clipped the `Ø5.95 mm` shaft shoulder at `Y = +10.40..+10.65 mm`. Now starts flush at the rear `696ZZ` face (`+10.40 mm`), giving **`+0.15 mm`** axial play, `100%` (`5.00/5.00 mm`) rear bearing support, `3.40 mm` solid core before the groove, and a `1.35 mm` rear flange.
* **Plate 0 C-Clip Test Post & Combined Coupon Synced:** Matched the Plate 0 Dowel Collar's upright C-Clip test post to the exact `2.45 mm` groove + `1.35 mm` top flange (`4.80 mm` post), increased combined coupon-to-press-jig spacing from `2.0 mm` to `8.0 mm`, fixed the center shaft orientation in OpenSCAD `assembled_preview()` (`rotate([-90,0,0])`), and purged all remaining stale v44 dimension numbers from the HTML configurator.

---

## What's New in v45.0 (100% Pure-PLA Engineering Overhaul)
* **Brittle-PLA Flexure Redesigns:** Replaced the solid-wall rear C-clip (`4.22%` strain) with a **0.41%-strain Horseshoe Spring PLA C-Clip** (`OD 14.0 mm`, `1.00 mm` air gap, `1.60 mm` bow) and lengthened the ballast lid latch from `20 mm` to **`26 mm × 1.60 mm`** with a `Ø2.8 mm` rounded root relief circle (`0.34%` peak strain, `0.0 mm` resting creep).
* **Steel-in-PLA Press Fits & Softened Detents:** Tuned `tolerance_mm = 0.20 mm`, `dowel_press_d = 4.12 mm`, `b696_pocket_d = 15.15 mm` + `0.60 mm` 45° entry chamfers, `end_pin_od = 5.80 mm` / `end_lyre_bore_d = 6.30 mm`, softened crush ribs (`0.16 mm`) & dovetail/screen detents, and thickened the Silk-PLA Asclepius finial staff (`Ø4.0 → Ø3.0 mm`, `+77%` stiffness).
* **Pure-PLA Plate 4 Support Z-Gap (`0.16 mm`), Brims & `1.24 g/cm³` Balance:** Configured `0.16 mm` PLA-on-PLA support Z-gap in `Plate4_Payloads_PLA.3mf` (preventing support welding), added `4 mm` outer brims to Stand & Beam (verified clear of neighboring parts), updated balance physics to `1.24 g/cm³` (`16.4 g` vs. `14.5 g`), added a PLA C-Clip snap test post on Plate 0, and trimmed default export to **33 Pure-PLA STLs + 5 `.3mf` Plates** (keeping TPU optional in `--all`).

---

## What's New in v44.1 (Edge-Safe Plate Layouts & Individually Editable `.3mf` Plates)
* **Eliminated ALL Outer-Edge Print Risks:** Nested the `3×` fused pivot caps inside the Left Lyre hollow belly (`12.0–14.25 mm` clear) and the Double-D center shaft (with `5 mm` brim room) + rear C-clip inside the Right Lyre hollow belly (`17.96–19.40 mm` clear), shrinking Plate 2 from `238 mm` down to **`197.0 × 198.8 mm`** (`>= 28.6 mm` from front/rear edges — up from `9.0 mm`!). Shifted Plate 1 Stand/Lid/4 Bun Feet inside `200 × 186.5 mm` (`>= 28.0 mm` from all `256 mm` edges, leaving rear corners completely open for the X2D Prime Tower!).
* **Every Individual STL Editable & Movable + Auto-Merged `.3mf` Plates (`build_bambu_3mf.py`):** Split multi-instance exports into single-instance modes (`part_monolith_stand_*`, `part_bun_foot_single_gold`, `part_lyre_single_gold`, `part_pan_single_gold`, `part_center_pointer_cap_*`, `part_end_cap_single_*`, `part_center_696zz_shaft_gold`, `part_press_puck_696zz`, etc.) and added a zero-dependency Python 3MF packer called automatically by `.bat` & `.sh` to generate **6 ready-to-slice `.3mf` plates** with locked multi-color composite objects, independently movable single parts, and pre-configured per-object `Octagram Spiral` / `5 mm` brim / `100%` vs `10%` Lightning infill overrides.

---

## What's New in v44.0 (Bambu X2D 4-Plate Master & `>= 2.00 mm` Deep Inlays)
* **All 8 Inlays Deepened to `>= 2.00 mm`:** Front Plaque (`2.00 / 3.20 mm`), 5-Body Monitor LCD (`2.00 / 3.00 mm`), Chronometer Arc Dial (`2.00 / 2.80 mm`), Base Tier 3 Deck Stringing (`2.00 mm`), Base Tier 1/2 Gold Pinstripe (`2.00 × 2.00 mm`), Pivot Cap Cabochons (`2.00 mm`), Left Pan Marble Coaster (`2.00 mm`), and Optional Plinth Name Tile (`2.00 / 2.80 mm`).
* **4-Plate X2D Dual-Nozzle Consolidation (10 Plates → 4 Plates, ~43 Parts → ~14 Parts, 0 Glue):**
  * **Plate 1 (`x2d_plate1_stand_multibody/`):** Monolithic `200 × 200.5 × 227 mm` 2-color stand (0 AMS swaps, 0 glue, 0 supports) + ballast lid + `4×` bun feet.
  * **Plate 2 (`x2d_plate2_mechanics_multibody/`):** All moving brass parts + fused `2 mm` cabochon caps + Double-D shaft + rear C-clip (`195 × 234.4 mm`, 0 AMS swaps).
  * **Plate 3 (`x2d_plate3_graphics_multibody/`):** All 3 Smooth-PEI face-down graphics (`133.1 × 63.4 mm`) in one run.
  * **Plate 4 (`x2d_plate4_dr_sladic/` + `x2d_plate4_left_workstation/`):** One-piece fused Left Computer Workstation + Dr. Sladic statue sharing Aux Nozzle PLA support interface.
* **Mechanical Enhancements:** `45°` slide-on dovetail pan lock (cuts pins from `5× → 3×`, restores `±31.4°` full swing), tolerance-proof `Ø5.60 × 5.40 mm` beam-end shoulder stops (immune to `13.0–14.5 mm` pins), tool-free snap-on rear C-clip fulcrum collar, hidden twin `Ø12.2 × 4.2 mm` left-desk micro-trim pockets, asymmetric column rotational keyways, built-in `696ZZ` Press Puck on `fit_and_insert_test.stl`, and optional TPU grip pads (`part_tpu_bumpers_and_feet.stl`).

---

## Complete Guide: Using `EXPORT_STLS_WINDOWS.bat` (v45.7)

`EXPORT_STLS_WINDOWS.bat` is the Windows command-line and interactive exporter for **Dr. Sladic Apothecary Scale v45.7**. It locates OpenSCAD (preferring Nightly with `--backend=Manifold`, falling back to OpenSCAD 2021.01+ CGAL), renders STL sets into a staged folder, verifies each output against `assert()` guards and `VIEW:` echo tags, copies verified files to `STL_Export_v45_7_<Preset_or_Stem>`, writes `export_manifest.txt`, and packs editable Bambu Studio `.3mf` plates via `build_bambu_3mf.py` using live `python` / `py -3` probes (avoiding the Windows Store `python.exe` stub).

### Prerequisites

* Keep `EXPORT_STLS_WINDOWS.bat`, `dr_sladic_scale_v45_7.scad`, `dr_sladic_scale_v45_7.json`, `dr_sladic_statue_v44.stl`, and `build_bambu_3mf.py` together in the same folder.
* Install OpenSCAD Nightly (recommended) or OpenSCAD 2021.01+.
* For automatic `.3mf` plate packing, install Python 3 on `PATH` or via the `py` launcher.

### CLI Flags and Examples

| Command | Behavior |
| :--- | :--- |
| `EXPORT_STLS_WINDOWS.bat` | **Auto-mode:** picks newest/custom `.scad`, runs the Windows-native audit, renders 33 Pure-PLA STLs, and packs all `5 / 5` Pure-PLA `.3mf` plates. |
| `EXPORT_STLS_WINDOWS.bat --menu` | Forces the interactive menu even if arguments are passed. |
| `EXPORT_STLS_WINDOWS.bat --x2d-4plate` | Exports the Bambu X2D edge-safe editable kit (33 pure-PLA STLs + 5 auto-merged `.3mf` plates). |
| `EXPORT_STLS_WINDOWS.bat --recommended` | Alias for `--x2d-4plate`. |
| `EXPORT_STLS_WINDOWS.bat --coupon-only` | Exports calibration coupon and 696ZZ press jig only (5 STLs + `Plate0` `.3mf`). |
| `EXPORT_STLS_WINDOWS.bat --plates-only` | Exports combined single-color build plates only (18 STLs). |
| `EXPORT_STLS_WINDOWS.bat --multibody-only` | Exports individual multi-color sub-assemblies only (21 STLs). |
| `EXPORT_STLS_WINDOWS.bat --parts-only` | Exports individual parts only (40 STLs under `individual_parts\`). |
| `EXPORT_STLS_WINDOWS.bat --all` | Exports the complete kit (99 unique STLs + 6 `.3mf` plates). |
| `EXPORT_STLS_WINDOWS.bat --dry-run` | Previews detected engine, preset, scope, and target files without rendering. |
| `EXPORT_STLS_WINDOWS.bat --no-preset` | Skips `dr_sladic_scale_v45_7.json` and uses baked-in `.scad` values. |
| `EXPORT_STLS_WINDOWS.bat custom.scad` | Renders a custom `.scad` file (auto-skips JSON preset unless explicitly set). |
| `EXPORT_STLS_WINDOWS.bat <PresetName>` | Runs a named preset from `dr_sladic_scale_v45_7.json` (for example, `Dr_Sladic_v45_7_X2D_Fixed_10deg_PLA`). |
| `EXPORT_STLS_WINDOWS.bat --help` | Prints usage help and exits. |

### Interactive Menu Workflow

1. Double-click `EXPORT_STLS_WINDOWS.bat` or run it with no arguments.
2. Review the header lines for `SCAD`, `Preset`, and `Engine`.
3. Choose `[1]`–`[6]` for export scope, `[7]` to switch presets or supply a custom `.scad` exported from `Dr_Sladic_Scale_Configurator.html`, `[8]` for a dry-run preview, or `[0]` to exit.
4. When prompted to export again (`Y`/`N`), enter `Y` to return to the menu or `N` to finish.

### Custom Configurator `.scad` Workflow

1. Open `Dr_Sladic_Scale_Configurator.html`, adjust your settings, and click **Download Configured .scad** to save `dr_sladic_scale_v45_7_custom.scad` into the kit folder.
2. Run `EXPORT_STLS_WINDOWS.bat dr_sladic_scale_v45_7_custom.scad --x2d-4plate` (or choose `[7]` -> `[5]` in the menu).
3. Verify the batch file logs `[INFO] Using baked-in parameters from ... (skipping JSON preset).`

### Output Layout and Verification

* `export_manifest.txt`: Records SCAD path, preset/scope, engine, and per-part byte sizes.
* `STL_Plates\` and `Bambu_X2D_3MF_Plates\`: Editable STLs and packed `.3mf` plates ready for Bambu Studio.
* `_staging\`: Preserved on render or copy failures so you can inspect `_last_render.log` without losing completed renders.

### Troubleshooting

* **OpenSCAD not found:** Install OpenSCAD Nightly or 2021.01+, or add its folder to Windows `PATH`.
* **Locked STL copy error:** Close open STL/3MF files in Bambu Studio or File Explorer, then re-run; `_staging` retains prior renders.
* **Assert or wrong-view failure:** Check `_staging\_last_render.log` for engineering guard messages or parameter mismatches.
* **3MF packing skipped:** Verify a real Python 3 interpreter responds to `python -c "import sys"` or `py -3 -c "import sys"`; raw STLs in `STL_Plates\` remain usable.
