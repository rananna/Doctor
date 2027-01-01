# EXPORT_STLS_WINDOWS.bat README (v45.7 r19)

`EXPORT_STLS_WINDOWS.bat` is the Windows command-line, drag-and-drop, and interactive exporter for **Dr. Sladic Apothecary Scale v45.7 (r19)**. It locates OpenSCAD (preferring Nightly with `--backend=Manifold`, including `%LOCALAPPDATA%` user installs, falling back to OpenSCAD 2021.01+ CGAL), verifies `dr_sladic_statue_v44.stl` before rendering, resolves relative `.scad` filenames from any working directory, renders STLs into a staged folder with per-part failure log retention, skips disabled optional cosmetic sub-parts cleanly, writes a timestamped `export_manifest.txt`, and packs edge-safe editable Bambu Studio `.3mf` plates via `build_bambu_3mf.py` (probing `py -3` first to avoid the Windows 11 Microsoft Store `python.exe` stub).

## Prerequisites

* Keep `EXPORT_STLS_WINDOWS.bat`, `dr_sladic_scale_v45_7.scad`, `dr_sladic_scale_v45_7.json`, `dr_sladic_statue_v44.stl`, and `build_bambu_3mf.py` together in the same folder.
* Install OpenSCAD Nightly (recommended) or OpenSCAD 2021.01+.
* For automatic `.3mf` plate packing, install Python 3 (`py -3` launcher or `python` on `PATH`).

## CLI Flags and Examples

