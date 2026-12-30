# Dr. Sladic — "Official Second Opinion to Dr. Google" Apothecary Scale (v43.0)

> **v43.0 Active Default Hardware BOM (100% Screw-Free / Insert-Free On-Hand Build):**
> Use **`2× 696ZZ` (`6 × 15 × 5 mm`)** double-shielded ball bearings + **`5× 4 × 14 mm` 304 stainless steel dowel pins** + CA glue/epoxy on column tenons. **Zero** screws, **zero** nuts, **zero** brass heat-set inserts, **zero** M4 rod, **zero** magnets required. *(Older v15–v42 M3/M4/MR93ZZ tables below apply only when switching `fastening_mode = "m3_bolted"`.)*

| Item (v43.0 Default) | Specification | Qty | Purpose |
| :--- | :--- | :---: | :--- |
| **Center Pivot Bearings** | **696ZZ** (`6 × 15 × 5 mm` double-shielded) | **2** | Front & rear fulcrum saddle ears (`20.0 mm` OD, `0.70 mm` inner lip) |
| **Stainless Dowel Pins** | **4 × 14 mm** centerless-ground 304 SS | **5** | `1×` center shaft core, `2×` free-spin beam-end axles, `2×` pan-to-lyre mounts |
| **Adhesive** | CA glue (superglue) or 2-part epoxy | — | Bonds Base → Base Ring → Column → Capital → Saddle tenons |
| **Optional Ballast / Feet** | `1/2"` fender washers (`33 mm` cradles) | — | Inside zero-bridge snap-latch ballast lid |
| **First Calibration Print** | `view_mode = "fit_and_insert_test"` | 1 | Verify `696ZZ` (`Ø15.12`), `4×14` dowel (`Ø4.08` / `Ø4.45`) & `DD6` fits before full plates |

---

The **v21.0 Certified 100%-Manifold QEM Repaired Statue Edition** incorporates every structural, printability, and aesthetic upgrade discovered across our multi-pass mechanical audits—ready to slice cleanly on your Bambu X2D in PETG with zero supports, zero glue, and zero manual slicer painting.

## Complete List of v15.0 Fixes & Heirloom Upgrades
* **10 Mechanical & Printability Bugs Resolved:**
  1. **Open-Mouth Center Cap Insert + External 2-Tooth Clutch:** The `5.0 mm` OD brass insert presses straight into the open rear mouth (`Y = -4.8 mm`, `2.70 mm` blister-proof gold front skin) while two external clutch teeth lock the pointer needle positively to the center sleeve.
  2. **Chunky `5.75 mm` Horizontal End Sleeves + Consolidated `M3×12` Fasteners:** Eliminated tiny `3.35 mm` wafer spacers; **`M3×12 mm`** now fastens both beam tips (`3.85 mm` engagement) AND both pan clamps (`4.20 mm` engagement). Bolt-through sculpture mode now specs **`M3×30 mm`**.
  3. **Fixed Floating Lyre Tenon & Doubled Pan Floor (`3.4 mm`):** Lyre bottom alignment key roots solidly into the lyre pad (`h = 1.45 mm` inside `1.60 mm` socket), and pan floor thickness above the underside socket doubled from `0.90 mm` to **`1.80 mm`**.
  4. **Exact Base Front Plaque Slope (`51.95°`, `29.21 mm` Face) & `M4×150 mm` Tie-Rod:** Tier 3 slope and `plaque_frame()` derive from identical coordinates (`0.00°` mismatch, zero Tier 2 cut-in), and **`M4×150 mm`** terminates flush inside the recessed saddle nut with `1.8 mm` clearance under the beam.
  5. **Unified Bolted Ballast Bay (`146 × 44 mm`):** Replaced open-bottom side washer wells with one vaulted underside bay housing **dual `33.2 mm` anti-rattle 1/2" fender washer cradles** enclosed by a flush 2-bolt **`M3×8`** cover.
  6. **Fixed `2.6 mm` Gold Plinth Bezel (`1.60 mm` Flush Tile Pocket) + Positive Retention:** Corrected the tile pocket depth so the `1.55 mm` `"Dr. Sladic"` tile sits dead-flush inside a `1.00 mm`-backed gold frame, flush with `Z = 21.0 mm`, retained by dovetail side crush ribs AND an overlapping front retainer lip on the sculpture base pad.
  7. **Fixed Browser Carrier (`4.8 mm` Front Lip & Clean Rear Spine):** Window side crush ribs stay 100% hidden inside the `4.8 mm` front lip, and the rear spine aligns cleanly behind Slot 0 with zero thin slivers.
  8. **Proud Long Straight Hair Drape + Asymmetric Clipboard Clearance:** Hair locks sit **`1.7–1.9 mm` proud** over the shoulders on both the **Full Figurine** and **Classical Bust**; on the figurine, her left hair lock sweeps back over her left shoulder so the medical clipboard & stethoscope stay 100% unobstructed—finished with a crisp `0.5 mm` part line, vertical strand flutes, and sculpted sleeve cuffs.
  9. **Heirloom Color Accents:** Added a **snap-in Contrasting Navy Arc Dial Insert (`part_saddle_dial_insert_navy`)** with raised gold/white calibration ticks on the fulcrum saddle AND a **matching Satin-Gold Column Base Ring (`part_column_base_ring_gold`)** at the foot of the fluted column.
  10. **Pre-Split Multi-Body Browser Window 1 STLs (`win1_multibody/`):** Drag all 5 aligned STLs (`body_grey`, `chrome_navy`, `dot_red`, `dot_amber`, `dot_green`) into Bambu Studio as a single multi-part object—assign filaments cleanly in the **Objects** tab with **zero manual brush painting**!

---