| Command | Behavior |
| :--- | :--- |
| `EXPORT_STLS_WINDOWS.bat` | **Auto-mode (1-click):** picks `dr_sladic_scale_v45_7_custom.scad` (or newest `.scad`, ignoring `*.orig.scad`), runs the Windows-native 202-check `audit_scale_kit.py`, renders Pure-PLA STLs, and packs all `5 / 5` individual `.3mf` plates **plus** the combined 5-plate `All_Plates_X2D_PLA.3mf` project with full Pure-PLA project settings. |
| `EXPORT_STLS_WINDOWS.bat --menu` | Opens the interactive menu (options `[0]`–`[9]`). |
| `EXPORT_STLS_WINDOWS.bat --audit` / `--audit-only` | Runs the 202-check kit audit before exporting / runs only the audit and exits. |
| `EXPORT_STLS_WINDOWS.bat --no-audit` | Skips the pre-flight `audit_scale_kit.py` check. |
| `EXPORT_STLS_WINDOWS.bat --skip-custom` | Ignores custom `.scad` auto-detection and uses the default `.scad`. |
| `EXPORT_STLS_WINDOWS.bat --clean` | Deletes any prior `STL_Export_v45_7_*` folder before exporting. |
| `EXPORT_STLS_WINDOWS.bat --x2d-4plate` | Exports the Bambu X2D Pure-PLA editable kit (33 Pure-PLA STLs + `5 / 5` auto-merged `.3mf` plates). |
| `EXPORT_STLS_WINDOWS.bat --recommended` | Alias for `--x2d-4plate`. |
| `EXPORT_STLS_WINDOWS.bat --plate0` .. `--plate4` | Renders and packs a single X2D Pure-PLA plate (`1 / 1` `.3mf`, ideal for fast Plate 0 tolerance re-tests). |
| `EXPORT_STLS_WINDOWS.bat --3mf-only` | Repacks existing `STL_Plates\` into `.3mf` plates immediately without running OpenSCAD. |
| `EXPORT_STLS_WINDOWS.bat --coupon-only` | Exports calibration coupon and 696ZZ press jig only (5 STLs + `Plate0` `.3mf`). |
| `EXPORT_STLS_WINDOWS.bat --plates-only` | Exports combined single-color build plates only (18 STLs). |
| `EXPORT_STLS_WINDOWS.bat --multibody-only` | Exports individual multi-color sub-assemblies only (21 STLs). |
| `EXPORT_STLS_WINDOWS.bat --parts-only` | Exports individual parts only (40 STLs under `individual_parts\`). |
| `EXPORT_STLS_WINDOWS.bat --all` | Exports the complete kit (99 unique STLs with staged plate reuse + `6 / 6` `.3mf` plates including optional TPU). |
| `EXPORT_STLS_WINDOWS.bat --dry-run` | Previews detected engine, preset, scope, and target files without rendering. |
| `EXPORT_STLS_WINDOWS.bat --no-preset` | Skips `dr_sladic_scale_v45_7.json` and uses baked-in `.scad` values. |
| `EXPORT_STLS_WINDOWS.bat custom.scad` | Renders a custom `.scad` from any CWD (auto-skips JSON preset unless explicitly set). |
| `EXPORT_STLS_WINDOWS.bat <PresetName>` | Runs a named preset from `dr_sladic_scale_v45_7.json` (for example, `Dr_Sladic_v45_7_X2D_Fixed_10deg_PLA`). |
| `EXPORT_STLS_WINDOWS.bat --help` | Prints usage help and exits. |

## Method 1: Command Line or Drag-and-Drop

1. Save `dr_sladic_scale_v45_7_custom.scad` from the configurator into the kit folder alongside `dr_sladic_statue_v44.stl`.
2. **Drag-and-drop option:** Drag `dr_sladic_scale_v45_7_custom.scad` directly onto `EXPORT_STLS_WINDOWS.bat` in File Explorer (the window stays open at exit so you can review the summary).
3. **Command-line option (works from any working directory):**
   ```bat
   "C:\doctor scale\EXPORT_STLS_WINDOWS.bat" dr_sladic_scale_v45_7_custom.scad --dry-run
   "C:\doctor scale\EXPORT_STLS_WINDOWS.bat" dr_sladic_scale_v45_7_custom.scad --x2d-4plate
   ```
   * Re-testing Plate 0 only after tweaking `tolerance_mm`:
     ```bat
     "C:\doctor scale\EXPORT_STLS_WINDOWS.bat" dr_sladic_scale_v45_7_custom.scad --plate0
     ```
   * Verification: The console logs `[INFO] Using baked-in parameters from "...\dr_sladic_scale_v45_7_custom.scad" (skipping JSON preset).` and writes outputs to `STL_Export_v45_7_dr_sladic_scale_v45_7_custom\`.

## Method 2: Interactive Menu

1. Move `dr_sladic_scale_v45_7_custom.scad` into the kit folder and run `EXPORT_STLS_WINDOWS.bat --menu`.
2. Enter `7` (Change Preset or Select a Custom `.scad` File), then choose `6` (Quick-Load Detected Custom SCAD) if `dr_sladic_scale_v45_7_custom.scad` is present, or `5` to type any custom `.scad` filename/path.
3. Return to the main menu and choose `1` (Bambu X2D Edge-Safe Editable Kit), `8` (Dry-Run Preview), or `9` (Repack Existing STLs into `.3mf` Plates Only).
   * Verification: The main menu header updates `SCAD` to your custom file and `Preset` to `none (baked-in SCAD parameters)`.

## Unified AMS Extruder Slots Across All `.3mf` Plates

Map your AMS 2 Pro slots once in Bambu Studio—every Pure-PLA `.3mf` plate uses the exact same slot numbers:

| AMS Slot | Filament Role | Plates Used |
| :---: | :--- | :--- |
| **1** | Mahogany / Dark Navy | Plate 0, Plate 1, Plate 2 (Cabochons), Plate 3, Plate 4 |
| **2** | Brass / Silk Gold | Plate 1, Plate 2 (Mechanics), Plate 3 (Border & Ticks), Plate 4 (Cradle Ring) |
| **3** | Ivory / White Marble | Plate 3 (Plaque Text & LCD Body), Plate 4 (Statue & Coaster) |
| **4** | Slate | Plate 4 (Monitor Frame) |
| **5 / 6 / 7** | Red / Amber / Green | Plate 3 (Browser Window Traffic-Light Dots) |

* Plates 1 and 2 stay strictly on Slots **1–2** (zero AMS swaps on dual-nozzle X2D).
* All `100%` infill objects (`Center_696ZZ_Shaft`, `Rear_CClip_Collar`, `Dr_Sladic_Statue_and_Plinth`) explicitly set `sparse_infill_pattern = rectilinear`.
* Plate 3 Smooth-PEI graphic objects enable `wall_generator = arachne`, `detect_thin_wall = 1`, and `elefant_foot_compensation = 0.15`; Plate 0's `Calibration_Coupon` uses `wall_loops = 3`, `20%` gyroid, and `elefant_foot_compensation = 0.15`; Plate 2 Silk Gold pans set `top_surface_speed = 45 mm/s`; Plate 4 splits `Left_Workstation_Desk` and `Monitor_Frame_Flat` (`enable_support = 0`) so only the Dr. Sladic statue uses `0.16 mm` Tree supports.

## Output Layout and Verification

* `export_manifest.txt`: Records timestamp, SCAD path, baked tolerances/modes, preset/scope, engine, and per-part byte sizes.
* `STL_Plates\` and `Bambu_X2D_3MF_Plates\`: Editable STLs and deterministic packed `.3mf` plates ready for Bambu Studio.
* `_staging\`: Preserved on render or copy failures along with per-part `_fail_<mode>.log` files so earlier failures are never overwritten.

## Troubleshooting

* **OpenSCAD not found:** Install OpenSCAD Nightly or 2021.01+ (system or `%LOCALAPPDATA%\Programs`), or add its folder to Windows `PATH`.
* **Missing `dr_sladic_statue_v44.stl`:** Ensure `dr_sladic_statue_v44.stl` sits in the exact same directory as your `.scad` file.
* **Disabled optional sub-parts:** Turning off `add_pivot_cabochons` or `add_browser_gold_ring` in the Configurator logs `[SKIP-OPT]` and omits those sub-parts cleanly from the `.3mf` without failing the plate.
* **Locked STL copy error:** Close open STL/3MF files in Bambu Studio or File Explorer, then re-run; `_staging` retains prior renders.
* **3MF packing skipped or failed:** Verify Python 3 responds to `py -3 -c "import sys"` or `python -c "import sys"`; `build_bambu_3mf.py` now returns a non-zero exit code if any expected plate fails to pack.


### Crash Protection & Error Logging (`v45.7 r19`)
* Pre-flight kit audits warn and continue in export mode (non-fatal unless `--audit-only` is passed).
* Every fatal error routes through `:FATAL_EXIT`, logs the exact cause and exit code to `EXPORT_LAST_ERROR.log`, and pauses the window when launched from File Explorer.
* Every run also writes a timestamped trace to `EXPORT_LAST_RUN.log`, captures `build_bambu_3mf.py` output on errors into `EXPORT_LAST_ERROR.log`, and pauses on fatal errors unless `--no-pause` is passed.


### Textured-PEI Crisp-Text Graphics (`v45.7 r19`)
* All 5 plates now standardize on **Textured PEI Plate** (`bed_type = "textured_plate"`), with larger `0.40 mm`-friendly fonts (`5.35 / 4.35 mm` front plaque, `3.85 mm` URL inside a taller `4.50 mm` omnibox, `3.90 mm` badge, `5.70 / 4.35 mm` viewport text with clean margins) and Plate 3 per-object crisp-text overrides (`layer_height = 0.16`, `outer_wall_line_width = 0.36`, `line_width = 0.38`, `only_one_wall_first_layer = 1`, `min_bead_width = 75%`, `min_feature_size = 15%`, `outer_wall_speed = 50`, `elefant_foot_compensation = 0.05`).