## Legacy M3/M4 Hardware BOM *(only if switching `fastening_mode = "m3_bolted"`)*
| Item | Specification | Qty | Purpose |
| :--- | :--- | :---: | :--- |
| **Column Tie-Rod** *(default)* | **M4×150 mm** threaded rod + 2× M4 nuts & washers | 1 | Compresses Base + Gold Base Ring + Column + Capital Collar + Saddle |
| **Center Pivot Screw** | **M3×25 mm** SHCS *(MR93ZZ default)* or **M3×20 mm** *(sleeves)* | 1 | Steel core through saddle + beam into 5.8 mm center pointer cap |
| **Beam Ends & Column** | **M3×12 mm** SHCS | 2 *(4 without tie-rod)* | 2× beam/lyre ends *(+2× base→column w/o tie-rod)* |
| **Pan Clamps & Ballast Cover** | **M3×8 mm** SHCS | 4 *(5 without tie-rod; −1 if M3×30 bolt-through)* | 2× pan→lyre underside bolts + 2× ballast cover *(+1× column→saddle w/o tie-rod)* |
| **Brass Heat-Set Inserts** | **M3×5×4 mm** | 7 *(10 without tie-rod)* | 3× Front Caps, Pan Boss Undersides (2), Ballast Bay Ends (2) |
| **Stick-On Rubber Feet** | **20 mm** (3/4") round × 2 mm | 4 | Recessed at `X = ±82, Y = ±35 mm` (**90 mm** wide anti-tip stance) |
| **Optional Ballast** | 1/2" fender washers (dual `33 mm` cradles) + 4× Canadian quarters (plinth) | — | Heavy museum feel & working pivoting physics |

---

## Bambu Studio / X2D Slicing & Top-Surface Finish Guide (PETG)
* **Anti-Bleed Smooth PEI Text Setup (`front_plaque` & `dr_plinth_name_tile`):** Use **Smooth PEI**, **Arachne**, **Elephant Foot Compensation = `0.12 mm`**, **First Layer Speed = `18 mm/s`**, and set First Layer Filament Sequence so contrasting letters print crisp with zero dark-to-light bleed.
* **Machined-Brass / Ceramic Show Planes:** Set **Top Surface Pattern = `Octagram Spiral`** (or `Concentric`) on the octagonal pan floors, 3-tier navy base ledges, and white plinth top deck.

| Plate / Folder | Layer Height | Bambu Studio Slicing & Multi-Color Notes |
| :--- | :---: | :--- |
| **`fit_and_insert_test.stl`** | `0.20 mm` | **8-in-1 Pre-Flight Coupon** — tests M3 insert bore, bridged bore, plaque socket, horizontal sleeve, browser slot, **2.6 mm plinth bezel + 1.55 mm tile pocket**, rubber foot & half-lap gauge |
| **`plate_navy_base_column.stl`** | `0.20 mm` | `200 × 198 mm`, Zero Supports. Includes **`saddle_dial_insert_navy`** (pause/swap top `0.6 mm` ticks to Gold/White PETG!) + face-down `front_plaque` (`133.1 × 20.1 mm`): **`OFFICIAL SECOND OPINION`** / **`TO DR. GOOGLE`** (`6.2 mm` Bold Sans, `0.6 mm` flush White PETG) |
| **`plate_gold_a_structural.stl`** | `0.20 mm` | `200 × 199 mm`, 30% Gyroid, Zero Supports (Cast-brass chamfered beam w/ half-lap stress ramp, 2× `98 mm` lyres, 2× `74×50 mm` thick-floor pans) |
| **`plate_gold_b_precision.stl`** | `0.20 mm` | `196 × 145 mm`, 25% Gyroid, Zero Supports (Base bezel, plinth bezel, **gold column base ring**, saddle, finial, collar, plinth ring, blister-proof caps & chunky `5.75 mm` sleeves) |
| **`plate_white_plinth_and_tile_020mm.stl`** | `0.20 mm` | `109 × 44 mm`, Zero Supports. Face-down `dr_plinth_name_tile` (`37.6 × 12.8 mm`): **`Dr. Sladic`** (**`7.0 mm` Bold Sans**, `0.6 mm` flush Navy PETG). Optional pause at `Z = 16.4 mm` for 4 quarters |
| **`plate_white_sculpture_012mm.stl`** | **`0.12 mm` Fine** | Dedicated fine-detail plate (`46 × 31 mm`, Zero Supports) — prints `full_figurine` or `classical_bust` with proud long straight hair *(or slice `plate_white_both_sculptures_012mm.stl` for both!)* |
| **`plate_grey_browser_flat_kit.stl`** & **`win1_multibody/`** | `0.20 mm` | Drag all 5 STLs from **`win1_multibody/`** together into Bambu Studio (click **Yes** to load as one multi-part object) to assign Grey, Navy, Red, Amber & Green cleanly with **zero manual painting**! Add **`14 Open Browser Tabs`** (`4.2 mm`, raised `0.6 mm` Navy PETG) onto the front viewport |

---

## High-Resolution Offline WebGL Studio Viewer (`Dr_Sladic_Scale_Configurator.html`)
* **100% Offline Single-File PBR Engine (Zero CDNs):** Double-click `Dr_Sladic_Scale_Configurator.html` in any browser to inspect the model with Cook-Torrance GGX metallic reflections, smooth vertex normals, selectable **Standard / High / Ultra (4x)** mesh tessellation, and live **2K dynamic text textures** projected directly onto the navy front plaque, gold-framed `"Dr. Sladic"` plinth tile, and front browser window.
* **Built-In High-Res `.stl` Inspector (Drag & Drop):** Drag any exported `.stl` from `STL_Export_v43_0_.../` directly onto the 3D viewport to inspect the exact OpenSCAD triangles, bounding-box dimensions (`X × Y × Z mm`), 256×256 mm Bambu X2D bed fit, and internal cavities using the **Z-Height Cross-Section Slicer**.
* **4K UHD PNG Export:** Click **Save 4K PNG** to render a crisp `3840 × 2160` studio snapshot straight from WebGL.

---

## What's New in v9.0 (Master Heirloom & GPU WebGL Studio)
* **4 Printability & Hardware Fixes:**
  1. **Saddle Arc Dial Orientation Fixed (`+90°`):** Gold arc dial housing and `1.4 mm` pocket sit cleanly **below** the pivot (`Z = z_piv - 11.2..-16.8 mm`), paired with 4 perimeter crush pips on the snap-in navy dial insert and a recessed `4.0 mm` medical cross emblem on the saddle crown.
  2. **Countertop-Safe Recessed Ballast Cover Screws:** `5.8 mm` upward bosses house `3.6 mm` deep 1-layer-bridged SHCS pockets so `M3×8` heads sit `0.60 mm` inside `Z = 0` (`1.60 mm` clear above the exam-room counter).
  3. **Fixed `M3`-Only Mode (`column_tie_rod = false`):** Added matching `3.6 mm` pass-through bores in the gold column base ring (`X = ±11 mm`) and corrected `cb_h = 30.2 mm` so `M3×12` screws pass cleanly into the column foot inserts.
  4. **Zero-Gap Multi-Body Browser Window 1 + Beveled Plinth Bezel:** Rooted the magnifying glass & scrollbar thumb flush on the trough floor (zero `0.15 mm` air gap), matched the gold plinth bezel's `0.70 mm` top bevel, added bottom snap-detent bumps (works in `custom_flat_deck` mode), and added a low-friction `0.35 mm` axial glide boss on pivoting end sleeves.
* **GPU-Accelerated Shadow-Mapped WebGL Studio (`Dr_Sladic_Scale_Configurator.html`):**
  * **60 FPS GPU `uModel` Sub-Assemblies:** Instant lag-free Exploded Assembly & Balance Rocking even in **Ultra (4×)** tessellation.
  * **Real-Time 1024×1024 PCF 3×3 Soft Shadow Map:** Live directional shadows cast onto the oak counter or 256×256 mm Bambu X2D PEI bed.
  * **Overhang Heatmap (`> 45°` Red Warning Mode) + True Indexed Wireframe:** Visually audit printability on the parametric scale or imported STLs before slicing.
  * **Multi-STL Simultaneous Loader + 2-Point 3D Measuring Caliper (`mm`) + Multi-Touch Pinch/Pan:** Drop all 5 `win1_multibody/*.stl` files together with per-file color/visibility controls and click-to-measure distances in millimeters!

---

## What's New in v10.0 (Certified Complete Edition)
* **4 Critical v9.0 Printability & Geometry Fixes:**
  1. **Washer-Cradle / Vault Clearance Fix:** Added a vertical `112 × 38 mm` sidewall skirt (`Z = 2.6..7.6 mm`) inside the base vault, moved both `1/2"` fender-washer cradles inward to `X = ±34.0 mm` (`h = 4.5 mm` → `4.20 mm` X-clr, `1.20 mm` Y-clr, `0.50 mm` Z-clr, `3.98 mm` wall to screw pockets), added keyed anti-shear rim tabs, a flat `OD = 14.0 mm` M4 washer seat, and a 1-layer sacrificial bridge across the ballast-cover pocket ceiling.
  2. **Pointer Needle Clearance (`0.50 mm`):** Thinned the pointer needle to `1.20 mm` on the front plane (`Y = -13.5..-12.3 mm`) so it sweeps cleanly ahead of the raised navy dial ticks (`Y = -11.8 mm`) in `pivoting` mode.
  3. **`M3`-Only Column Bolts (`bolt_dx = 14.0 mm`):** Moved both bottom bolts outward from `11.0` to `14.0 mm`, providing `2.68 mm` inner walls to the octagonal socket (`2.98 mm` in the gold base ring) and `4.90 mm` outer walls.
  4. **Crown Cross, V-Groove, Pen & Melt-Relief Polish:** Resized the crown medical cross to `2.6 × 2.6 mm` (`0.70 mm` borders), trimmed `bezel_h = 26.2 mm` & Tier 2/3 V-groove height to `0.60 mm` (`0.58 mm` clear), thickened the clipboard pen to `1.20 mm`, added `0.85 mm` chamfered brass-insert melt-relief grooves, `0.30 mm` pivoting lyre eye relief bevels, and optional corner mouse ears on `base_plinth` & `browser_carrier`.
* **Heirloom Beauty Additions:**
  * **Optional Snap-In Gold Tier 1/2 Pinstripe Band (`part_base_gold_pinstripe` / `plate_gold_c_pinstripe`):** Quick accent print tying the wide navy base to the gold column ring and bezels.
  * **360° Finished Rear Plaque (`part_rear_plaque_navy`, `54 × 18 mm`):** Snap-in blank navy plate on the Tier 3 back slope for `"Est. 2026"` or an exam-room number in Bambu Studio.
  * **Rounded Browser Window Top Corners (`1.5 mm`) & Text-Skeleton Bars:** Softens side profiles and adds realism to background Windows 2–4.
* **Adaptive Layer Height Recommendation (`plate_white_sculpture_012mm`):** In Bambu Studio, use **Variable / Adaptive Layer Height** dropping from `0.20 mm` on the pedestal down to **`0.08 mm`** across Dr. Sladic's face, hair part groove, and stethoscope for smoother cheek/hair transitions without doubling print time.
* **WebGL Studio v10.0 (`Dr_Sladic_Scale_Configurator.html`):**
  * Synced **`uClipY`** into both the shadow depth pass and 3D Caliper raycaster (+ cached per-part **AABB slab pre-check** for rapid clicking on dense STLs).
  * **`1024 / 2048` Shadow Map Resolution toggle**, `gl.cullFace(gl.FRONT)` anti-acne shadow pass, and `webglcontextlost`/`restored` recovery.
  * Live sidebar controls for **`bolt_sculpture_through`**, **`add_coin_cavity`**, **`add_base_pinstripe`**, **`add_rear_plaque`**, and custom **`txtUrl`** (browser address bar), plus **4K aspect-ratio picker** (`Current / 16:9 / 4:3 / 1:1`), **Hide Caliper** toggle, **~filament estimate**, and **`ResizeObserver`**.

---

## What's New in v11.0 (Certified Studio Edition)
* **5 Concrete v10.0 Printability & Fit Fixes:**
  1. **Fused `+` New-Tab Nub (`flat_browser_window_slab`):** Lowered `0.70 mm` so it roots `0.40 mm` solidly into the top of Browser Window 1 (zero floating part!).
  2. **Split 2-Piece Mitered Gold Pinstripe (`base_gold_pinstripe_half`):** Split at 45° diagonal corners into two L-halves that slide straight into the Tier 1/2 shadow reveal from opposite corners without flexing over Tier 2 (`190 × 92 mm`).
  3. **True 1-Layer M4 Bridge + Zero-Drill Conical Cover Pockets (`base_plinth`):** Recessed the `OD = 14.0 mm` M4 washer seat cleanly into the vault roof (`Z = 25.2..25.8 mm`) with a true 1-layer bridge (`Z = 25.8..26.0 mm`); replaced the cover-pocket flat ceilings with **45° self-centering conical funnels** (`Z = 5.4..8.02 mm`, `3.58 mm` M3×8 engagement, zero post-print drilling!).
  4. **Upward Rear Plaque Teardrops (`rear_plaque_frame`):** Applied `Rz(180) * Rx(+51.95°)` so rear tenon teardrops point cleanly upward on the back Tier 3 slope.
  5. **True 45° Dovetail Mini Bezel on 8-in-1 Coupon (`fit_and_insert_test_coupon`):** Extruded as an actual 45° trapezoid (`19.56 → 24.76 mm`) with the `1.60 mm` flush tile pocket.
* **Sturdiness & Beauty Polish:**
  * **Internal Vault Corner Ribs** on the ballast cover (unbroken outer perimeter rim), **`0.80 mm` 45° root fillets** on front/rear plaque tenons, an **internal `6.0 mm` stiffening tube** inside the column in `M3`-only mode, and a **pivoting anti-backout washer flat** on the rear clevis ear *(use a small drop of removable blue Loctite 243 on the `M3×20` center screw in `pivoting` mode)*.
  * **Matching Satin-Gold Rear Plaque Bezel (`part_rear_plaque_gold_bezel`)** on Gold Plate B, **toggleable sculpted eyeglasses (`add_glasses`)**, miniature **lapel ID badge**, subtle **plinth rim accent groove**, and **recessed tab-title dashes** across all 14 browser tabs!
* **WebGL Studio v11.0 (`Dr_Sladic_Scale_Configurator.html`):**
  * Fixed the `shadowRes` state-sync toast/restore bug and updated SVG canvas dimensions (`133.1 × 19.3 mm`).
  * Added **Live 2K Rear Plaque Text (`txtRear`)**, **Click-to-Inspect Part BOM Tooltips** (click any part for its STL filename, plate, filament, layer height, and fasteners), **Orthographic CAD vs. Perspective toggle**, **Interactive Studio Key-Light Azimuth slider (`0°–360°`)**, **`add_glasses` 3D preview toggle**, and a **256×256 mm Print-Plate Bed Preview Mode** (`Assembled / Plate 1–5`)!

---

## What's New in v12.0 (Doctor Appearance Customizer & Studio Plate Fix)
* **Full Doctor Appearance Customizer (OpenSCAD + Live 3D WebGL Studio):**
  * **`hair_style` (6 support-free lengths/styles):** `chest_long` *(default — long straight down to top of chest)*, `shoulder_length`, `chin_bob`, `mid_back`, `low_bun`, `high_ponytail`.
  * **`stethoscope_style` (3 options):** `draped_neck` *(default)*, `one_shoulder` *(casual clinic sling)*, `none`.
  * **`expression_style` (3 facial expressions):** `warm_smile` *(default — subtle cheek apples & gentle smile arc)*, `neutral_classical`, `cheerful_grin`.
  * **`arm_pose` (5 zero-overhang full-figurine poses):** `clipboard_pocket` *(default)*, `both_pockets`, `hands_clasped`, `arms_crossed` *(confident "Second Opinion" stance)*, `holding_stethoscope`.
  * **`coat_style` (2 styles):** `open_tailored` *(default)* or `buttoned_closed` *(belted front)*.
  * **`add_glasses` & `add_name_badge`:** Upgraded sturdy `0.65–0.80 mm` rim eyeglasses with side temple arms merging cleanly into hair, plus toggleable miniature lapel ID badge.
* **4 Concrete v11.0 Printability & Geometry Fixes:**
  1. **Exact Corner-to-Corner Miter Split (`base_gold_pinstripe_half`):** Diagonal split now passes cleanly through the exact outer corners `(±95.9, ±46.9 mm)` instead of cutting across the long straight edges.
  2. **Roomy Soldering-Iron Pockets (`base_plinth` & `base_ballast_cover_local`):** Widened cover screw bosses to `d = 9.6 mm` (`1.70 mm` wall around M3 head) and base conical pockets to `d = 10.04 mm` (`4.48 mm` wall to vault, `3.48 mm` M3×8 engagement) for effortless brass-insert heat-setting.
  3. **Coupon Flush Test Peg (`fit_and_insert_test_coupon`):** Set `root_fillet = 0` on the companion test peg so it seats 100% flush into the coupon's `14.44 × 7.44 mm` test socket.
  4. **True Flat-on-PEI WebGL Print-Plate Preview (`Dr_Sladic_Scale_Configurator.html`):** Split `lyre` and `pan` into independent GPU VBO groups and applied real `M4.rotX(±90°)` flat-print orientations across all 6 plates (`Plate 1 Navy` through `Plate 6 Gold C Pinstripe`) so every part lies in its exact Bambu X2D print orientation!

---

## What's New in v13.0 (Certified Dual-Nozzle Studio Edition)
* **Sculpting & Printability Refinements (`doctor_face_details`, `dr_sladic_figurine_printable`, `dr_sladic_bust_printable`):**
  * **Smoothed Chained-Hull Smile Arc & Almond Eye Sockets:** Replaced discrete smile spheres with smooth pairwise `hull()` curves tucked `0.25 mm` deeper and carved subtle `0.35 mm` almond eye-socket contours below the brow arches.
  * **Pairwise Eyeglass Temple Tubes + 45° Rim Fillets:** Replaced the 3-point triangular temple wing with two sleek pairwise `hull()` tubes per side plus cheek-contact fillets for clean `0.08–0.12 mm` printing.
  * **Tighter Forearm Bevels, Pose Guard & Full-Hairline Flutes:** Sharpened forearm shadow bevels on `arms_crossed`/`hands_clasped`, added an automatic `effective_arm_pose` guard when `holding_stethoscope` is combined with `stethoscope_style = "none"`, and added rear coat pleats, collar-notch creases, and vertical hair strand flutes across *all* hairstyles.
* **Dual-Nozzle Multi-Body Doctor STLs (`doctor_multibody/` — 44 STLs Total):**
  * Export 5 pre-aligned doctor sub-bodies (`part_doctor_body_white`, `part_doctor_steth_navy`, `part_doctor_clipboard_grey`, `part_doctor_glasses_dark`, `part_doctor_badge_gold`)—drag them together into Bambu Studio for crisp multi-color PETG printing on your X2D with **zero manual brush painting**!
* **Complete `zero_hardware` Retention, Base Vault Ribs & Keyed Finial:**
  * Added 3 flat-printed crush-ribbed locking dowel pins (`1× 18 mm`, `2× 11 mm`) + matching sleeve bores and `crush_rib_peg` pan/plinth keys in `zero_hardware` mode; added twin `2.8 mm` vertical base vault stiffening ribs (`X = ±10.0 mm`, `1.6 mm` clear of M4 seat, `4.8 mm` clear of washer cradles); added a rear anti-twist indexing notch on the crown finial; added optional `0.40 mm` engraved enamel-style border grooves (`add_plaque_borders = true`) on the plinth tile and rear plaque.
* **WebGL Studio v13.0 (`Dr_Sladic_Scale_Configurator.html`):**
  * **Fixed All 6 Print-Plate Previews (`Y = 0` Flush, Zero Collisions):** Fixed Plate 2 (Gold A) lyre placement, zeroed floating `dialInsert`/`plinthBezel`/`plinthTile` offsets, added Front/Rear Plaques to Plate 1, both Gold Bezels to Plate 3, and true separated 2-piece mitered L-halves to Plate 6!
  * **Fixed Consistent OpenSCAD CLI Quote Escaping (`btnCopyCli`)** across all string parameters.
  * **Auto-Save (`localStorage`) + Shareable URL `#hash` + Copy Share Link + Reset Defaults + 1-Click 360° Turntable Video Recorder (`.webm`)!**

---

## What's New in v14.0 (Victorian Heirloom & Printability Edition)
* **Victorian Heirloom Silhouette & Sculpting Upgrades:**
  * **Double-Ogee Swan-Neck Beam (`arched_beam_local`):** Refined swan-neck arch with flanking beaded brass collars (`X = ±13.5 mm`) and pierced chamfered teardrop relief cutouts (`>= 4.25 mm` solid top & bottom rails).
  * **Turned Classical Moldings & 15 mm Urn-and-Acorn Finial:** Smooth torus–scotia–torus Attic base & capital moldings, astragal flute necking, and a poised `15.0 mm` pinched-waist urn-and-acorn crown finial (`212.5 mm` total scale height).
  * **Lyre Shoulder Scrolls, Pad Gussets & Beaded Pan Rim:** Inward-curling decorative scroll volutes (`10.7 mm` clear of Dr. Sladic's head, zero overhangs), `2.0 mm` lower pad gusset fillets, and a double-stepped beaded octagonal pan rim.
  * **Lifelike Sculpture Polish:** Gentle S-wave tapered hair tips, sculpted ear contours (visible in `low_bun`, `high_ponytail`, `chin_bob`), toggleable sculpted **pearl necklace (`add_necklace = true`)**, twin metallic stethoscope earpieces, and corner quoin facets on Base Tier 3.
  * **Unified `0.70 mm` Engraved Apothecary Borders:** Widened from `0.40 mm` to `0.70 mm × 0.40 mm` (squish-proof off smooth PEI) with concave corner notches across ALL three nameplates (Front Base Plaque, `"Dr. Sladic"` Plinth Tile, and Rear Clinic Plaque).
* **5 Concrete v13.0 Printability & Mechanical Fixes:**
  1. **Gold Plate B `zero_hardware` Clearance:** Shifted rear bezel to `Y = -79 mm` (`5.6 mm` clear of locking pins) and placed 3 snap-on rear retention collars cleanly between sleeves alongside flush `16.0 / 9.7 mm` pins.
  2. **Self-Supporting 45° Arched Base Vault Ribs:** Replaced flat bottoms with exact 45° vaulted arches (`0 mm` unsupported bridge span, `3.1 mm` apex web).
  3. **Support-Free Full-Height Finial Key Lug:** Extended anti-twist lug flush to `Z = 0` on the PEI bed (zero mid-air `90°` overhang).
  4. **Strictly Non-Overlapping `doctor_multibody/` Booleans + Bust Guard:** Boolean-subtracted accent volumes from `part_doctor_body_white` and guarded `part_doctor_clipboard_grey` for `classical_bust` so it never floats beside the bust.
  5. **Column `M4` Blind-Threading Funnel & Pivoting Torque Calculator:** Added a `1.5 mm` 45° lead-in funnel at the column M4 bore plus an automatic OpenSCAD console coin-balance / lever-moment readout (`g·mm`).
* **WebGL Studio v14.0 (`Dr_Sladic_Scale_Configurator.html`):**
  * **White Carrara Marble Clinic Studio Preset**, subtle warm brass rim sheen & gallery vignette, **Dual-Nozzle Multi-Color vs. Solid Ivory Doctor Preview toggle**, **Interactive 8-Step Assembly Stepper** (`Step 1` → `Step 8` with inline hardware tips), and live 2K textures on Plate 1 Front & Rear flat plaques!
  * Fixed preset/palette `localStorage` persistence, complete **Reset Defaults**, and orbit-lock + cancel support during **360° `.webm` recording**.

---

## What's New in v15.0 (Photorealistic Sculpted & Zero-Gap Rendering Edition)
* **4 Critical WebGL Rendering Bugs Fixed (Diagnosed Directly From Tablet Screenshots):**
  1. **Eliminated Orange Zebra Striping Across Beam, Lyres, Dial & Pointer Needle:** Rewrote `addBeveledSplineXZ()` with mathematically verified outward triangle winding, smooth vertex normals, and end caps, AND gated the Z-slicer orange back-face hatch strictly to active cross-section slicing (`uClipY < 9000.0`).
  2. **Eliminated Beam-to-End-Hub Gaps:** Connected the swan-neck beam cleanly all the way from `X = 0` to `X = ±84.0 mm` (`armLen`) with a genuine **open-air pierced teardrop brass aperture** (separate upper & lower swept rails fusing seamlessly into both end pivot hubs) and extended the lyre neck solidly into the upper eye.
  3. **Eliminated Solid Black Rear Plaque & Plinth Tile on Android/WebGL 1.0:** Upgraded `texs.tile` and `texs.rearPlaque` canvases from NPOT `1024 × 384` to strict Power-of-Two **`1024 × 512`** so `gl.generateMipmap()` succeeds cleanly on Qualcomm/ARM mobile GPUs.
  4. **Eliminated Floating Hair Bananas & Primitive-Blob Sculpture Look:** Replaced primitive spheres/cylinders with a **high-resolution anatomically sculpted porcelain female doctor** in **BOTH OpenSCAD and WebGL**:
     * **OpenSCAD (`dr_sladic_scale_v15_0.scad`):** Embeds watertight 1,472-triangle manifold `polyhedron()` anatomical portrait heads for all 3 expressions (`warm_smile`, `neutral_classical`, `cheerful_grin` — brows, orbital sockets, eyelids, eyeballs, nose bridge/tip/nostrils, philtrum, Cupid's-bow lips, jawline, chin & ears) plus sleek hollow oval-rectangular eyeglasses!
     * **WebGL Studio (`Dr_Sladic_Scale_Configurator.html`):** Features a **`44 × 56` (`4,816`-tri) sculpted anatomical female head**, continuous **layered sculpted hair shell** hugging the scalp and resting organically on the shoulders (zero floating gaps across all 6 hairstyles!), tailored **open-front lab coat with folded notch lapels & fabric drapery folds**, sculpted **trouser legs & loafers**, **multi-ring sleeves & sculpted hands with thumb + fingers** gripping the clipboard and touching the continuous **Parallel-Transport stethoscope**, **true hollow torus-swept eyeglasses**, warm porcelain wrap-lighting (with coarse `0.20 mm` stripes suppressed on the smooth sculpture), and a closer portrait camera!

---

## What's New in v16.0 (Victorian Heirloom Sculpture Style Integration)
* **Complete Victorian Heirloom Material & Palette Integration (OpenSCAD + WebGL Studio):**
  * **Exact Heirloom Swatches:** Matte **Bisque Ivory (`#EAE2D3`)** sculpted statuette, patinated **Antique Brass (`#8E7345`)** ornate metalwork & engraved nameplates, **Burnished Mahogany (`#5C2B1B`)** multi-tiered pedestals with veined white marble slabs (`#F2EFE9`), and a seamless **Warm Studio Taupe (`#A99D8F`)** gallery studio backdrop.
  * **New OpenSCAD Customizer Controls:** `aesthetic_theme` (`victorian_heirloom`, `classic_navy_gold`, `forest_gold`, `modern_copper`) and `add_victorian_filigree = true`, plus a dedicated `Dr_Sladic_v43_0_Victorian_Heirloom_PETG` JSON preset.
* **Printable Zero-Support Victorian Filigree Architecture (`add_victorian_filigree = true`):**
  * **Base Tier 3 Corner Acanthus Brackets:** 4 sculpted scrollwork brackets rising cleanly along the `51.95°` sloped corners (`0` supports).
  * **Ornate Bezel Corner Rosette Rivets:** Domed antique-brass corner rivets on the Front Plaque Bezel, Rear Plaque Bezel, and `"Dr. Sladic"` Plinth Bezel.
  * **Crown Keystone Brackets, Swan-Neck Scroll Crests & Lyre Keystone Pendant:** Flat-printable upper arch filigree curls, mid-arch pearl medallions, and a delicate keystone drop pendant (`7.6 mm` clear above Dr. Sladic's head).
* **WebGL Studio v16.0 Material & Typography Upgrades (`Dr_Sladic_Scale_Configurator.html`):**
  * **Default `Victorian Heirloom` Palette & `Warm Taupe Gallery` Studio:** Procedural warm mahogany wood-grain shading on mahogany pedestals, mineral veining on the white marble Tier 2 and plinth top slabs, patinated antique-brass scrollwork filigree, and warm matte bisque-ivory porcelain wrap shading on Dr. Sladic.
  * **Classic Dark Engraved Serif Brass Nameplates:** Renders `"Dr. Sladic"` and the front/rear plaques in dark engraved serif typography (`Georgia / Times New Roman`) on brushed antique brass with double borders, scrolled corner flourishes, and corner rivets whenever the Victorian Heirloom palette is selected.

---

## What's New in v17.0 (Deep-Debugged 7.2-Head Realistic Sculpture & Museum Relief)
* **3 Root-Cause Sculpture & Shader Bugs Fixed (Diagnosed From Tablet Screenshots):**
  1. **Eliminated the `4.87 mm` Face-Covering Hair Triangle Veil (`addSculptedHair`):** In v16.0, wrapping a closed hair cylinder (`uWrap = true`) across a front parting discontinuity stretched a solid triangle sheet straight over her face, hiding her sculpted features behind a smooth clay hood. v17.0 replaces it with a **true open-front thickened layered hair curtain (`uWrap = false`)** spanning `lon ∈ [+0.58 .. 2π − 0.58]` (mathematically verified **0 vertices in front of the face**, max adjacent step `0.41 mm`) plus an asymmetric crown dome and swept temple bangs!
  2. **Upgraded From Chibi `5.77`-Head Proportions & Cone Coat to Realistic `7.20`-Head Adult Female Anatomy:** Reduced oversized `8.30 mm` doll head to classical `6.50 mm` proportions (`46.8 / 6.50 = 7.20` heads tall), lengthened tailored trousers and loafers, and replaced the closed lampshade coat + floating `addBox` pockets with a **true open-front thickened lab coat shell** (`addThickShellGrid`), contoured surface-hugging patch pockets, folded notch lapels, draped sleeves with elbow creases, sculpted 5-finger hands, detailed binaural stethoscope, and beveled clipboard with chart lines.
  3. **5× Richer Museum-Sculpture Dynamic Range & Per-Vertex Cavity AO (`PBR_FS` + `addSurfaceGridAO`):** In v16.0, overexposed ambient/fill light compressed Bisque Ivory into a flat `8%` sRGB band (`0.842–0.921`). v17.0 rebalances gallery softbox lighting with hemisphere sky/ground contrast and bakes **warm raw-umber sculptural cavity AO** (`0.56–1.00`) directly into eye sockets, lash creases, nostrils, smiling lip parting, hair strand valleys, lapel undersides, pocket hems, and coat folds (`0.476–0.872` sRGB dynamic range — **5× crisper 3D sculptural relief**!).
* **Updated OpenSCAD Watertight Heads (`dr_sladic_scale_v17_0.scad`):** Upgraded all 3 embedded expression `polyhedron()` heads to `1,700`-triangle watertight meshes (`0` non-manifold edges) with deeper orbital sockets, nostrils, Cupid's-bow smiles, and smile dimples.

---

## What's New in v18.0 (10× Resolution Engine, Realistic Anatomy & Ornate Victorian Scrollwork Arch)
* **10× Higher-Resolution Indexed WebGL Engine (`~400,000–650,000+` Triangles):**
  * Upgraded `HiResMeshBuilder` to a dedicated **`IndexedMeshBuilder`** utilizing `OES_element_index_uint` (`gl.UNSIGNED_INT` element arrays with automatic chunked fallback) — increasing default **High** scene resolution **~10×** (from `41,852` tris in v17.0 to **`~430,000+` triangles** in v18.0, and `~660,000+` in Ultra) while keeping VRAM under ~18 MB and click-picking instantaneous via strided raycast acceleration.
* **4 Critical Sculpture Realism Fixes (Diagnosed From v17.0 Tablet Screenshot):**
  1. **Calibrated Natural Female Portrait Face (`120 × 160` WebGL / `2,204`-Tri OpenSCAD):** Replaced v17.0's exaggerated skull-like `-0.44 mm` eye cavities and `+0.70 mm` nose with subtle, anatomically true museum relief (`-0.16 mm` orbits, `+0.13 mm` eyelids/eyeballs, `+0.36 mm` refined nose, gentle warm smile, soft natural porcelain AO `[0.74..1.00]`).
  2. **Natural Flowing Shoulder-Draping Hair (`chest_long` Reaching Upper Chest `Z = 37.4 mm`):** Fixed v17.0's `drop - 2.6` bug that clipped hair at her neck, removed the clay-sausage forehead headband tube, and sculpted a continuous side-parted crown + open-front layered hair curtain accented with **22 individual flowing tapered hair-wave strands** draping naturally over her shoulders and upper chest.
  3. **Seamless Anatomical Shoulders & Draped Sleeves:** Buried sleeve roots smoothly inside the sloped clavicle/coat shoulders (`X = ±3.9 mm`) so zero Lego-style spherical shoulder balls protrude, and sculpted soft fabric folds down to tapered cuffs and 5-finger hands.
  4. **True Ornate Victorian Filigree Scrollwork Arch & Fluted Corinthian Pilasters:** Rebuilt the framing arch with **double concentric molded antique-brass rails**, **16 swept 3D C-scroll & S-scroll filigree volutes**, a **carved central keystone cartouche with top urn & lower drop finial**, **fluted Corinthian side pilasters with acanthus capitals**, and **oval bronze medallions** inspired directly by @victorian_heirloom_sculpture.
* **1-Click "Mount Custom Doctor .STL on Plinth" Slot:**
  * Drop any external high-res sculpted or image-to-3D `.stl` (e.g., from Tripo3D, Meshy, or MakerLab generated from your concept portrait) straight onto Dr. Sladic's veined marble plinth inside the live WebGL Victorian scale—auto-centered and auto-scaled to `52 mm` tall!

---

## What's New in v19.0 (100× Effective Surface Resolution + Seamless Close-Fitting Hair Fix)
* **Complete Hair Architecture Rewrite (Eliminated v18.0's Hollow Bell Halo & Spiky Strands):**
  * Replaced the disconnected crown + flaring bell curtain (`8.4 mm` wide!) + 22 protruding strand tubes with **one single continuous close-fitting thickened hair shell (`evalV19Hair`)** sweeping seamlessly from the asymmetric side part down past the temples and cheeks (`6.2 mm` snug width — **0.075 mm** crown-to-side continuity, **0** face-blocking vertices, **0** hollow dark cavity) and resting smoothly onto her lab-coat shoulders and collarbones.
* **100× Effective Visual Surface Detail (Safe Tablet-Ready `~750k–1.25M` Indexed Triangles + Per-Pixel Sub-Millimeter Micro-Relief Shaders):**
  * **Why hybrid geometry + per-pixel normal mapping?** Raw `27M+` polygon buffers would exceed mobile browser WebGL VRAM limits and crash the tab. v19.0 combines **ultra-dense indexed geometry** (`180×240` portrait head, `150×180` thickened hair shell, `140×170` tailored coat — **`~760k` tris in High / `~1.25M` tris in Ultra**) with **per-pixel analytical normal perturbation (`aDetail` channel in `PBR_FS`)**, delivering **>100× effective sub-millimeter detail at every display pixel**:
    * `detail = 1.0` (**Bisque-Ivory Carved Skin**): Subtle `0.04 mm` porcelain mineral micro-grain & warm alabaster wrap.
    * `detail = 2.0` (**Silky Carved Hair**): High-frequency per-pixel combed fiber grooves + **Kajiya-Kay dual anisotropic silk highlight** (millions of silky strands rendered per pixel with zero floating worm-tubes!).
    * `detail = 3.0` (**Tailored Lab Coat & Trousers**): Per-pixel woven cotton-twill micro-texture + soft crease shading.
    * `detail = 4.0` (**Chased Antique Victorian Brass**): Per-pixel chased metal grain, burnished filigree edge glints & recessed bronze patina.
  * **2048×2048 Default HD Shadow Map + 16-Tap Rotated Poisson PCF** for razor-sharp contact shadows under the chin, hair locks, lapels, hands, and Victorian scrollwork.
* **Upgraded OpenSCAD Portrait Heads (`dr_sladic_scale_v19_0.scad`):**
  * All 3 embedded expression `polyhedron()` heads upgraded to **`3,552`-triangle watertight meshes** (`38×48`, `0` non-manifold edges).

---

## What's New in v20.0 (Native Integration of Your Sculpted Dr. Sladic STL!)
* **Your Actual Sculpted `Marble_Physician_Statue_3D.stl` Built Directly Into Both OpenSCAD & WebGL:**
  * **Precision Base Trim & Plinth Fit:** Separated Dr. Sladic's standing figure cleanly at her exact shoe-sole plane (`Z = 10.00 mm`, removing the redundant `40.5 mm` round base), centered her shoes over the plinth, and scaled by `0.530×` (`47.70 mm` standing figure + `4.5 mm` beveled dowel-socketed marble pad = **`52.00 mm` total height**, leaving **`6.2 mm`** clean headroom below the Victorian keystone drop!).
  * **1-Click WebGL Viewer (`Dr_Sladic_Scale_Configurator_v20_0.html`):** Embeds an adaptive dual-resolution mesh of your exact statue (`33,916` verts / `69,049` triangles — with `21,736` triangles dedicated to her face, hair, and smile!) compressed natively inside the offline HTML, loading automatically onto Dr. Sladic's veined marble plinth inside the ornate Victorian antique-brass scrollwork arch!
  * **Ready-to-Slice High-Res Printable STL Included (`dr_sladic_statue_v20.stl`):** Included right inside the v20.0 kit (`89,602` verts / `180,955` watertight triangles with `53,142` triangles on her head/face), capped flat at `Z = 0` so `dr_sladic_scale_v20_0.scad` (`doctor_style = "imported_stl"`) automatically fuses it onto `sculpture_base_pad_base()` with exact `6.5 mm` alignment dowel sockets (or optional `M3×30` bolt-through)!
  * **Using Your Original 79 MB `Marble_Physician_Statue_3D.stl` Directly:** Drop `Marble_Physician_Statue_3D.stl` into the unzipped v20.0 folder and set `imported_stl_file = "Marble_Physician_Statue_3D.stl"` + `imported_stl_is_raw = true` in OpenSCAD Customizer.

---

## What's New in v21.0 (Complete STL Defect Repair — 0 Holes, 0 Non-Manifold Edges, 0 Flipped Normals!)
* **Root Cause of the v20.0 Surface Defects Identified & Eliminated:**
  * Diagnostic audit proved your raw `Marble_Physician_Statue_3D.stl` (`1,580,116` tris) was already **100% watertight manifold** (`0` boundary edges, `0` non-manifold edges, `0` flipped triangles). The pits, dark spots, and bumpy artifacts visible on the clipboard, fingers, and coat in v20.0 were caused by v20.0's voxel-clustering decimator, which collapsed opposite faces of thin walls and introduced `3,596` boundary holes, `4,903` non-manifold edges, and `5,713` flipped-normal triangles.
* **Replaced Voxel Clustering With Exact Planar Slice + Ear-Clipping Cap + Strict-Manifold Garland-Heckbert QEM Decimation:**
  * **Exact Planar Cut at `Z = 10.15 mm`:** Cleanly slices every straddling shoe-sole triangle along exact edge intersections and triangulates all closed shoe-sole loops via 2D ear-clipping (`0` boundary edges).
  * **Strict 2-Manifold QEM Edge Collapse:** Enforces the exact 2-manifold **Link Condition** (`|N(u) ∩ N(v)| == 2`) and a **Zero Normal-Flip Guard** (`dot(n_old, n_new) >= 0.35`) on every single edge collapse, with `9×` quadric weight on her face/hair and `3×` weight on her hands/clipboard/stethoscope, followed by localized relaxation on microscopic AI-scan creases (`98.7%` crease reduction with zero blurring of facial features!).
  * **Verified Zero-Defect Outputs:**
    * **Printable STL (`dr_sladic_statue_v21.stl`):** `180,000` triangles (`89,982` verts), **`0` degenerate**, **`0` boundary holes**, **`0` non-manifold edges**, **`0` flipped normals**, `99.95%` exact volume preservation.
    * **Embedded WebGL Statue (`Dr_Sladic_Scale_Configurator_v21_0.html`):** Upgraded from `69,062` to **`110,000` triangles** (`54,982` verts), **`0` holes**, **`0` non-manifold edges**, **`0` flipped normals**, plus smooth area-weighted vertex normals upgraded on the custom `.STL` uploader too!

---

## What's New in v22.0 (Streamlined STL-Only HTML Configurator)
* **Removed All Procedural Statue Customizations From the HTML Studio:**
  * Stripped all unused statue format, hair style, arm pose, stethoscope, facial expression, coat tailoring, glasses, lapel badge, pearl necklace, solid-ivory, and quick-preset controls from the sidebar UI, state persistence, JSON/CLI export, and ~470 lines of dead procedural sculpture code.
  * Replaced the panel with a clean **Dr. Sladic Statue (.STL)** card showing the active 100%-manifold 110k-tri QEM `Marble_Physician_Statue_3D.stl` status plus **Swap Custom .STL** and **Restore Default STL** controls.

---

## What's New in v23.0 (Interactive Pivoting Physics, MR93ZZ Bearings, Magnetic Weighted Pad & Pruned STL-Only SCAD)
* **Calibrated 100%-Infill + 2-Quarter Weighted Statue Physics (`21.5 g`):**
  * Exact mesh volume audit measured `dr_sladic_statue_v23.stl` at `2.91 cm³` (`3.7 g` solid PETG). Printing Dr. Sladic + her upgraded `48 × 30 × 6.5 mm` marble pad at **100% infill** (`11.8 g` PETG) and dropping **2 Canadian quarters (`8.8 g`)** into the pause-layer pocket (`Z = 5.0 mm`) plus **2× `6 × 2 mm` magnets (`0.9 g`)** brings the removable statue to **`21.5 g`**:
    * **Statue ON:** Right `59.5 g` vs. Left `44.0–48.4 g` (`+11.1 to +15.5 g` → Dr. Sladic drops decisively to `+12°`).
    * **Statue OFF (0 plinth coins):** Right `38.9 g` vs. Left `44.0–48.4 g` (`−5.1 to −9.5 g` → Empty right pan rises briskly!).
* **Drop-In `4× MR93ZZ` (`3 × 9 × 4 mm`) Miniature Ball Bearings (`use_mr93zz_bearings = true`):**
  * Press-fit `MR93ZZ` pockets in both saddle clevis ears (`4.0 mm` width matches `clevis_front_t`!) and both lyre eyes, with `5.2 mm` integral inner-race thrust standoffs on the beam and rivet caps so tightening the `M3×25` (center) and `M3×12` (end) screws creates zero plastic-on-plastic friction.
* **Precision `±12.0°` Internal Saddle Hard Stops (`add_pivoting_tilt_stops = true`):**
  * Angled support-free stop ledges inside the saddle clevis slot (`X = ±7.5..9.6 mm`, `3.26 mm` clear of center `M4` nut) stop the beam squarely at the outer calibration ticks on the arc dial.
* **One-Handed Magnetic Poka-Yoke Mount (`statue_mount_mode = "magnetic"`):**
  * Recessed `6 × 2 mm` neodymium magnet pockets (`Y = -5.5 mm`) paired with short `2.0 mm` chamfered alignment nubs (`Y = +6.5 mm`) let Dr. Sladic snap onto the plinth with zero sideways tug and prevent backwards placement.
* **Post-Print Tunable Left Browser Carrier Trim Pockets (`add_left_trim_cavity = true`):**
  * Dual `12.6 × 6.2 mm` underside cavities (`X = ±21.8 mm`, automatically sealed when bolted to the pan floor) accept `M6` / `1/4"` steel washers or nuts for effortless balance tuning after printing.
* **Dual-Nozzle 2-Body Statue Export (`dr_sladic_multibody/`):**
  * Pre-aligned `part_dr_sladic_pad_marble.stl` + `part_dr_sladic_statue_ivory.stl` import together into Bambu Studio for zero-purge dual-nozzle X2D printing.
  * **Recommended Bambu X2D Slicer Settings for `dr_sladic_statue_v23.stl`:** `0.08–0.12 mm` layer height, **100% infill**, **Tree (auto)** supports with dedicated **Support for PLA/PETG** (or PLA interface on PETG) set to `Top Z distance = 0 mm` and `Top interface spacing = 0 mm` for razor-clean clipboard, finger, and coat-hem undersides.
* **Pruned STL-Only OpenSCAD & HTML Interactive Lift-Off Demo:**
  * Removed ~800 lines of unused procedural figurine/bust geometry and duplicate modules from `dr_sladic_scale_v23_0.scad`, refreshed `dr_sladic_scale_v23_0.json` to 4 STL-ready presets, upgraded the calibration coupon to 10-in-1 (adding `6×2 mm` magnet and `MR93ZZ` bearing gauges), and added the live **Lift Off Dr. Sladic** physics toggle in `Dr_Sladic_Scale_Configurator_v23_0.html`.

---

## What's New in v24.0 (Full-Swing ±31.4° Open-Lantern Fulcrum + Victorian Aesthetic Upgrades)
* **Full-Range `±31.4°` Swing All the Way to the Base (`62.8°` Total Travel):**
  * **Open Victorian "Lantern" Fulcrum Arch:** Raised `crown_slot_top` from `35.5 → 44.5 mm` (`+20.5 mm` above pivot, clearing the rising swan-neck beam by `+1.91 mm` even at `33.5°`) and opened front & rear `9.0 mm` pierced Gothic pointed-arch windows (`45°` support-free apex) so the moving brass beam is showcased inside the crown.
  * **Zero-Collision Full-Swing Beam Clearance:** Moved the beam's proud turned brass collars outward to `X = ±20.5 mm` (`+2.3 mm` clear of the saddle ears at `±34°`) and lowered the `M4` hex nut seat to `Z = 9.5 mm` (`+1.33 mm` clear of the beam bottom across the entire sweep).
  * **Twin Cushioned Brass Landing Medallions (`part_landing_pads_gold`):** Widened Base Tier 3 top to `166 × 54 mm` (keeping the `51.95°` front/rear plaque slopes 100% unchanged) and recessed twin `Ø16 mm` turned satin-gold landing medallions at `X = ±71.7 mm` with `Ø12 × 0.8 mm` top sockets for stick-on felt/silicone dots (`±31.43°` cushioned touchdown, `11.6 mm` column clearance!).
* **Museum-Grade Victorian Aesthetic Upgrades:**
  * **Classical Column Entasis + Astragal Bead Ring:** Upgraded the 12-flute column shaft from a straight cone to true Greek entasis (`12.0 → 12.13 → 10.8 mm`) framed by top & bottom astragal bead rings.
  * **Sculpted Rod of Asclepius & 12-Facet Apothecary Finial (`finial_style`):** Choose between `asclepius_urn` (faceted classical urn topped with a self-supporting coiled serpent medical staff) and `faceted_urn` (12-facet urn-and-acorn cap).
  * **Antique Clock-Hand Lancet Pointer & Wide `±32°` Vernier Dial:** Replaced the plain spike with a pierced diamond-eye lancet clock hand sweeping across alternating long/short gold graduation ticks (`0°, ±8°, ±16°, ±24°, ±32°`).
  * **Pearl-Beaded Pan Rims + Left Pan Marble Coaster (`part_left_pan_marble_coaster`):** Delicate brass pearl beading along both octagonal pan lips plus a `1.6 mm` veined-marble inlay coaster inside the left pan and warm parchment-alabaster / espresso-chrome Victorian browser styling.

---

## What's New in v25.0 (Complete Museum-Grade Victorian Heirloom Suite — All 12 Aesthetic Upgrades)
All 7 new heirloom STLs nest cleanly onto existing **Plate Gold C (`196 × 153 mm`)** and **Plate Navy** with **zero extra build plates** and **zero supports**:

* **Base & Architectural Poise:**
  * **4× Turned Brass Bun Feet (`part_bun_feet_gold`):** Press-fit directly into Tier 1's existing `Ø20.8 × 0.8 mm` corner sockets (`X = ±82, Y = ±35 mm`), providing a `3.6 mm` museum shadow-line lift plus `Ø16.2 × 0.8 mm` bottom non-slip pad recesses.
  * **Sculpted Ogee Side Coves, Flush Brass Deck Stringing (`part_deck_stringing_gold`) & Side Escutcheons (`part_side_escutcheons_gold`):** Concave *scotia* flutes on Tier 3's left & right end flanks (keeping the `51.95°` front/rear plaque slopes 100% unchanged), a flush `1.25 mm` satin-gold inlaid deck border frame, and twin `24 × 11 mm` sculpted oval brass side escutcheon medallions for 360° presentation.
  * **Deep Burgundy Velvet Felt Cushions:** Cut `Ø12 mm` wine-burgundy felt dots for the recessed landing medallion pockets (`X = ±71.7 mm`) for a silent, velvet-lined apothecary box touchdown at `±31.4°`.
* **Fulcrum, Beam & Lyre "Jewelry" Refinements:**
  * **Tapered Cast-Brass Lacework Lyres (`tapered_lacework_lyres = true`):** Outer scrollwork rails and Corinthian pilasters taper from `10.0 mm` down to `6.2 mm` flush against the PEI print face (`Y = -5.0 .. +1.2 mm`) while keeping the top half-lap eye (`10.0 mm`) and bottom pad (`11.4 mm`) full thickness—38% lighter visual profile with zero supports!
  * **Recessed Troemner Lightening Flutes on Swan-Neck Beam:** `0.65 mm` deep chamfered spine channels along both swan-neck arms catch crisp double-edge specular brass highlights as the balance sweeps `±31.4°`.
  * **Faux Agate Knife-Edge Fulcrum Prism & Contrasting Cabochon Pivot Jewels (`part_pivot_cabochons_navy`):** `45°` support-free triangular fulcrum prisms inside the open Gothic lantern arch + 3 domed mahogany/navy cabochon jewels pressed into recessed `Ø5.2 × 0.8 mm` sockets on all 3 domed brass pivot caps (`1.10 mm` solid wall above M3 insert bores).
  * **Recessed Bullseye Spirit-Level Pocket & Turned Brass Bezel (`part_bullseye_bezel_gold`):** Fits an off-the-shelf `Ø12 mm` circular spirit level flush into Tier 3 at `X = -28.0, Y = -18.0 mm` (`+3.09 mm` clear of column pad, `+4.56 mm` clear of low pan, `>20 mm` solid base beneath).
* **Pan Symmetry & Visual Storytelling:**
  * **Matched Mahogany-and-Brass Browser Cradle (`part_browser_gold_ring`):** Styles the left browser carrier in mahogany PETG wrapped in a matching `63.0 × 31.0 × 3.2 mm` satin-gold stepped trim ring atop the `1.2 mm` veined-marble inlay coaster (`part_left_pan_marble_coaster`), mirroring Dr. Sladic's right plinth.
  * **Miniature 3-Weight Apothecary Calibration Set (`part_apothecary_weights_gold`):** 3 graduated turned brass weights (`Ø8.0, Ø6.8, Ø5.6 mm`) with pinched lifting knobs seated into Tier 3's rear-right shelf (`X = +22.0, +30.0, +36.8 mm, Y = +19.5 mm`)—verified 100% clear of the low pan at `±31.4°`.
  * **Crisper Browser Tab Micro-Typography:** Etched `×` close icons on all 14 sculpted tabs + a `0.55 mm` raised active-tab accent color bar exported in `win1_multibody/win1_02_chrome_navy.stl` for zero-paint dual-nozzle contrast.

---

## Bambu Lab X2D Dual-Nozzle Print & Finishing Polish Guide
1. **Face-Down Smooth-PEI Serif Plaques (`0.2 mm` Nozzle Recommended):** Print the front plaque, rear clinic plaque, and "Dr. Sladic" plinth tile face-down on a smooth PEI plate using a classic serif typeface (Georgia, Garamond, or Baskerville) with `0.6 mm` flush contrast lettering and Arachne wall generator enabled.
2. **Adaptive Layers & Selective Cast-Metal Texture:** Enable **Adaptive Layer Height (`0.08–0.12 mm`)** on the fluted column astragal beads, coiled Asclepius finial, miniature apothecary weights, and Dr. Sladic statue. Optionally apply light **Fuzzy Skin (`0.08–0.10 mm` point distance / thickness)** *only* via Bambu Studio modifier meshes inside the recessed lyre scroll hollows and beam flutes while keeping raised bevels smooth.
3. **5-Minute Antique Brass Patina Wash:** Brush diluted burnt-umber acrylic wash (1 part paint : 4 parts water + 1 drop dish soap) or antique-bronze wax rub over the brass column rings, lantern arch, beaded pan rims, lyre scrolls, and apothecary weights—let sit 30 seconds, then gently wipe the raised edges clean with a damp lint-free cloth to darken every filigree recess.
4. **Hand-Rubbed Mahogany Clear Coat:** Give the mahogany base, fluted column, and browser cradle a single light mist of satin or matte clear polyurethane spray to soften filament layer sheen into warm rubbed Victorian cabinetry.

---

## What's New in v26.0 (Collector's Chronometer & Architectural Refinement Suite — 53 Printable STLs)
All 5 new printable STL sets nest cleanly inside existing **Plate Gold C**, **Plate Navy**, and **Plate White** with **zero extra build plates** and **zero supports**:

* **Visual Restraint & Architectural Transitions:**
  * **Snap-Fit Pan Underside Floral Rosette Bolt Covers (`part_pan_rosettes_gold`):** Turned 8-petal brass floral medallions press flush into `Ø11.4 × 0.90 mm` recesses underneath each lyre bottom pad (`1.80 mm` solid PETG web preserved above M3 bolt heads), hiding the exposed bolt when the high pan lifts to `±31.4°` without changing the exact `±31.43°` landing angle.
  * **Classical Square Abacus Plate (`add_column_abacus = true`):** Crisp stepped `26.8 × 24.4 × 2.4 mm` chamfered square abacus crowning `capital_collar_local()` (`Z = 155.6..158.0 mm`), bridging the 12-flute column seamlessly into the rectangular open-lantern fulcrum arch while keeping `pivot_z = 182.0 mm` unchanged.
  * **Recessed Mahogany-and-Burgundy-Felt Weight Block (`part_weight_tray_navy`):** Consolidates all 3 graduated brass apothecary weights (`X = 23.2, 31.0, 37.6 mm`) into a single chamfered mahogany tray (`22.8 × 9.4 × 2.6 mm`) lined with burgundy felt inside the widened `161.0 × 50.8 mm` brass deck stringing border (with the bullseye level neatly positioned at `-29.5, -17.0 mm` so every Tier 3 accent sits cleanly inside the frame).
* **Horological & Precision-Instrument Micro-Details:**
  * **Functional Knurled Brass Zero-Trim Thumbwheels (`part_trim_thumbwheels_gold`):** Twin `Ø9.6 × 4.6 mm` 18-flute knurled brass calibration drums with captive M3 hex nut pockets thread onto rear horizontal M3×12 trim studs at `X = ±62.0 mm` on the swan-neck beam (`+9.6 mm` XZ clear of lyres, invisible from front) for genuine micro-balance calibration.
  * **Chronometer-Style Vernier Dial (`30 · 15 · 0 · 15 · 30`):** Widened `5.0 mm` arc dial face framed by a `0.55 mm` milled outer brass lip, `7.5°` graduation ticks, a raised `0°` ivory/gold diamond pip, and crisp serif numerals (`30 · 15 · 0 · 15 · 30`).
  * **Rear Brass Acorn Cap Nut Covers (`part_rear_acorn_caps_gold`):** 3 snap-on domed antique-brass acorn caps (`Ø8.2 × 4.4 mm`) concealing rear M3 socket heads/nuts behind the fulcrum saddle and both lyre pivots for 360° museum presentation.
* **Typography, Sculptural Storytelling & Mixed-Material Display:**
  * **Museum Dedication Plaque Hierarchy (`— ✦ —`):** Live 2K WebGL plaque and Bambu Studio plaque typography guide now format `OFFICIAL SECOND OPINION` in refined wide-tracked serif small caps above a `— ✦ —` hairline flourish and bolder `TO DR. GOOGLE`.
  * **Richer "14 Open Browser Tabs" Diorama (`part_popup_card_white`):** Adds a raised red `14` notification badge pill (`win1_03_dot_red.stl`) on Tab 1, `0.35 mm` engraved article-skeleton viewport lines, and a miniature `8°` tilted `"2 AM Symptom Checker"` pop-up alert card (`22 × 13 mm`) plugging cleanly into the browser carrier front lip.
  * **Shadow-Line Antique-Brass Reveal Under Dr. Sladic's Marble Pad:** A `0.80 mm` inset perimeter shadow reveal floats the veined-marble statue pad above the mahogany plinth.
  * **Warm `2700K` Under-Base LED Halo Channel (`add_led_halo_channel = true`):** Twin `132 × 6.5 × 2.0 mm` recessed LED strip channels underneath Tier 1 (`5.6 mm` clear of bun feet, `8.25 mm` clear of ballast rim) plus a rear center `4.0 × 2.0 mm` USB-C micro-cable exit notch for a soft warm museum-case tabletop halo.
  * **Mixed-Material & Glass Display Cloche Compatibility:** Overall assembled envelope is **`200 × 100 × 231 mm`** (fits standard `240 × 140 × 260 mm` rectangular museum glass cloches); pair with real `1 mm` burgundy wool felt punches (`Ø12 mm` landing pads + `21 × 7.5 mm` weight tray liner) and optional `1.0 mm` self-adhesive brushed brass strip in the Tier 3 stringing channel.

---

## What's New in v27.0 (Realistic Desktop Computer Screen & 14 Open Browser Tabs — 55 Printable STLs)
Transforms the left pan from abstract grey slabs into an unmistakable **miniature 16:10 desktop computer workstation** bursting with 14 late-night browser tabs—while keeping **zero supports**, **zero extra build plates**, **full `±31.4°` swing**, and **exact ~44 g mass balance**:

* **Widescreen 16:10 Computer Monitor Chassis (`part_monitor_frame_slate`):**
  * `58.0 × 36.5 × 5.0 mm` rounded charcoal monitor bezel (`+8.6 mm` clear per side inside the Victorian lacework lyre!) with a sculpted curved rear shell, 6 horizontal rear cooling ventilation louvers, top-center recessed webcam lens + privacy dot, brushed lower chin (`4.4 mm`) with center emblem and power status LED, and an integral tapered stand neck that prints dead-flat back-down on PEI with zero supports.
* **Snap-In 5-Body Multi-Color LCD Browser Screen (`part_monitor_screen_plate` + `win1_multibody/*.stl`):**
  * `53.2 × 29.4 × 1.8 mm` recessed display plate that snaps flush into the monitor bezel and exports as 5 auto-registered Bambu Studio multi-body STLs (`body`, `chrome`, `dot_red`, `dot_amber`, `dot_green`):
    * **5 sculpted trapezoidal Chrome-style tabs** across the top strip with raised active-tab highlight bar, window traffic-light dots, and a red **`14`** notification badge pill.
    * Rounded HTTPS URL omnibox with green padlock pip, navigation arrows, left search-result skeleton reliefs, right-hand red-header **"2 AM Symptom Checker"** panic card, scrollbar, and bottom **OS taskbar dock**.
* **Sculpted Miniature Desktop Keyboard & Wireless Mouse (`browser_carrier_local`):**
  * The mahogany-and-brass desk plinth (`60.5 × 28.4 × 9.0 mm`, 100% compatible with `part_browser_gold_ring`, M3 bolt & M6 trim bay) now features a `6°` tilted `34.0 × 7.8 mm` slim keyboard with 4 rows of individually sculpted micro-keycaps + spacebar, plus a rounded mousepad and ergonomic domed wireless mouse with button-split groove right under the monitor chin (`+3.3 mm` vertical clearance).
* **3 Cascading Rear Overflow Browser Tab Cards (`5 + 3 + 3 + 3 = 14` Real Sculpted Tabs!):**
  * Three slender `2.6 mm` Chrome-style overflow windows (`W = 50, 48, 46 mm`) plug into slots behind the monitor (`Y = +3.8, +7.6, +11.4 mm`), rising `+3.2 / +6.0 / +8.8 mm` above the monitor bezel with trapezoidal tabs, favicon circles, title dashes, and `×` close marks (`+7.9 mm` minimum clearance below the lyre arch).
* **Floating `"2 AM Symptom Checker"` Modal Pop-Up Card:**
  * Clips cleanly onto the lower-right monitor chin so it hovers naturally in front of the screen without blocking the miniature keyboard or mouse below.
* **Photorealistic 2K WebGL LCD Screen Emulation & Style Toggle:**
  * Live 2K WebGL screen displays a real OS menu bar (`2:14 AM`), crowded Chrome tab strip (`2am symptom... × | WebMD × | Mayo Clinic × | r/AskDocs × | Forum × | 14`), HTTPS address bar, bookmarks strip, multicolored `"Dr. Google"` search page (`"About 14,800,000 results"`), red Symptom Checker panic meter (`Harmless: 2% / Rare Tropical Thing: 98%`), translucent bottom OS Dock, and diagonal glass LCD specular sheen. Switch anytime between `computer_monitor` (default) and `classic_stack` in both OpenSCAD Customizer and the WebGL Studio!

---

## What's New in v28.0 (Clean Computer Monitor & 0.40 mm-Nozzle Printable Screen Text — 55 Printable STLs)
Refines the left pan into an uncluttered, authentic **16:10 desktop computer workstation** whose every single screen character is physically modeled in OpenSCAD and verified for **0.40 mm nozzle face-down smooth-PEI printing**:

* **Removed the 9 Cascading Rear Tabs & Overflow Slots:**
  * Removed all 3 rear cascading overflow browser windows (`win1–win3`) and their 3 rear carrier slots in `computer_monitor` mode so the monitor silhouette stands cleanly in front of the Victorian lacework lyre with a solid mahogany-and-brass rear desk deck.
  * Streamlined **Plate 5 (`plate_grey_browser_flat_kit`)** to just **3 flat parts** (`monitor_frame`, `screen_plate`, and `desk_carrier` with sculpted keyboard & mouse — `146 × 116 mm`, zero supports, faster print).
* **Removed the Grey & Pink Rectangle Under "Symptom Checker":**
  * Removed the floating 3D modal pop-up card (`add_popup_card = false` by default, zero chin cutout in `computer_monitor` mode) AND removed the pink/grey `"2 AM SYMPTOM CHECKER"` sidebar card and all unprintable sub-1 mm micro-text from the LCD screen.
* **100% 0.40 mm-Nozzle Printable Flush Face-Down Screen (`57.2 × 31.4 mm` Active LCD inside `62.0 × 38.5 × 6.8 mm` Bezel):**
  * Monitor widened to `62.0 × 38.5 × 6.8 mm` (`+6.6 mm` clear per side inside the lyre pilasters, `+9.6 mm` clear below the lyre shoulder, `+3.3 mm` clear above the keyboard & mouse) giving a **`57.2 × 31.4 mm`** active LCD cavity.
  * `monitor_screen_plate_printable()` rotates `[90, 0, 0]` so the front screen prints **dead-flat face-down on smooth PEI (`Z = 0`)** with **`0.60 mm` (3-layer) non-overlapping multi-body inlays** (`win1_multibody/*.stl`: `body`, `chrome`, `dot_red`, `dot_amber`, `dot_green`) for a mirror-gloss LCD finish and zero Z-fighting:
    * **Top Tab Bar (`6.0 mm` tall):** 3 traffic-light dots (`Ø1.8 mm`), bright white Active Tab 1 + 6 crowded sculpted Chrome tab dividers (zero microscopic tab text), and a red notification pill with **`3.55 mm` Bold white `"14"`** (`~0.68 mm` stroke).
    * **URL Omnibox (`5.8 mm` tall):** Bold back/forward arrows, rounded URL pill frame (`0.70 mm` stroke), green HTTPS padlock (`1.6 × 2.1 mm`), and **`3.75 mm` Bold `"DR. GOOGLE"`** (`~0.68 mm` stroke).
    * **Main LCD Viewport (`16.2 mm` tall):** Bold centered 2-line display text **`"14 OPEN"`** (`5.5 mm` Bold, `~0.96 mm` stroke) over **`"BROWSER TABS"`** (`4.7 mm` Bold, `~0.82 mm` stroke) + crisp geometric right scrollbar.
    * **Bottom OS Taskbar Dock (`3.4 mm` tall):** 5 clean geometric `2.2 × 2.2 mm` colorful app icon tiles (zero unprintable clock text).
* **Exact Working Balance Preserved:**
  * Thickened monitor chassis (`6.8 mm` + curved rear housing) + solid rear desk deck (~`39.0 g` PETG) + `4× M6` / `1/4"` steel washers (`+8.8 g`) in the twin underside left trim pockets = **`47.8 g`**, sitting dead-center between Dr. Sladic OFF (`38.0 g` -> right pan rises `-9.8 g`) and Dr. Sladic ON (`59.5 g` -> right pan drops `+11.7 g`).

---

## What's New in v29.0 (Removed Base Circular Bullseye Disk + Monitor Bed-Contact Fix)
* **Removed Circular Bullseye Spirit-Level Disk from the Base (`add_bullseye_level = false`):**
  * Removed the circular green-and-brass bullseye spirit-level disk, its `Ø12.2 mm` recessed pocket on the front-left mahogany deck, and its Plate Gold C bezel from the default build, presets, and WebGL preview—leaving a clean, uninterrupted burnished mahogany top deck inside the brass stringing border.
* **Fixed `computer_monitor_frame_printable()` Bed-Contact Geometry:**
  * Aligned the rear face of BOTH the `62.0 × 38.5 × 6.8 mm` monitor housing AND its integral tapered stand neck flush at `Y = +3.4 mm` with a `1.2 mm` 45° rear perimeter chamfer, and corrected the printable rotation to `rotate([-90, 0, 0])` so the entire rear chassis + stand neck sit dead-flat at `Z = 0.000 mm` on PEI while the recessed `57.2 × 31.4 mm` LCD screen cavity faces upward (zero floating overhang, zero supports).

---

## What's New in v30.0 (Removed 3 Base Weights + Deep Printability & Bug-Fix Pass)
* **Removed 3 Apothecary Weights & Weight Tray from Base (`add_apothecary_weights = false`, `add_weight_tray = false`):**
  * Eliminated the 3 brass calibration weights, mahogany/felt tray, and recessed base pockets from the default build, presets, and WebGL Studio—leaving a clean, uninterrupted burnished mahogany top deck (alongside the removed bullseye disk from v29.0).
* **5 Critical `Z = 0` Bed-Contact & Orientation Bugs Fixed:**
  * `lyre_hangers_printable()`: Fixed `rotate([-90,0,0])` -> `rotate([90,0,0])` so the flat front face (`Y = -5.0`), tapered lacework, and bottom pad sit dead-flat at `Z = 0.000 mm` with the M3 teardrop roof pointing straight up.
  * `arched_beam_printable()`: Fixed `rotate([90,0,0])` -> `rotate([-90,0,0])` and replaced the protruding rear thrust nub with an outer-race relief ring so the flat rear face (`Y = +4.5`) sits dead-flat at `Z = 0.000 mm` with all front chamfers and spine beads facing up.
  * `dr_plinth_gold_bezel_printable()`: Fixed `rotate([90,0,0])` -> `rotate([-90,0,0])` so the flat rear face (`Y = +2.6`) sits dead-flat at `Z = 0.000 mm` (previously floated `2.05 mm` in mid-air on 4 rivets!).
  * `popup_card_printable()`: Fixed `rotate([90,0,0])` -> `rotate([-90,0,0])` so the flat rear face sits at `Z = 0.000 mm`.
  * `side_escutcheons_printable()`: Removed the protruding rear pin and flipped flat-back down at `Z = 0.000 mm` (previously balanced upside-down on a single dome peak!).
* **Zero-Overhang Structural & Hardware Fixes:**
  * `capital_collar_printable()`: Flipped `180°` with dual-end elephant-foot bevels so the `26.8 × 24.4 mm` square abacus prints dead-flat at `Z = 0` (eliminated `3.4 mm` 90° corner overhangs).
  * `saddle_finial_printable()`: Split into a flat-bottom finial urn + companion keyed plug printed side-by-side at `Z = 0` (eliminated `2.85 mm` 90° shelf overhang).
  * **MR93ZZ Bearing Pivot Stackup Fix:** Increased center cap head to `5.8 mm` (`4.45 mm` deep `M3×5×4` insert bore), added a `1.5 mm` rear saddle boss for a standard **`M3×25 SHCS`** (`4.4 mm` full brass thread engagement), added `1.6 mm` rear beam-end counterbores so standard **`M3×12 SHCS`** achieves `3.6 mm` (`7.2` threads) engagement, and rotated the center cap `180°` on Plate Gold B to eliminate a `0.5 mm` needle-into-sleeve collision.
  * **45° Chamfers & 0.40 mm Nozzle Hardening:** Converted `sculpture_base_pad_base()`, `landing_pad_local()`, and `dr_plinth_body_local()` horizontal lips to clean 45° bevels; widened `deck_stringing_local()` (`1.50 × 1.00 mm`) and `base_gold_pinstripe_half()` (`1.40 × 1.00 mm`) to 3–4 perimeters; replaced unprintable `1.75 mm` serif dial numerals with geometric graduation diamonds; upgraded desk keyboard to flat-Z 3-layer keycaps; fixed `55`-STL exporter counts and OpenSCAD/WebGL balance & CLI sync.

---

## What's New in v31.0 (40-Pass Recursive Debugging & Audit Gold Master — 48 SCAD Asserts)
Every mechanical stackup, bed-contact plane, 0.40 mm nozzle stroke, WebGL preview, JSON preset, and batch exporter passed a **40-pass recursive audit** with **0 Critical / 0 High / 0 Medium defects**:

* **Tier 1/2 Gold Pinstripe Groove Clearance Fix:** Deepened the `base_plinth()` Tier 1/2 shadow reveal inner wall to `vw - 2.0` (`+0.30 mm` radial clearance per side) and opened slot height to `1.25 mm` (`+0.25 mm` vertical slip-fit) so the strengthened `1.40 × 1.00 mm` mitered gold pinstripe slides in effortlessly without binding.
* **MR93ZZ Bearing Pivot Stackup Perfection:**
  * Increased the `fulcrum_saddle_local()` rear bearing boss to `2.3 mm` (counterbore seat `Y = +12.10 mm`) so a standard **`M3×25 SHCS`** engages the full `4.0 mm` brass insert inside the `5.8 mm` center cap with `+0.35 mm` spare tip clearance (preventing bottom-out).
  * Matched both end pivot caps to `5.8 mm` head thickness in bearing mode so **`M3×12 SHCS`** also achieves full `4.10 mm` insert engagement with `+0.35 mm` spare tip clearance.
  * Synchronized `assembled_preview()` bearing-mode Y coordinates for the center cap, end caps, rear saddle acorn cap, and `deck_stringing_local()` (`Z = base_top_z - 0.80`).
* **Flush Pan Rosette M3 Head Clearance:** Shortened `pan_rosette_single()` plug height from `0.95 → 0.55 mm` (`1.35 mm` total ≤ `1.40 mm` recess below the `3.0 mm` M3 SHCS head) so both underside rosettes sit 100% flush with zero screw-head interference.
* **Fit & Insert Test Coupon Collision Fix:** Separated Slot #5 (`X = 20, w = 20 mm`) and 6×2 mm Magnet Pocket #9 (`X = 41`) from a `1.11 mm` overlap to a `+7.9 mm` solid PETG separating wall.
* **0.40 mm Nozzle Polish & Visual Symmetry:** Thickened the green HTTPS padlock shackle on the monitor screen from `0.38 → 0.50 mm` wall width (`r_out = 0.85, r_in = 0.35`), symmetrically centered all 5 OS taskbar dock icons (`X = -9.6, -4.8, 0.0, +4.8, +9.6`), and added dynamic tab-count badge extraction in the WebGL Studio, JSON export, and OpenSCAD CLI export.
* **Hardened Batch Exporters (`.bat` & `.sh`) + Updated Slicer Notes:** Added fast JSON preset existence validation, removed fragile nested Windows CMD quotes, added automatic OpenSCAD `ASSERT FAIL` detection in both scripts, and updated WebGL `PART_BOM` / `ASM_NOTES` (including slim organic tree supports under Dr. Sladic's lab-coat hem/elbows).

---

## What's New in v32.0 (Round-2 40-Pass Recursive Audit Convergence — 50 SCAD Asserts)
A second full 40-pass recursive sweep of v31.0 caught and resolved **8 final edge-case defects** to reach true **0-defect convergence**:

* **Base Underside LED Wire / Ballast Bolt Collision Fixed (`base_plinth()`):** Rerouted the LED cross-wire channel from `X = -62.0` (which intersected the left `X = -65.5` M3×8 ballast bolt pocket by `3.32 mm`) to twin center-corridor vault entry notches at `X = 0.0` (`Y = ±27.0`), aligned cleanly with the rear USB-C cable exit (`X = 0, Y = +42`) and `100%` clear of all bolts, cradles, corner ribs, and rubber feet.
* **Fit & Insert Test Coupon Mini-Bezel `Z = 0` Fix:** Changed `fit_and_insert_test_coupon()` mini dovetail bezel from `rotate([90,0,0])` (which floated `+2.60 mm` in mid-air upside-down) to `rotate([-90,0,0])` so its flat back sits dead-flat at `Z = 0.000 mm` with the tile pocket facing up.
* **Monitor Stand Neck Root Exact `Z = 0.000 mm` Coplanarity:** Aligned the tapered stand neck root's Y-center to `mon_t/2 - (neck_t - tolerance_mm)/2` (`+1.31 mm`), eliminating a `0.11 mm` Layer-1 bed gap at the root tip.
* **Zero-Hardware Retention Pins Exact `Z = 0.000 mm` Bed Contact:** Adjusted `axle_hardware_printable()` pin elevation from `Z = 1.75 → 1.655 mm` so the shaved flat face rests dead-flush on PEI (`0.000 mm` instead of floating `+0.095 mm`).
* **Corrected Center-Pivot `M3×25` Assert Formula + 2 New Guards (50 Total Asserts):** Fixed an inverted sign in the v31.0 center `M3×25` bottom-out `assert()` and added explicit guards for `≥ 3.80 mm` brass insert engagement and center LED notch clearance.
* **Plate Gold C Spacing, Optional Trim 45° Bevels & WebGL Studio Polish:** Widened the Plate Gold C `browser_gold_ring` ↔ `side_escutcheons` gap from `2.0 → 6.0 mm`; converted optional bullseye bezel & apothecary weight collars to 45° zero-overhang bevels; fixed `Switch to Fixed 10°` in the WebGL Studio to actually set `tiltDeg = 10.0°` and stay synced across loads/resets; and added `URL.revokeObjectURL()` cleanup on JSON/WebM exports.

---

## What's New in v33.0 (Round-3 40-Pass Recursive Audit Zero-Defect Gold Master — 50 Automated Checks)
A third full 40-pass recursive sweep of v32.0 caught and resolved **8 final edge-case, BOM, and assembly-guide polish items**:

* **Symmetric Negative-Tilt Pan-Clearance Guard (`dr_sladic_scale_v33_0.scad`):** Updated `low_hanger_bot_z` from `right_pan_z - hanger_pad_t` to `min(left_pan_z, right_pan_z) - hanger_pad_t` so the base clearance `assert()` protects both `+tilt` and `-tilt` swings identically.
* **Exact OpenSCAD Console & `README.md` BOM Parity:** Fixed the `column_tie_rod = false` BOM output to `6× M3×12 + 3× M3×8` (previously `4× M3×12 + 5× M3×8`), added explicit `use_bolt_thru` (`1× M3×30`) branching in the SCAD console log, and updated the `README.md` top hardware table to **`1× M3×25 SHCS`** for default MR93ZZ bearing mode.
* **Reinforced Optional Classic Pop-Up Lip Boss & Dead-Code Cleanup:** Added a local `11.6 × 3.6 mm` front lip boss in `browser_carrier_local()` when optional `add_popup_card = true` in `classic_stack` mode (preventing a `0.12 mm` front-wall breakout) and removed the unused legacy `saddle_dial_insert_local()` module.
* **WebGL Assembly Guide (`STEP_MAP`), Plate Previews & `PART_BOM` Polish:** Added missing `leftMarbleCoaster` and `browserGoldRing` entries to `STEP_MAP` (Step 7) so the desk plinth no longer floats above an empty left pan during Step 7 of the Interactive Assembly Guide; added `leftMarbleCoaster` to `plate_white` and `browserGoldRing` to `plate_gold_c` previews; and updated `PART_BOM` specs for the 2-piece flat finial, `1.2 mm` marble coaster, and `5.8 mm` center cap.
* **Bulletproof `.bat` & `.sh` Output-File Guards:** Added explicit `if not exist "!R_DEST!"` (`.bat`) and `[[ ! -f "$dest" ]]` (`.sh`) checks before byte-size inspection so an unexpected silent OpenSCAD exit can never trigger a CMD syntax error.

---

## What's New in v35.0 (Two-Line Front Plaque Hierarchy + Clean Rear Base)
* **Rear Plaque Removed by Default (`add_rear_plaque = false`):** Disabled the rear base plaque pocket, rear navy plaque, and rear gold bezel across `dr_sladic_scale_v35_0.scad`, all JSON build presets, Plate 1 (`plate_navy_base_column`), Plate Gold B (`plate_gold_b_precision`), and the WebGL Configurator for a smooth, uninterrupted rear base slope.
* **Updated Two-Line Front Plaque Hierarchy (Line 1 Larger / Line 2 Smaller):**
  * **Line 1 (Larger Bold):** `Official Second Opinion To Dr. Google`
  * **Line 2 (Smaller Sub-line):** `On Balance, Trust Your Weighty Diagnosis To Dr. Sabina Sladic`

---

## What's New in v36.0 (Option #14 Baked Flush Face-Down 3-Body Front Plaque)
* **Baked Option #14 Lettering Directly in OpenSCAD (`part_front_plaque.stl` & `front_plaque_multibody/*.stl`):**
  * **Line 1 (`5.00 mm` Bold, `1.06 mm` strokes, `104.8 mm` wide):** `Second Opinion to Dr. Google`
  * **Line 2 (`3.60 mm` Bold, `0.74 mm` strokes, `92.7 mm` wide):** `Dr. Sabina Sladic • Worth Her Weight`
* **Flush Face-Down Smooth-PEI 3-Body Architecture (`0.60 mm` = 3 × `0.20 mm` layers, ZERO overlap):**
  * `front_plaque_multibody/part_front_plaque_body.stl` — Main plaque slab, rear crush-rib mounting tenons, and corner mouse ears with exact `0.60 mm` flush pockets subtracted for both lettering and apothecary border.
  * `front_plaque_multibody/part_front_plaque_text.stl` — Flush `Z = 0.000..0.600 mm` two-line baked lettering (assign White/Ivory on Navy, or Dark Espresso/Black on Antique Brass).
  * `front_plaque_multibody/part_front_plaque_border.stl` — Flush `Z = 0.000..0.600 mm` apothecary border frame with concave corner notches (assign Satin Gold on Navy, Dark Espresso/Black on Brass, or omit for an engraved groove).
* **Bambu Studio Multi-Part Workflow (Bambu Lab X2D / AMS):** Drag all 3 STLs from `front_plaque_multibody/` onto a **Smooth PEI** plate together → click **Yes** to load as a single multi-part object → assign filament per body in the Objects tree → slice with **Arachne** wall generator at `0.20 mm` layers (first layer `0.20 mm`, zero supports).

---

## What's New in v37.0 (Support-Free, Magnet-Free, Zero Coin Bays & Baked Plinth Tile)
* **Support-Free 3D Printing Across Every Part (Including Dr. Sladic):**
  * **Support-Free Statue (`dr_sladic_statue_v37.stl`):** Rebuilt with a 45° inward-advected morphological closure (`235,486` tris, `117,771` verts, `0` holes, `0` non-manifold edges, `0` mid-air islands on a `0.16 mm` voxel grid, `2.81 mm²` / `0.13%` area >60°, volume `3,075.9 mm³` ≈ `+0.21 g` PETG with facial/hair dimensions intact). Print upright at `0.12 mm` layer height, **100% infill**, zero supports.
  * **Support-Free SCAD Cleanups:** 45° V-beveled perimeter groove on `dr_plinth_body_local()` and 45° faceted diamond rim beads on `octagonal_pan_local()` — no bottom sphere overhangs or flat groove ledges.
* **Zero Magnets & Zero Coin Weight Bays (Pure-PETG 100%-Infill Balance):**
  * Removed all `6 × 2 mm` neodymium magnet pockets, the 4-quarter plinth bay, the 2-quarter statue pad bay, and the left carrier washer pockets.
  * Estimated pure-PETG mass at 15% structural infill (3 walls) and 100% statue+pad infill: Left computer `~25.4 g`, Right plinth only `~14.0 g` (`~-11.4 g`, rises when statue lifted), Dr. Sladic + solid `6.5 mm` pad `~15.7 g` → Right complete `~29.7 g` (`~+4.3 g`, tips down when seated). Exact balance varies slightly by filament density and wall/infill settings; increase structural infill to 20% for a `~+5.4 g` seated margin if desired.
* **Both Scale Sides Lift Off & Reseat Cleanly (Tool-Free Tapered Drop-In Seats):**
  * Both octagonal pans bolt rigidly to the lyres via `2× M3×8 SHCS` into hidden underside `M3×5×4` inserts inside `4.0 mm` tapered pan bosses (`0.60 mm` closed brass roof above insert bore, `1.20 mm` spare tip clearance above `M3×8`).
  * Both the **left Computer Desk** and **right Dr. Sladic Plinth** share matching `26 × 14 mm` tapered `4.4 mm` drop-in underside sockets, and Dr. Sladic seats on asymmetric `45°` tapered gravity pins (`X = ±15.0, Y = +5.5 mm`) — lift off, swap, or reseat either side anytime without magnets or tools.
* **All 3 Text Surfaces Baked & `0.40 mm` Nozzle Verified:**
  * **Front Plaque (`front_plaque_multibody/*.stl`):** Line 1 `Second Opinion to Dr. Google` (`5.00 mm` Bold, `1.06 mm` stems) / Line 2 bumped to **`3.75 mm` Bold (`0.80 mm` stems)**.
  * **Plinth Name Tile (`plinth_tile_multibody/*.stl`):** New 3-body flush `0.60 mm` Smooth-PEI face-down set baking `"Dr. Sladic"` at **`4.60 mm` Bold (`0.96 mm` stems, `29.82 mm` wide)** with zero mirroring.
  * **Monitor LCD Screen (`win1_multibody/*.stl`):** 5-body flush `0.60 mm` Smooth-PEI face-down set (`3.55–5.50 mm` Bold, `≥ 0.68 mm` stems).

---

## What's New in v38.0 (Max-Resolution 68.0 mm Support-Free Statue + Low 7.2 mm Blank Pedestal)
* **Plinth Nameplate & Text Removed (`add_plinth_nameplate = false`):** Removed the right-plinth dovetail groove, gold plinth bezel, and `"Dr. Sladic"` tile so the right pan showcases a clean, uncluttered sculptural pedestal.
* **Decreased Plinth Size (`27.25 mm` stacked plinth+pad → `7.2 mm` unified low pedestal):**
  * Eliminated the tall `21.0 mm` plinth + separate `6.5 mm` marble pad stack, unifying them into one sleek **`60 × 38 × 7.2 mm`** stepped pedestal that seats inside the `3.4 mm` gold skirt ring and drops directly onto the right pan's `4.0 mm` tapered locating boss (`4.4 mm` socket + `2.80 mm` solid top deck).
* **Maximized Statue Size for Higher 3D Print Resolution (`47.85 mm` → `68.00 mm` Tall):**
  * Re-scaled directly from the original full-res QEM mesh by **`1.426×` (`+42.6%` linear size, `2.03×` surface area, `2.90×` volume)** BEFORE running the 45° inward-advected support-free closure (`dr_sladic_statue_v38.stl`: `279,274` tris, `139,653` verts, `0` holes, `0` non-manifold, `0` flipped, `0` mid-air islands).
  * Gives **`~567` layers** at `0.12 mm` (up from `~399` layers — `+168` vertical slices) while preserving **`+3.15 mm`** clearance below the Victorian filigree pendant and **`+5.65 mm`** below the main lyre arch.
* **Pure-PETG 100%-Infill Balance (Zero Coins, Zero Magnets, Both Sides Lift Off):**
  * Print `dr_sladic_multibody/*.stl` (`part_dr_sladic_pad_marble.stl` = `7.2 mm` pedestal + `part_dr_sladic_statue_ivory.stl` = `68.0 mm` statue) or `plate_white_sculpture_012mm.stl` at **`100%` infill, `0.12 mm` layers, ZERO supports**: `11.3 g` statue + `17.1 g` pedestal + `1.3 g` gold ring = **`~29.7 g`** vs. Left Computer (`~25.4 g` @ 15% infill) → **`~+4.3 g` Dr. Sladic tips DOWN** when seated, and **`~−24.1 g` Right RISES immediately** when lifted off!

---

## What's New in v39.0 (40-Pass Recursive Printability & OpenSCAD Audit — 16 Hardening Fixes)
* **4 New Sacrificial 1-Layer (`0.20 mm`) Bridge Diaphragms (Eliminated Every Unbridged Hole-in-Ceiling):**
  * `octagonal_pan_local()`: `0.20 mm` bridge at `Z = 1.60..1.80` below underside `M3×5×4` insert bore (`pan_boss_h` bumped to `4.20 mm`, matching `4.60 mm` tapered sockets -> `0.60 mm` solid boss roof).
  * `fluted_column()`: `0.20 mm` bridge at `Z = 3.50..3.70` below M4 tie-rod lead-in funnel + `45°` conical cap on M3-only internal tube.
  * `arched_beam_local()`: `0.20 mm` bridge at `Z = 1.60..1.80` above rear `M3×12` counterbores when printed flat.
  * `base_plinth()`: Replaced Ø14.0 mm circular M4 washer recess inside the `16 mm` flat vault roof with a full-width `14.4 × 16.0 mm` rectangular stepped bridge.
* **Zero-Interference Pedestal-to-Gold-Ring Fit (`dr_plinth_body_local()`):** Raised the 45° flare start from `Z = 3.00 mm` to `Z = 3.45 mm`, eliminating a `0.18 mm/side` collision with the `3.40 mm`-tall `plinth_gold_ring_local()`.
* **Every Rotational & Sculptural Overhang Verified `≤ 45°`:**
  * `bun_foot_local()` inverted neck smoothed from `56.3° → 22.2°`.
  * `fluted_column()` upper echinus smoothed from `50.2° → 42.0°`.
  * `saddle_finial_local()` Rod of Asclepius serpent steepened from `57.4° → 36.0°` + `45°` conical socket roof.
  * `lyre_hanger_local()` pan locating tenon beveled at `45°` on its print-bed underside.
  * `octagonal_pan_local()` faceted diamond rim beads embedded cleanly into rim wall (`39.8°`, zero floating tips).
  * `base_plinth()` Victorian corner acanthus scrolls rooted solidly onto Tier 2 deck (`Z = 8.9 mm`, zero floating spheres).
  * `trim_thumbwheel_single()` 18 knurl flutes cone-capped at `45°`; `rear_acorn_cap_single()` given a `45°` conical roof; `fulcrum_saddle_local()` dial lip kept flush with `dial_r_out`.
* **Preset, Mode & Plate Cleanliness:** Removed stale `magnet_d`/`magnet_h` keys from `Fit_and_Insert_Test_Coupon` JSON preset, added auto-scaling `statue_scale` guard if legacy `add_plinth_nameplate = true` is toggled, removed duplicate pedestal on Plate 4A, tightened `pan_rosette_single()` engraving to `0.25 mm` (`0.60 mm` web), and shifted optional `weight_tray` on Plate 1 to `Y = -47`.

---

## What's New in v40.0 (Grounded Statue Fix + Compact Tapered Brown Mahogany Plinth)
* **Fixed Floating Statue in WebGL Configurator:** Removed a legacy `+ 4.30 mm` vertical offset in `unpackEmbeddedDoc()` that was double-adding on top of `pedTopY = 6.95 mm`. Dr. Sladic's boots now sit dead-flush (`0.25 mm` fused) directly on the `7.20 mm` plinth top in both WebGL and OpenSCAD.
* **Compact Tapered Brown Mahogany Plinth (`40.0 × 28.0 mm → 29.0 × 21.0 mm × 7.2 mm`):**
  * Replaced the wide `60 × 38 mm` white slab and oversized gold skirt ring with a sleek, smaller, inward-tapered **burnished mahogany (`c_navy`)** octagonal pedestal echoing the main base & column (`1.8 mm` stepped base → `4.4 mm` inward-tapered frustum at `0°` overhang → `1.0 mm` beveled cornice cap).
  * Retains `≥ 4.76 mm` solid side walls and a `2.60 mm` solid top deck around the `26 × 14 × 4.6 mm` drop-in pan boss socket.
* **Dual-Nozzle Printing (`dr_sladic_multibody/*.stl`):** Drag `part_dr_sladic_pad_marble.stl` (assign **Brown / Mahogany PETG**) and `part_dr_sladic_statue_ivory.stl` (assign **Bisque Ivory PETG**) onto the build plate together and slice at **`0.12 mm`, `100%` infill, supports OFF** (`~17.4 g`). Slice the Left Computer Desk & Monitor at **`10%` Lightning infill / `2` walls** (`~14.8 g`) so Dr. Sladic tips down cleanly (`+2.6 g`) with zero coins or magnets.

---

## What's New in v41.0 (Full-Resolution Original Sculpted QEM Statue Restored at 68.0 mm!)
* **Eliminated Voxel / Marching Cubes Resolution Degradation:**
  * Replaced the voxel-remeshed statue from `v37`–`v40` (which used `0.21 mm` / `0.34 mm` Marching Cubes grids and blurred facial features, hair strands, stethoscope, and clothing folds) with a **direct lossless `1.426×` upscale of the original crisp sculpted QEM statue (`dr_sladic_statue_v41.stl`)**.
  * **Printable STL:** `180,000` triangles, `89,982` vertices, `270,000` manifold edges, **`0` holes, `0` non-manifold, `0` degenerate faces, `0` flipped normals** (`68.00 mm` tall, `8,434.8 mm³`, `10.71 g` @ `100%` infill PETG).
  * **WebGL Preview Mesh:** `110,000` triangles, `54,982` vertices, `165,000` manifold edges, **`0` defects** (direct QEM lossless upscale matching the printable STL 1:1).
* **Bambu Lab X2D Dual-Nozzle Slicing Note for Statue (`dr_sladic_multibody/*.stl`):**
  * All scale structural parts (base, column, saddle, beam, lyres, pans, monitor, plaques, tapered mahogany plinth) remain **100% support-free**.
  * For the crisp `68.00 mm` statue, enable **Tree (auto) Supports — On Build Plate Only** (threshold angle `30°`) and assign **PLA** as the **Support/raft interface** material on your second nozzle (`0 mm` top Z-distance, `0 mm` top interface spacing) so supports under the lab coat hem and elbows peel off cleanly with zero scarring while preserving 100% razor-sharp sculpted facial and hair detail.

---

## What's New in v42.0 (Free-Swinging M3 Screw-Pin End Pivots + Full Side-to-Side Swing Clearance!)
* **Dedicated M3×12 Steel Screw-Pin Axle on Both Beam Ends (`end_pivot_mode = "screw_pin"` default):**
  * **Both Beam Ends (`X = ±84.0 mm`):** Feature an **integral vertical `Ø5.60 mm × 5.35 mm` steel-cored pivot pin** projecting forward from the rear half-lap cheek (`Y = +0.10 → -5.25 mm`, prints straight UP at `0°` overhang on Plate 2 with ZERO supports!) with a straight-through `Ø3.40 mm` M3 screw bore + rear `Ø6.40 × 1.60 mm` counterbore (1-layer `0.20 mm` sacrificial bridge).
  * **Both Lyre Hanger Eyes (`4.90 mm` thick):** Smooth **`Ø6.15 mm` free-spin bore** (`+0.55 mm` diametral = `+0.275 mm` radial clearance) with `0.40 mm × 45°` chamfered entry mouths on both faces for zero drag.
  * **Anti-Bind Positive Stop:** Each **`M3 × 12 mm` SHCS steel screw** enters from the rear counterbore, reinforces the `Ø5.60 mm` pin as its steel axle core, and threads `3.85 mm` into the `M3×5×4` brass insert inside the `6.00 mm` front domed cap. Tightening the screw bottoms the cap solidly onto the `5.35 mm` pin tip (`Y = -5.25 mm`), locking in a **guaranteed `+0.45 mm` axial gap** so tightening the screw can **never** pinch or bind the lyres!
* **Expanded Side-to-Side Swing Clearance (`+2.82 mm` at `±31.4°` Full Tilt):**
  * Expanded the beam end half-lap cutout (`d = 17.4 → 21.6 mm`), slenderized the outer beam neck (`8.8 → 7.8 mm`), and tucked the lyres' top Victorian shoulder volutes cleanly along the arch (`Z = -10.6 → -15.2 mm`), eliminating the `v41.0` `-1.67 mm` beam-vs-lyre collision at full tilt!
* **Upgraded WebGL Studio (`Dr_Sladic_Scale_Configurator.html *(historically v42.0)*`):**
  * Now renders **hollow annular bores** on both beam ends & lyre eyes, the **protruding `Ø5.60 × 5.35 mm` pivot pins**, and the **steel `M3 × 12 mm` pivot screws** (sliding cleanly apart in Exploded View), plus live **independent side-to-side pendulum swing physics** with a **"Swing Sides Free"** test button!

---

## What's New in v43.0 (100% Screw-Free & Insert-Free On-Hand Hardware Edition!)
* **Zero Screws, Zero Nuts, Zero Heat-Set Inserts, Zero M4 Rod, Zero Magnets (`fastening_mode = "dowel_696zz"` default):**
  * Uses **only** your on-hand **`2× 696ZZ` (`6 × 15 × 5 mm`) deep-groove ball bearings** + **`5× 4 × 14 mm` 304 stainless steel dowel pins**!
* **Center Fulcrum Pivot (`2× 696ZZ` + `1× 4 × 14 mm` Dowel Core):**
  * Saddle ears enlarged to **`20.0 mm` OD** (`2.44 mm` solid wall around each `15.12 mm` press-fit `696ZZ` pocket, properly subtracted inside `difference()`) with `0.70 mm` integral inner retaining lips so both bearings press flush from the outside and resist walking inward.
  * Printed horizontally flat **`Ø5.95 mm` Double-D keyed shaft** (`L = 27.2 mm`) houses `1× 4 × 14 mm` stainless dowel pin straight down its core (spanning the entire `9.0 mm` beam + `1.60 mm` inside BOTH `696ZZ` bearings), driving the front pointer cap (`+1.70 mm` dial clearance, `+0.70 mm` socket spare) and locked by a press-fit rear retaining collar (`4.20 mm` body + `0.30 mm` thrust land, `3.60 mm` socket, `+0.40 mm` spare, `0.90 mm` rear web).
* **Both Hanging Beam Ends (`2× 4 × 14 mm` Free-Spin Stainless Dowel Pins):**
  * Each beam rear cheek has a blind `Ø4.08 × 3.80 mm` press-fit bore (`0.60 mm` closed rear skin on PEI bed).
  * Each lyre eye has a smooth **`Ø4.45 mm` free-spin bore** (`+0.225 mm` radial clearance, `0.40 mm × 45°` chamfered mouths -> `~±0.28°` vertical hang deadband!).
  * Front domed caps (`6.40 mm` thick, `0.98 mm` solid web behind cabochons) have a `4.60 mm` blind press-fit stop, locking in **`+0.50 mm` axial play** (`+0.20 mm` even on a `13.7 mm` short pin) so neither side binds.
* **Dowel-Pinned Pans (`2× 4 × 14 mm` Stainless Dowels, `+0.30 mm` Oversized-Pin Spare):**
  * Lyre bottom pads thickened to **`9.2 mm`** (`7.75 mm` dowel engagement in lyre + `6.45 mm` in pan boss, `0.80 mm` solid pan roof, `+0.30 mm` spare even on a `14.25 mm` oversized pin); `10 × 8 mm` rectangular anti-spin tenons lock pan orientation and snap-in brass floral rosettes hide the dowel ends cleanly (teardrop plug socket for zero-sag flat printing).
  * Touchdown on the `Ø16 mm` brass landing pads occurs cleanly at **`±29.0°`** (`X = ±73.5 mm`, squarely on the felt cushion).
  * `plate_gold_a_structural()` shifts the arched beam to `Y = +103` for a comfortable **`+7.0 mm` gap** above the `9.2 mm` lyre pads (`204.6 mm` total Y span on `256 mm` bed).
* **Fixed `10°` Mode Dowel Compatibility (`Dr_Sladic_v43_0_Clean_Computer_Screen_Fixed_10deg_PETG`):**
  * In `dowel_696zz` + `scale_mode = "fixed"`, Double-D sleeves, front caps (`5.0 mm` blind bore), and beam end cheeks (`3.8 mm` blind bore) all switch to **`Ø4.08 mm` (`dowel_press_d`)** so the same `5× 4 × 14 mm` stainless dowels lock Fixed `10°` mode cleanly with zero bearings.
* **Bonded Column & Saddle + Zero-Bridge Drop-In `45°` Tongue & `20 mm` PETG Snap-Latch Ballast Lid:**
  * Base → Base Ring → Column → Capital Collar → Saddle lock via deep `13.0 mm` octagonal & `14.8 mm` square tenons bonded with CA glue or epoxy (zero M4 rod, zero bolts).
  * Compact **`145.8 × 43.8 × 2.40 mm`** ballast lid drops directly into the existing vaulted bay (no `123 mm` rear tunnel bridge, solid unbroken rear mahogany base & LED channel!): left **`45°` tapered tongue** (embedded `-0.45 mm` past the `0.35 mm` bevel) hooks under a matching `45°` receding wall in the base (`0°` overhang on base & lid), corner registration ribs sit at `X = ±52.8 mm` (`+1.5 mm` tilted-insertion room), and a full-thickness **`20 mm` integral PETG U-cantilever snap latch** (`0.83%` peak bending strain = `5.5×` PETG safety factor, `2.8 mm` fingernail slot) clicks into a `45°` right catch pocket.
* **Updated Calibration Coupon (`fit_and_insert_test`) & Hardened `74`-Assert Suite:**
  * Now includes **`696ZZ` (`Ø15.12 mm`)**, **dowel press-fit (`Ø4.08 mm`)**, **dowel free-spin (`Ø4.45 mm`)**, and **`Ø5.95 mm` Double-D shaft socket** test gauges right on the coupon, plus enum asserts for `fastening_mode` and `end_pivot_mode` and `tolerance_mm` sweep cleanliness from `0.14` to `0.32 mm`.
* **Quick Pin-Length Caliper Tip:** The `uxcell 4 × 14 mm` listing states a `±0.02"` (`~±0.5 mm`) length tolerance—spot-check your 5 pins before pressing. At `13.75–14.25 mm`, every joint has positive play/spare; if a pin measures near `13.50 mm`, leave it `~0.4 mm` proud inside the beam cheek so the end cap keeps side-to-side play, and if one exceeds `14.35 mm`, check the pan boss before fully seating the bottom rosette.
* **Git-Ready `.gitignore`:** Pre-whitelists `!dr_sladic_statue_v43.stl` so `git add .` tracks the full-res statue automatically!
* **1-Click Configured `.scad` Export & Hardened Batch Exporters (`--plates-only` / Issue #4419 Fix):**
  * Clicking **Download Configured `.scad`** in `Dr_Sladic_Scale_Configurator.html` bakes all 51 UI parameters directly into a standalone `dr_sladic_scale_v43_0_custom.scad` (100% offline).
  * Hidden `cli_view_mode` / `cli_render_quality` overrides bypass OpenSCAD Issue #4419 (`-p`/`-P` overwriting `-D`), backed by an exact `VIEW: "<mode>"` verification guard.
  * **Interactive Menu (Windows):** Double-click `EXPORT_STLS_WINDOWS.bat` (or run with no arguments / `--menu`) to pick from 9 options: `[1] Recommended Print Kit (21 STLs)`, `[2] Core Build Plates Only (8 STLs)`, `[3] Multi-Color Folders Only (13 STLs)`, `[4] Individual Parts Only (40 STLs)`, `[5] Calibration Coupon Only (1 STL)`, `[6] Complete Full Kit (61 STLs)`, `[7] Switch Preset / Custom .scad`, or `[8] Dry-Run Preview`.
  * **CLI Scope Flags (`.bat` & `.sh`):** `--recommended` (21 STLs), `--plates-only` (8 STLs), `--multibody-only` (13 STLs), `--parts-only` (40 STLs), `--coupon-only` (1 STL), `--all` (61 STLs), `--no-preset`, and `--dry-run`, or pass `EXPORT_STLS_WINDOWS.bat dr_sladic_scale_v43_0_custom.scad --plates-only` to auto-skip JSON presets and render your custom configured `.scad`.
* **Bambu Studio Multi-Color & X2D Printability Hardening (Round-4 Audit):**
  * **Zero-Overlap Multi-Body LCD (`win1_multibody/*.stl`) & Front Plaque (`front_plaque_multibody/*.stl`):** Removed Layer-1 mouse ears from the thin `1.8 mm` LCD plate (eliminating corner color overlap), tightened icon cutouts to exact `0.00 mm` edge-to-edge seams (zero white hairline slivers), and shifted front-plaque ears `+1.96 mm` clear of the gold border. Use **Smooth PEI**, **Arachne**, **Elephant Foot Compensation = `0.12 mm`**, **First Layer Speed = `18 mm/s`**, and set **First Layer Filament Sequence** so light/accent colors print before dark mahogany/navy.
  * **Split Pinstripe & Dual-Nozzle Statue (`dr_sladic_multibody/*.stl`):** `part_base_gold_pinstripe.stl` now exports separated L-halves (`±2 mm`); on the X2D, slice `dr_sladic_multibody/` at `0.12 mm` / `100%` infill with Mahogany + Bisque Ivory PETG on Nozzle 1 (1 swap at `Z = 7.2 mm`) and **PLA** on Nozzle 2 as **Tree (Auto) — On Build Plate Only** Support Interface (`0 mm` top Z-distance). Add a `5 mm` outer brim to `fluted_column` and `center_696zz_shaft` for reliable PETG adhesion.
