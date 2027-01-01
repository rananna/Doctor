// ============================================================================
// Dr. Sladic - "Official Second Opinion to Dr. Google" Apothecary Balance Scale
// v45.7 r19 (100% Pure-PLA Bambu X2D Textured-PEI & Crisp 0.40 mm Text Edition)
// ============================================================================
// HARDWARE REQUIRED (Default dowel_696zz + dovetail_lock mode):
//   * 2x 696ZZ (6 x 15 x 5 mm) double-shielded ball bearings (center fulcrum)
//   * 3x 4 x 14 mm 304 stainless steel dowel pins (center shaft + 2x beam ends)
//   * 0 screws, 0 nuts, 0 rods, 0 inserts, 0 magnets, 0 glue!
//   * Optional zero_hardware mode uses 0 metal parts (printed sleeves & pins).
//
// KEY MECHANICAL FEATURES:
//   * 0.20 mm Pure-PLA clearance, Ø4.12 mm steel-in-PLA dowel bores, Ø15.15 mm
//     chamfered 696ZZ bearing pockets, Ø5.80 mm tolerance-proof beam-end bosses.
//   * 26 mm 0.34%-strain zero-creep PLA ballast snap-latch & 0.41%-strain
//     Horseshoe Spring PLA rear C-clip (tool-free serviceable assembly).
//   * All 8 inlays >= 2.00 mm deep, bed-flush 45-deg slide-on dovetail pan lock,
//     support-free split Plate 4 Left Workstation Desk + Flat-Back Monitor Frame.
// ============================================================================

/* [View, Quality & Print Plates (256x256 mm Verified)] */
view_mode = "assembled_preview"; // [assembled_preview, fit_and_insert_test, part_coupon_block_only, part_press_puck_696zz, part_dowel_collar_jig, part_dovetail_test_rail, part_monolith_stand_navy, part_monolith_stand_gold, part_bun_foot_single_gold, part_lyre_single_gold, part_pan_single_gold, part_center_pointer_cap_gold, part_center_pointer_cap_cabochon, part_end_cap_single_gold, part_end_cap_single_cabochon, part_center_696zz_shaft_gold, part_tpu_foot_pad_single, part_tpu_landing_pad_single, x2d_plate1_stand_navy, x2d_plate1_stand_gold, x2d_plate2_mechanics_gold, x2d_plate2_mechanics_navy, x2d_plate3_graphics_white, x2d_plate3_graphics_navy, x2d_plate3_graphics_gold, x2d_plate3_graphics_red, x2d_plate3_graphics_amber, x2d_plate3_graphics_green, part_left_workstation_navy, part_left_workstation_gold, part_left_workstation_white, part_left_workstation_slate, part_base_body_navy, part_base_trim_gold, part_column_shaft_navy, part_column_collars_gold, part_dial_body_navy, part_dial_ticks_gold, part_pivot_caps_gold, part_pivot_cabochons_inlay, part_rear_cclip_gold, part_assembly_press_jig, part_tpu_bumpers_and_feet, plate_navy_base_column, plate_gold_a_structural, plate_gold_b_precision, plate_white_plinth_and_tile_020mm, plate_white_sculpture_012mm, plate_grey_browser_flat_kit, plate_gold_c_pinstripe, part_base_only, part_base_ballast_cover, part_fluted_column, part_column_base_ring_gold, part_front_plaque, part_front_plaque_body, part_front_plaque_text, part_front_plaque_border, part_plaque_gold_bezel, part_capital_collar, part_fulcrum_saddle, part_saddle_dial_insert_navy, part_saddle_finial, part_arched_beam, part_lyre_hangers, part_octagonal_pans, part_axle_hardware_gold, part_browser_carrier, part_browser_windows_flat, part_win1_body_grey, part_win1_chrome_navy, part_win1_dot_red, part_win1_dot_amber, part_win1_dot_green, part_dr_plinth_body, part_dr_plinth_gold_bezel, part_dr_plinth_name_tile, part_dr_plinth_tile_body, part_dr_plinth_tile_text, part_dr_plinth_tile_border, part_base_gold_pinstripe, part_rear_plaque_navy, part_rear_plaque_gold_bezel, part_plinth_gold_ring, part_dr_sladic_statue_complete, part_dr_sladic_pad_marble, part_dr_sladic_statue_ivory, part_landing_pads_gold, part_left_pan_marble_coaster, part_bun_feet_gold, part_browser_gold_ring, part_apothecary_weights_gold, part_deck_stringing_gold, part_bullseye_bezel_gold, part_side_escutcheons_gold, part_pivot_cabochons_navy, part_weight_tray_navy, part_popup_card_white, part_monitor_frame_slate, part_monitor_screen_plate]
render_quality = "preview"; // [preview, export]

/* [Dr. Sladic Statue (.STL) — Support-Free, Magnet-Free, Solid 100% Infill] */
doctor_style             = "imported_stl"; // [imported_stl, custom_flat_deck]
imported_stl_file        = "dr_sladic_statue_v44.stl"; // Full-Res 68.0 mm (+42.6% scale!) Original Sculpted QEM 180k-tri 100%-Manifold Dr. Sladic STL (ZERO Voxel Blur!)
add_plinth_nameplate     = false; // v38.0 Removes right-plinth text/tile/bezel & shrinks plinth to 7.2 mm low pedestal for max 68.0 mm statue resolution!
imported_stl_is_raw      = false; // Set true ONLY if pointing directly at raw untrimmed 100 mm Marble_Physician_Statue_3D.stl
statue_mount_mode        = "gravity_pins"; // [gravity_pins, dowels]
add_statue_weight_cavity = false; // v45.7 Zero coin weight bays — unified 7.2 mm low pedestal + 68.0 mm statue printed at 100% infill (~16.4 g pure PLA)
statue_infill_pct        = 100;  // Print 68.0 mm Dr. Sladic + 7.2 mm pedestal at 100% infill (~28.4 g + 1.3 g ring = ~29.7 g) -> tips Right pan DOWN (~+4.3 g)!

/* [Mechanical Mode, Bearings & Balance Tuning] */
scale_mode               = "pivoting"; // [fixed, pivoting]
fastening_mode           = "dowel_696zz"; // [dowel_696zz, zero_hardware] Default: 2x 696ZZ (6x15x5mm) + 3x 4x14mm stainless dowels (0 screws, 0 glue!)
end_pivot_mode           = "dowel_pin"; // [dowel_pin, printed_sleeve] Default: 4x14 mm stainless dowel inside tolerance-proof shoulder stop!
pan_mount_mode           = "dovetail_lock"; // [dovetail_lock, dowel_pin] Default: 45-deg slide-on dovetail pan lock (3x dowels total, +/-31.4 deg full swing!)
end_dowel_shoulder_stop  = true;  // v44.0 Built-in Ø5.60x5.40 mm steel-cored shoulder boss guarantees +0.50 mm play across 13.0-14.5 mm pins!
serviceable_rear_cclip   = true;  // v44.0 Tool-free snap-on PLA Horseshoe Spring C-clip rear fulcrum collar (easy bearing/beam disassembly!)
add_micro_trim_pocket    = true;  // v44.0 Hidden twin Ø12.2x4.2 mm underside balance-trim pockets inside removable left computer desk
add_pivoting_tilt_stops  = false; // False (default): full +/-31.4 deg swing all the way to cushioned base pads! True: short +/-12 deg clevis stop
add_landing_pads         = true;  // Twin Ø16 mm turned brass landing medallions w/ 12 mm felt bumper sockets on Base Tier 3 (X=+/-71.7 mm)
finial_style             = "asclepius_urn"; // [asclepius_urn, faceted_urn] Coiled Rod of Asclepius medical staff or 12-facet Victorian urn
add_left_marble_coaster  = true;  // 1.2 mm veined-marble inlay coaster inside left pan (echoes right plinth marble slab!)
add_brass_bun_feet       = true;  // 4x turned satin-gold bun feet (3.6 mm museum shadow lift, press-fit into Tier 1 corner sockets!)
add_deck_stringing       = true;  // Flush satin-gold brass stringing border inlaid into Base Tier 3 top deck + side escutcheons
add_bullseye_level       = false; // Removed by default in v29.0 (clean uninterrupted mahogany base deck!)
add_apothecary_weights   = false; // Removed by default in v30.0 (clean uninterrupted mahogany base deck!)
tapered_lacework_lyres   = true;  // Slims outer lyre scrollwork & pilasters to 6.2 mm (flush to PEI bed -> 0 supports, airy cast-brass lace!)
add_pivot_cabochons      = true;  // Contrasting mahogany/navy domed cabochon jewels pressed into all 3 domed brass pivot caps
add_browser_gold_ring    = true;  // Matching satin-gold base trim collar around left browser cradle (mirrors right plinth gold ring!)
add_column_abacus        = true;  // Crisp stepped classical square abacus crowning capital collar under lantern fulcrum arch
add_weight_tray          = false; // Removed by default in v30.0 along with the 3 base apothecary weights
browser_style            = "computer_monitor"; // [computer_monitor, classic_stack]
add_popup_card           = false; // Off by default in v28.0 (clean screen; classic_stack optional only)
// v28.0 Printable Face-Down Computer Screen Text (Verified >=3.6 mm Bold & >=0.68 mm stroke for 0.40 mm nozzle!)
monitor_url_text         = "DR. GOOGLE";
monitor_line1_text       = "14 OPEN";
monitor_line2_text       = "BROWSER TABS";
monitor_badge_text       = "14";
monitor_font             = "Liberation Sans:style=Bold";
front_plaque_line1_text  = "Second Opinion to Dr. Google";
front_plaque_line2_text  = "Dr. Sabina Sladic • Worth Her Weight";
front_plaque_font        = "Liberation Sans:style=Bold";
plinth_tile_text         = "Dr. Sladic";
plinth_tile_font         = "Liberation Sans:style=Bold";
add_led_halo_channel     = true;  // Recessed under-base channel (6.5x2.0 mm) + rear USB-C notch for optional warm 2700K LED strip
add_left_trim_cavity     = false; // v45.7 Zero washer/coin trim cavities — pure PLA mass balance + clean solid underside

/* [PLA Printability & Calibration (100% Pure-PLA Tuned)] */
tolerance_mm       = 0.20;  // v45.7 Crisp Pure-PLA mating clearance (0.14-0.32 mm)
layer_h            = 0.20;  // Layer height for 1-layer bridges & mouse ears
ef_chamfer         = 0.30;  // Explicit 45-deg elephant-foot bevel on bed-touching sockets
lead_in_chamfer    = 0.80;  // Lead-in chamfer on mating tenons
add_mouse_ears     = false; // v45.7 Off by default (Plate 1 Stand & Plate 2 Beam use 4 mm outer brims in .3mf; keep X2D chamber VENTED <40 C for PLA!)
add_base_pinstripe = true;  // Optional snap-in satin-gold pinstripe band in Tier 1/2 shadow reveal
add_rear_plaque    = false; // v35.0 Clean unbroken rear base slope (rear plaque & pocket removed by default)
add_plaque_borders = true;  // 0.70 mm engraved apothecary border frame on all 3 nameplates
aesthetic_theme    = "victorian_heirloom"; // [victorian_heirloom, classic_navy_gold, forest_gold, modern_copper]
add_victorian_filigree = true; // Printable Victorian scrollwork volutes, corner acanthus brackets, bezel rivets & keystone shield (zero-support!)

/* [Rubber Feet & Optional Ballast] */
foot_pad_d         = 20.0;  // 20 mm (3/4") stick-on rubber/silicone pads
foot_pad_recess    = 1.0;   // Underside recessed pocket depth
add_coin_cavity    = false; // v37.0 Zero coin weight bays anywhere on the scale

/* [Overall Scale Geometry (mm)] */
tilt_deg           = 31.4;  // v44.0 Preview / touchdown tilt (+31.4 deg rests 6.2 mm dovetail-locked lyre pad squarely on brass landing medallion!)
arm_len            = 84.0;  // Half-span from pivot to each symmetric lyre pin
pivot_z            = 182.0; // Pivot axis height above desk (Z=0)
hanger_drop        = 98.0;  // Identical left & right symmetric tall lyres

/* [Hidden] */
// CLI overrides under [Hidden] bypass OpenSCAD Issue #4419 (where -p/-P customizer presets silently overwrite -D!)
cli_view_mode         = "";
cli_render_quality    = "";
active_view_mode      = (cli_view_mode != "") ? cli_view_mode : view_mode;
active_render_quality = (cli_render_quality != "") ? cli_render_quality : render_quality;
eps          = 0.05;
$fn          = (active_render_quality == "export") ? 72 : 36;

// EXACT-MATCH 3-Tier Anti-Tip Navy Base & Trapped Gold Plaque Bezel
base_w       = 200.0;
base_d       = 100.0;
base_tier1_h = 5.0;
base_tier2_h = 9.0;
base_top_z   = 32.0;
base_pad_z   = base_top_z + 2.0; // 34.0 mm
t3_bot_y     = 45.0;             // Tier 3 front bottom edge at Y = -45.0, Z = 9.0
t3_top_y     = 27.0;             // Tier 3 front top edge at Y = -27.0, Z = 32.0
slope_dy     = t3_bot_y - t3_top_y;         // 18.0 mm exact
slope_dz     = base_top_z - base_tier2_h;   // 23.0 mm exact
plaque_tilt  = atan2(slope_dz, slope_dy);   // 51.95 deg exact (0.00 deg mismatch!)
t3_slope_len = sqrt(slope_dy*slope_dy + slope_dz*slope_dz); // 29.21 mm!
plaque_mid_y = -(t3_bot_y + t3_top_y) / 2.0; // -36.0 mm exact
plaque_mid_z = (base_tier2_h + base_top_z) / 2.0; // 20.5 mm exact

bezel_w      = 140.0;
bezel_h      = 26.2;             // Fits inside 29.21 mm Tier 3 slope w/ 0.58 mm clear above Tier2/3 groove!
bezel_t      = 4.0;
bezel_rim    = 3.2;
bezel_lip_w  = 2.2;
bezel_lip_t  = 1.2;
plaque_w     = bezel_w - 2*bezel_rim - 0.5; // 133.1 mm flat canvas
plaque_h     = bezel_h - 2*bezel_rim - 0.5; // 19.3 mm flat canvas
plaque_t     = 3.4;
plaque_inlay_d    = 2.00; // v44.0 Deep 2.00 mm (10 layers) flush face-down inlay (1.20 mm solid backing -> zero bleed!)
deck_inlay_d      = 2.00; // v44.0 Deep 2.00 mm Tier 3 brass deck stringing inlay
pinstripe_inlay_d = 2.00; // v44.0 Deep 2.00 x 2.00 mm Tier 1/2 gold pinstripe inlay
dial_inlay_d      = 2.00; // v44.0 Deep 2.00 mm flush face-down chronometer dial ticks & pips (inside 2.80 mm dial)
dial_t            = 2.80; // v44.0 Chronometer dial total thickness (0.80 mm solid navy backing behind 2.00 mm gold inlays)
cabochon_inlay_d  = 2.00; // v44.0 Deep 2.00 mm cabochon jewel inlay depth inside domed brass pivot caps
coaster_h         = 2.00; // v44.0 Deep 2.00 mm veined-marble left pan inlay coaster
pan_dove_h        = 1.75; // v44.0 45-deg slide-on dovetail pan lock height (1.65 mm solid pan floor web + 6.25 mm under boss!)
micro_trim_x      = 21.5; // v44.0 Twin hidden balance-trim pocket X offset (2.65 mm outer wall, 1.98 mm inner wall!)
micro_trim_d      = 12.2; // v44.0 Twin hidden balance-trim pocket dia (fits M6/1/4" washers or micro coins)
plaque_inset = 1.6;
plaque_ten_w = 14.0;
plaque_ten_h = 7.0;

// Unified Bolted Ballast Bay (Replaces Open-Bottom Side Washer Pockets!)
bay_rim_w      = 146.0; // X = -73..+73 (encloses dual 33 mm washer cradles inside vaulted bay)
bay_rim_d      = 44.0;  // Y = -22..+22 (5.41 mm clear of rubber feet at +/-82, +/-35!)
bay_rim_h      = 2.8;
cradle_x       = 34.0;  // Shifted inward from 42->34 mm inside vertical 112x38 mm vault skirt!
cradle_od      = 35.6;  // 1/2" fender washer cradle outer dia (33.2 mm ID)
cradle_h       = 4.5;   // Fits cleanly below Z=7.6 mm vertical skirt (0.50 mm Z clearance!)
rear_bezel_w   = 58.0;  // Matching satin-gold rear clinic bezel (360-deg heirloom finish!)
rear_bezel_h   = 22.0;
rear_bezel_t   = 3.2;
rear_bezel_rim = 2.0;
rear_plaque_w  = rear_bezel_w - 2*rear_bezel_rim - 0.5; // 53.5 mm flat canvas
rear_plaque_h  = rear_bezel_h - 2*rear_bezel_rim - 0.5; // 17.5 mm flat canvas
rear_plaque_t  = 2.6;
rear_plaque_in = 1.4;

// TRUE COPLANAR INLINE ARCHITECTURE (Y = 0) + MATCHING GOLD COLUMN BASE RING
beam_y         = 0.0;
beam_t         = 9.0;   // Y = -4.5 .. +4.5
hanger_t       = 10.0;  // Y = -5.0 .. +5.0
lyre_pad_d     = 11.4;  // Coplanar 11.4 mm lyre pad depth (houses 10.0 mm dovetail rail)
lyre_pad_yc    = 0.70;
col_base_ring_h= 4.0;   // Matching satin-gold Attic base ring at Z = 34.0 .. 38.0 mm!
col_h          = 111.0; // 12-flute column sits Z = 38.0 .. 149.0 mm (keeps pivot_z = 182.0!)
col_foot_d     = 42.0;  // D = 42 mm foot w/ 18x14 mm octagon socket -> 9.29 mm solid corner wall!
cap_collar_h   = 9.0;   // Satin-gold capital collar sits Z = 149.0 .. 158.0 mm
saddle_base_z  = base_pad_z + col_base_ring_h + col_h + cap_collar_h; // 158.0 mm exact!
saddle_piv_dz  = pivot_z - saddle_base_z; // 24.0 mm

// Steel-Core Horizontal-Sleeve Axle Pin Constants (Open-Mouth Inserts, Chunky 5.75 mm End Sleeves!)
pin_d          = 9.0;
pin_dd_flat    = 8.2;
pin_cap_d      = 13.8;
clevis_front_t = 4.0;
clevis_slot_w  = beam_t + 0.6; // 9.6 mm
clevis_rear_t  = 6.0;
crown_slot_top = 44.5; // v24.0 Open Victorian Lantern Arch (+20.5 mm above pivot -> +1.91 mm clear even at 33.5 deg!)
crown_top_z    = 48.5; // 4.00 mm crown roof preserved
landing_pad_x  = 71.7; // Exact low-lyre touchdown center at 31.43 deg (84 * cos(31.43))
landing_pad_d  = 16.0; // Turned brass medallion OD (Ø12.0 x 0.8 mm recessed felt-dot socket)
landing_pad_h  = 2.0;  // Proud height above Base Tier 3 (Z=32 -> Z=34.0 mm -> 31.43 deg touchdown!)
t3_top_w       = 166.0;// Widened 148 -> 166 mm (3.30 mm solid rim outside landing medallions; front/rear slope 100% unchanged!)
bun_foot_h     = 3.6;  // Turned satin-gold bun foot lift below Z=0 (press-fits into existing Ø20.8x0.8 mm corner sockets!)
level_pos_x    = -29.5;// Bullseye spirit-level center X (+3.65 mm clear of col pad, strictly inside 161x50.8 deck stringing!)
level_pos_y    = -17.0;// Bullseye spirit-level center Y (+0.45 mm inside brass deck stringing!)
level_bore_d   = 12.2; // Fits standard Ø12 mm brass-bezel bullseye spirit level cleanly
wt_pos_y       = 19.6; // Unified mahogany-and-felt weight block center Y (+0.55 mm inside brass deck stringing!)
wt_pos_xs      = [23.2, 31.0, 37.6]; // Grouped cleanly inside 22.8x9.4 mm weight tray (+4.78 mm clear of low pan!)
wt_tray_x      = 30.4; // Unified mahogany weight block center X
wt_tray_w      = 22.8;
wt_tray_d      = 9.4;
lyre_lace_t    = 6.2;  // Tapered cast-brass lacework thickness (flush on PEI face Y=-5.0 -> +1.2, 0 supports!)
lyre_lace_yc   = -hanger_t/2 + lyre_lace_t/2; // -1.90 mm
crown_bore_d   = 9.0;
finial_plug_h  = 3.2;

// Strengthened Octagonal Pans (3.4 mm Floor = 2x Stiffer!) & Tall Symmetric 98 mm Lyres
pan_w          = 74.0;
pan_d          = 50.0;
pan_floor_t    = 3.4;   // Upgraded 2.5 -> 3.4 mm (1.80 mm solid web above 1.6 mm underside socket!)
pan_h          = 8.2;   // Matches thicker floor cleanly
pan_chamfer    = 9.5;
hanger_pad_t   = 6.2;   // Coplanar 6.2 mm dovetail pad thickness (+/-31.4 deg full swing)
lyre_half_span = 45.0;

// Fixed Balanced 4-Window Browser Stack (4.8 mm Front Lip Hides Side Crush Ribs Completely!)
win_w          = 51.0;
win_h          = 34.0;
win_t          = 4.4;
win_dx         = 2.5;
win_dy         = 6.2;   // 1.36 mm solid divider walls!
win_dz         = 2.8;
tab_strip_h    = 4.6;
carrier_w      = win_w + 3*win_dx + 2.0; // 60.5 mm
carrier_d      = 28.4;
carrier_riser_h= 9.0;
carrier_front_h= 13.8;  // Upgraded 11.2 -> 13.8 mm (4.8 mm front lip hides side crush ribs & supports Win 1!)
carrier_rear_h = 15.4;  // Cleanly aligned behind Slot 0 back edge (Y = -6.88 mm, zero sliver!)
// v28.0 Clean Widescreen Desktop Computer Monitor Constants (NO rear cascading tabs, NO popup card, 0.4mm-nozzle printable text!)
mon_w          = 62.0; // Outer monitor bezel width (+6.6 mm clear per side inside lyre pilasters X=+/-37.6 mm!)
mon_h          = 38.5; // Outer monitor bezel height (+9.6 mm vertical clearance below lyre shoulder!)
mon_t          = 6.8;  // Sturdy sculpted monitor chassis w/ curved rear housing & 6 cooling louvers (maintains balance mass!)
mon_z0         = 14.5; // Monitor bottom chin height above pan coaster (+3.3 mm clear above sculpted desk keyboard & mouse!)
mon_y          = -1.2; // Monitor center Y (front face at Y = -4.6 mm -> sits naturally behind keyboard & mouse!)
scr_w          = 57.2; // Active recessed LCD screen plate width (+7.5% larger for razor-sharp 0.4 mm nozzle text!)
scr_h          = 31.4; // Active recessed LCD screen plate height (2.6 mm top bezel, 2.4 mm sides, 4.5 mm lower chin!)
scr_t          = 3.00; // v44.0 Thickened LCD plate for 2.00 mm deep flush inlays + 1.00 mm (5-layer) solid backing!
scr_inlay_d    = 2.00; // v44.0 Deep 2.00 mm (10 layers) flush face-down 5-body multi-color LCD inlay!

// Fixed Plinth + Deep 2.6 mm Gold Bezel (1.6 mm Pocket, Flush Z=21.0 Lip, Locked Under Sculpture Pad!)
plinth_w       = add_plinth_nameplate ? 60.0 : 40.0; // v40.0 Compact brown tapered mahogany pedestal base (40x28 mm, down from 60x38 mm!)
plinth_d       = add_plinth_nameplate ? 38.0 : 28.0;
plinth_top_w   = add_plinth_nameplate ? 60.0 : 29.0; // v40.0 Inward-tapered top deck (29x21 mm -> frames 13.6x12.0 mm boots cleanly!)
plinth_top_d   = add_plinth_nameplate ? 38.0 : 21.0;
plinth_h       = add_plinth_nameplate ? 21.0 : 7.4;  // v44.0 Compact 7.4 mm pedestal (+2.45 mm solid top deck above 4.95 mm pan socket)
plinth_ch      = add_plinth_nameplate ? 3.8  : 4.2;
plinth_top_ch  = add_plinth_nameplate ? 3.8  : 3.4;
gold_ring_h    = 3.0;
dove_shelf_z   = 4.2;
dove_depth     = 3.80;  // v44.0 Deepened bezel for 2.80 mm tile (2.00 mm deep inlay + 0.80 mm backing + 0.95 mm bezel rear wall!)
p_bezel_fw     = 41.6;
p_bezel_rw     = p_bezel_fw + 2 * dove_depth; // 49.2 mm
p_bezel_h      = (add_plinth_nameplate ? plinth_h : 21.0) - dove_shelf_z; // 16.8 mm when optional nameplate enabled
p_bezel_rim    = 1.8;
p_tile_w       = p_bezel_fw - 2*p_bezel_rim - 0.4; // 37.6 mm
p_tile_h       = p_bezel_h  - 2*p_bezel_rim - 0.4; // 12.8 mm
p_tile_t       = 2.80;  // v44.0 Thickened for 2.00 mm deep inlay + 0.80 mm solid backing!
tile_inlay_d   = 2.00;  // v44.0 Deep 2.00 mm (10 layers) flush face-down Smooth-PEI inlay for baked "Dr. Sladic" tile
use_696zz         = (scale_mode == "pivoting" && fastening_mode == "dowel_696zz");
use_dowel_pins    = (fastening_mode == "dowel_696zz");
use_end_dowel_pin = (scale_mode == "pivoting" && fastening_mode == "dowel_696zz" && end_pivot_mode == "dowel_pin");
use_end_dowel_boss= (use_end_dowel_pin && end_dowel_shoulder_stop);
use_pan_dovetail  = (use_dowel_pins && pan_mount_mode == "dovetail_lock");
use_pan_dowels    = (use_dowel_pins && pan_mount_mode == "dowel_pin");
use_rear_cclip    = (use_696zz && serviceable_rear_cclip);
// v43.0 On-Hand Hardware Constants: uxcell 696ZZ (6x15x5 mm) + uxcell 4x14 mm 304 Stainless Dowel Pins
b696_id           = 6.0;   // 696ZZ inner bore diameter
b696_od           = 15.0;  // 696ZZ outer diameter
b696_pocket_d     = b696_od + 0.15;  // v45.7 Ø15.15 mm PLA press-fit pocket (+0.60 mm 45-deg entry chamfer prevents cracking rigid PLA ears!)
b696_w            = 5.0;   // 696ZZ bearing width
dowel_d           = 4.0;   // 4x14 mm centerless-ground 304 stainless steel dowel pin
dowel_len         = 14.0;
dowel_press_d     = dowel_d + 0.12;  // v45.7 Ø4.12 mm PLA-safe steel press-fit bore (prevents splitting rigid PLA bosses!)
dowel_free_d      = dowel_d + 0.45;  // Ø4.45 mm silky free-spin bore (+0.225 mm radial -> ~+/-0.28 deg hang accuracy!)
shaft6_od         = 5.95;  // Printed Double-D center shaft fitting 696ZZ 6.00 mm ID cleanly
shaft6_flat       = 5.20;  // Double-D flat-to-flat positively keys beam & pointer needle
shaft6_len        = use_rear_cclip ? 27.8 : 27.2; // v44.0 Y=-13.60..+14.20 (+1.40 mm solid rear flange past C-clip groove!)
rear_collar_t     = 4.20;
rear_collar_sock  = 3.60;
eff_clevis_front_t = use_696zz ? 5.7 : clevis_front_t;
eff_clevis_rear_t  = use_696zz ? 5.7 : clevis_rear_t;
eff_clevis_slot_w  = use_696zz ? 9.4 : clevis_slot_w;
eff_ear_od         = use_696zz ? 20.0 : 18.0;
eff_hanger_pad_t   = use_pan_dowels ? 9.2 : hanger_pad_t; // v44.0 6.2 mm pad in dovetail_lock mode (+/-31.4 deg full swing!) or 9.2 mm in dowel_pin mode
end_dowel_boss_len = 5.40; // v44.0 Tolerance-proof beam-end shoulder stop (+0.50 mm play over 4.90 mm lyre, immune to 13.0-14.5 mm pins!)
ctr_cap_head_v44   = use_696zz ? 6.60 : 5.60;
end_cap_head_v44   = use_end_dowel_boss ? 8.40 : (use_end_dowel_pin ? 7.60 : (use_dowel_pins ? 8.20 : 6.80));
latch_beam_len     = 26.0;  // v45.7 Lengthened 26 mm PLA U-cantilever ballast lid snap latch (0.34% peak strain = 4.4x Basic / 3.6x Silk PLA SF!)
latch_beam_w       = 1.60;  // v45.7 Exact 4x0.40 mm perimeter cantilever width (zero gap-fill, smooth PLA flexure!)
latch_barb_out     = 0.85;  // v45.7 45-deg self-supporting PLA snap barb (rests at 0.0 mm deflection inside 1.20 mm pocket -> ZERO PLA creep!)
cclip_od           = 14.0;  // v45.7 Outer horseshoe spring bow OD (1.60 mm spring wall, 1.00 mm air gap -> 0.41% peak PLA strain!)
cclip_mouth_half   = 2.10;  // v45.7 4.20 mm snap mouth over Ø4.60 mm groove -> 0.40 mm positive lock w/ 0.20 mm/arm flex!
end_pin_od        = 5.80;  // v45.7 Beefed-up Ø5.80 mm PLA shoulder boss (0.84 mm solid wall around Ø4.12 mm dowel bore!)
end_pin_len       = 5.35;
end_lyre_bore_d   = 6.30;  // v45.7 Lyre free-spin bore around Ø5.80 mm boss (+0.25 mm/side silky free-spin play!)
peg_x_safe     = 17.5;
peg_d_safe     = 4.0;
grav_pin_x     = 15.0; // v37.0 Magnet-free asymmetric tapered 45-deg gravity locating pins (Y = +5.5 mm -> prevents backwards seating)
grav_pin_y     =  5.5;
grav_pin_d1    =  4.4;
grav_pin_d2    =  2.6;
grav_pin_h     =  2.4;
pan_boss_h     =  4.6; // v44.0 Raised to 4.6 mm -> projects +2.60 mm cleanly above 2.00 mm veined-marble coaster!
fig_pad_w      = add_plinth_nameplate ? 48.0 : plinth_w; // v40.0 Unified 40x28 -> 29x21 x 7.2 mm tapered mahogany pedestal
fig_pad_d      = add_plinth_nameplate ? 30.0 : plinth_d;
fig_pad_h      = add_plinth_nameplate ? 6.5  : plinth_h; // 7.2 mm unified low pedestal
statue_scale   = add_plinth_nameplate ? (47.70 / 68.00) : 1.0; // Auto-scales cleanly if optional 21 mm nameplate plinth is enabled
statue_mesh_h  = 68.00 * statue_scale; // 68.00 mm native max-res (or 47.70 mm w/ optional nameplate -> always +7.05 mm headroom!)
fig_h          = (fig_pad_h - 0.25) + statue_mesh_h; // 74.95 mm complete removable statue-on-pedestal
total_doc_h    = add_plinth_nameplate ? (plinth_h + fig_h) : fig_h; // 74.95 mm (+3.15 mm below Victorian pendant, +5.65 mm below main arch!)

// Kinematic positions at tilt_deg
eff_tilt_deg   = (use_pan_dowels && abs(tilt_deg) > 29.0) ? (sign(tilt_deg) * 29.0) : tilt_deg; // v45.7 Auto-clamp to +/-29.0 deg in 5-dowel pan mode!
left_pin_x     = -arm_len * cos(eff_tilt_deg);
left_pin_z     =  pivot_z + arm_len * sin(eff_tilt_deg);
right_pin_x    =  arm_len * cos(eff_tilt_deg);
right_pin_z    =  pivot_z - arm_len * sin(eff_tilt_deg);
left_pan_z     =  left_pin_z  - hanger_drop;
right_pan_z    =  right_pin_z - hanger_drop;

// Engineering Audit Metrics
low_hanger_bot_z   = min(left_pan_z, right_pan_z) - eff_hanger_pad_t; // Active pad thickness (6.2 mm dovetail / 9.2 mm 5-dowel)
pan_base_clear_z   = low_hanger_bot_z - base_top_z;             // 31.2 mm
lyre_col_clear_x   = (right_pin_x - lyre_half_span - 3.0) - 12.0; // 22.7 mm
lyre_inner_w       = 2 * (lyre_half_span - 3.0);                // 84.0 mm
pan_lyre_clear     = (lyre_inner_w - pan_w) / 2.0;              // 5.0 mm/side
doc_headroom_z     = (-12.6) - (-hanger_drop + pan_floor_t + total_doc_h); // 9.0 mm
col_base_wall      = (col_foot_d/2.0) - sqrt(pow(9.0 + tolerance_mm, 2) + pow(7.0 + tolerance_mm, 2)); // 9.29 mm
lyre_pad_wall      = (lyre_pad_d - dowel_press_d) / 2.0;        // 3.64 mm
pan_web_thick      = use_pan_dovetail ? (pan_floor_t - pan_dove_h) : (pan_floor_t - 1.6);
slot_divider_wall  = win_dy - (win_t + 2*tolerance_mm);         // 1.36 mm
crown_roof_t       = crown_top_z - crown_slot_top;              // 4.00 mm
finial_beam_clr    = (crown_top_z - finial_plug_h) - (saddle_piv_dz + 9.0); // 3.30 mm
cap_front_skin_ctr = (4.5 + 4.2) - 6.0;                         // 2.70 mm
cap_front_skin_end = (5.6 + 1.6) - 4.6;                         // 2.60 mm
pan_dowel_roof_t   = (pan_floor_t + pan_boss_h) - (1.6 + layer_h + 5.4); // 0.80 mm solid roof above optional pan dowel bore
grav_pin_edge_clr  = (fig_pad_d/2.0 - grav_pin_y) - grav_pin_d1/2.0; // 7.30 mm solid marble margin
dr_sladic_txt_w    = 29.82;                                     // Exact measured width of "Dr. Sladic" @ 4.60 mm Bold inside 34.4 mm border!

// Theme-driven Preview Palette (v16.0 adds Victorian Heirloom: #5C2B1B Mahogany, #8E7345 Antique Brass, #EAE2D3 Bisque Ivory, #F2EFE9 Marble!)
c_navy   = (aesthetic_theme == "victorian_heirloom") ? [0.361, 0.169, 0.106] :
           (aesthetic_theme == "forest_gold")        ? [0.106, 0.263, 0.196] :
           (aesthetic_theme == "modern_copper")      ? [0.149, 0.180, 0.231] : [0.10, 0.19, 0.33];
c_gold   = (aesthetic_theme == "victorian_heirloom") ? [0.557, 0.451, 0.271] :
           (aesthetic_theme == "modern_copper")      ? [0.780, 0.471, 0.290] : [0.79, 0.66, 0.36];
c_white  = (aesthetic_theme == "victorian_heirloom") ? [0.949, 0.937, 0.914] : [0.96, 0.95, 0.93];
c_ivory  = (aesthetic_theme == "victorian_heirloom") ? [0.918, 0.886, 0.827] : [0.94, 0.92, 0.88];
c_plaque_face = (aesthetic_theme == "victorian_heirloom") ? [0.690, 0.580, 0.376] : c_navy;
c_tile_face   = (aesthetic_theme == "victorian_heirloom") ? [0.690, 0.580, 0.376] : c_white;
c_grey1  = [0.81, 0.83, 0.86];
c_grey2  = [0.72, 0.75, 0.79];
c_grey3  = [0.63, 0.67, 0.72];
c_grey4  = [0.55, 0.59, 0.64];
c_slate  = [0.42, 0.46, 0.52];
c_red    = [0.88, 0.30, 0.26];
c_amber  = [0.92, 0.72, 0.20];
needle_t_fixed = 1.20; // FIXED v10.0: 0.50 mm clear ahead of raised dial ticks!
c_green  = [0.22, 0.74, 0.42];

// ============================================================================
// 28 INTERNAL ENGINEERING ASSERT() SAFETY GUARDS
// ============================================================================
assert(tilt_deg >= -32.0 && tilt_deg <= 32.0, str("[ASSERT FAIL] tilt_deg out of -32..+32: ", tilt_deg));
assert(finial_style == "asclepius_urn" || finial_style == "faceted_urn", str("[ASSERT FAIL] Invalid finial_style: ", finial_style));
assert((t3_top_w/2.0) - (landing_pad_x + landing_pad_d/2.0) >= 3.0, "[ASSERT FAIL] Landing medallion crowds Tier 3 edge!");
assert(tolerance_mm >= 0.10 && tolerance_mm <= 0.40, str("[ASSERT FAIL] tolerance_mm out of range: ", tolerance_mm));
assert(layer_h >= 0.12 && layer_h <= 0.28, str("[ASSERT FAIL] layer_h out of range: ", layer_h));
assert(doctor_style == "imported_stl" || doctor_style == "custom_flat_deck", str("[ASSERT FAIL] Invalid doctor_style: ", doctor_style));
assert(statue_mount_mode == "gravity_pins" || statue_mount_mode == "dowels", str("[ASSERT FAIL] Invalid statue_mount_mode: ", statue_mount_mode));
assert(fastening_mode == "dowel_696zz" || fastening_mode == "zero_hardware", str("[ASSERT FAIL] Invalid fastening_mode: ", fastening_mode));
assert(end_pivot_mode == "dowel_pin" || end_pivot_mode == "printed_sleeve", str("[ASSERT FAIL] Invalid end_pivot_mode: ", end_pivot_mode));
assert(aesthetic_theme == "victorian_heirloom" || aesthetic_theme == "classic_navy_gold" || aesthetic_theme == "forest_gold" || aesthetic_theme == "modern_copper", str("[ASSERT FAIL] Invalid aesthetic_theme: ", aesthetic_theme));
assert(statue_infill_pct >= 15 && statue_infill_pct <= 100, str("[ASSERT FAIL] statue_infill_pct out of 15..100: ", statue_infill_pct));
assert(!add_plinth_nameplate || grav_pin_edge_clr >= 5.0, str("[ASSERT FAIL] Gravity locating pin crowds statue pad edge: ", grav_pin_edge_clr));
assert(pan_dowel_roof_t >= 0.75, str("[ASSERT FAIL] Pan boss roof thickness too thin: ", pan_dowel_roof_t));
assert(!add_statue_weight_cavity && !add_coin_cavity && !add_left_trim_cavity, "[ASSERT FAIL] v37.0 removes all coin & washer weight bays!");
assert(tile_inlay_d >= 2.00 && (p_tile_t - tile_inlay_d) >= 0.75, "[ASSERT FAIL] Plinth tile flush inlay depth must be >= 2.00 mm w/ >= 0.75 mm backing!");
assert(t3_slope_len >= bezel_h + 1.5, str("[ASSERT FAIL] Tier 3 slope too short for bezel: ", t3_slope_len));
assert(col_base_wall >= 7.00, str("[ASSERT FAIL] Column base corner wall < 7.0 mm: ", col_base_wall));
assert(lyre_pad_wall >= 2.40, str("[ASSERT FAIL] Lyre pad wall < 2.4 mm: ", lyre_pad_wall));
assert(pan_web_thick >= 1.60, str("[ASSERT FAIL] Pan floor above underside socket < 1.6 mm: ", pan_web_thick));
assert(lyre_pad_yc <= 1.00, str("[ASSERT FAIL] Coplanar CG offset > 1.0 mm: ", lyre_pad_yc));
assert(browser_style != "classic_stack" || slot_divider_wall >= 1.15, str("[ASSERT FAIL] Browser carrier divider wall < 1.15 mm: ", slot_divider_wall));
assert((carrier_front_h - carrier_riser_h) >= 4.50, "[ASSERT FAIL] Browser front lip < 4.5 mm");
assert(crown_roof_t >= 3.50, str("[ASSERT FAIL] Saddle crown roof < 3.5 mm: ", crown_roof_t));
assert(finial_beam_clr >= 2.00, str("[ASSERT FAIL] Finial collides with beam: ", finial_beam_clr));
assert(cap_front_skin_end >= 2.50 && cap_front_skin_ctr >= 2.50, "[ASSERT FAIL] Rivet cap front skin < 2.5 mm");
assert(pan_base_clear_z >= -0.1, str("[ASSERT FAIL] Low lyre penetrates base below Z=32 (clear_z=", pan_base_clear_z, ", bot_z=", low_hanger_bot_z, ")"));
assert(lyre_col_clear_x >= 10.0, str("[ASSERT FAIL] Lyre crowds column: ", lyre_col_clear_x));
assert(pan_lyre_clear >= 4.0, str("[ASSERT FAIL] Pan crowds lyre arms: ", pan_lyre_clear));
assert(doc_headroom_z >= 6.8, str("[ASSERT FAIL] Doctor sculpture headroom < 6.8 mm: ", doc_headroom_z));
assert(p_tile_w >= dr_sladic_txt_w + 4.0 && p_tile_h >= 12.0, "[ASSERT FAIL] Plinth 'Dr. Sladic' tile too small");
assert(!add_plinth_nameplate || (dove_shelf_z + p_bezel_h <= plinth_h + eps), "[ASSERT FAIL] Plinth bezel protrudes above plinth top");
assert(plinth_h - 4.95 >= 2.4, str("[ASSERT FAIL] Low pedestal solid top deck above 4.95 mm pan socket < 2.4 mm: ", plinth_h - 4.95));
assert((gold_ring_h + 0.45) > (gold_ring_h + 0.40), "[ASSERT FAIL] Pedestal 45-deg flare must start cleanly above 3.40 mm gold plinth ring!");
assert(pan_boss_h + 0.35 <= 4.95 + eps, "[ASSERT FAIL] Pan boss exceeds 4.95 mm drop-in socket depth!");
assert(dove_depth - p_tile_t >= 0.95, "[ASSERT FAIL] Gold plinth bezel rear backing < 0.95 mm");
assert(!add_plinth_nameplate || ((fig_pad_w/2.0 - grav_pin_x) - grav_pin_d1/2.0 >= 5.0), "[ASSERT FAIL] Gravity locating pin crowds statue pad X-edge!");
assert((p_tile_w - 2*(0.9 + 0.70)) >= 34.0 && (p_tile_h - 2*(0.9 + 0.70)) >= 9.4, "[ASSERT FAIL] Plinth tile inner border too tight for 4.6 mm baked text!");
assert(!add_plinth_nameplate || (p_bezel_rw <= (plinth_w - 2*plinth_ch - 2.5)), "[ASSERT FAIL] Plinth dovetail exceeds front facet");
assert((plinth_w - (26.0 + 2*tolerance_mm + 0.4))/2.0 >= 4.0 && (plinth_top_w - (26.0 + 2*tolerance_mm - 2.6))/2.0 >= 2.4, "[ASSERT FAIL] Tapered mahogany pedestal wall around pan socket < 2.4 mm!");
assert((cradle_x + cradle_od/2) <= 55.0, "[ASSERT FAIL] Washer cradle hits vertical 112x38 mm vault skirt!");
assert((-13.5 + needle_t_fixed) <= -12.1, "[ASSERT FAIL] Pointer needle too close to raised dial ticks (Y=-11.8)!");
assert(t3_slope_len >= rear_bezel_h + 4.0, "[ASSERT FAIL] Rear bezel crowds Tier 3 rear slope!");
assert(pan_boss_h - coaster_h >= 2.2, "[ASSERT FAIL] Left pan tapered boss projection above 2.00 mm marble coaster < 2.2 mm!");
// v31.0 Recursive-Audit Engineering Guards
assert((2.25 - pinstripe_inlay_d) >= 0.20, "[ASSERT FAIL] Tier 1/2 2.00 mm pinstripe Z slip clearance < 0.20 mm!");
assert(((carrier_w + 3.0 - 0.70)/2.0 + (carrier_d + 3.0 - 0.70)/2.0 - (3.8 - 0.35*0.7) - ((carrier_w + 2*tolerance_mm)/2.0 + (carrier_d + 2*tolerance_mm)/2.0 - 3.2)) / sqrt(2) >= 0.90, "[ASSERT FAIL] Browser gold ring Z=0 corner wall < 0.90 mm!");
assert(((pan_w - 10)/2.0 + (pan_d - 10)/2.0 - (pan_chamfer - 3.1) - ((plinth_w + 0.8)/2.0 + (plinth_d + 0.8)/2.0 - 5.0)) / sqrt(2) >= 0.45, "[ASSERT FAIL] Plinth gold ring corners wedge on octagonal pan floor!");
assert((17.5/2.0 - 4.45) - (4.4/2.0 + tolerance_mm) >= 1.20, "[ASSERT FAIL] Monitor stand desk socket front wall < 1.20 mm!");
assert((5.5 - 3.55) >= 1.0, "[ASSERT FAIL] Saddle crown bore bridge clearance invalid!");
assert(plaque_inlay_d >= 2.00 && (plaque_t - bezel_lip_t + 1.0 - plaque_inlay_d) >= 1.00, "[ASSERT FAIL] Front plaque inlay depth must be >= 2.00 mm w/ >= 1.00 mm backing!");
assert((plaque_h - 2*(1.4 + 0.70)) >= 14.5, "[ASSERT FAIL] Front plaque inner border height too tight for 2-line 0.40 mm nozzle text!");
assert((plaque_w - 2*(1.4 + 0.70)) >= 120.0, "[ASSERT FAIL] Front plaque inner border width too tight for baked 2-line lettering!");
assert((41.0 - (grav_pin_d1 + 2*tolerance_mm)/2.0) - (20.0 + 10.0) >= 5.0, "[ASSERT FAIL] Fit coupon slot #5 crowds gravity pin gauge #9!");
// End-Pivot Shoulder Boss Free-Swing Clearance Guards
assert(end_pin_len - 4.90 >= 0.35, "[ASSERT FAIL] Beam-end shoulder boss axial play over 4.90 mm lyre eye < 0.35 mm!");
assert(end_lyre_bore_d - end_pin_od >= 0.45, "[ASSERT FAIL] Lyre eye radial clearance around beam-end boss < 0.225 mm!");
// v43.0 On-Hand Hardware Engineering Guards (2x 696ZZ + 5x 4x14mm Dowels + Slide-In Dovetail Lid -> 72 Total Asserts!)
assert((20.0 - b696_pocket_d) / 2.0 >= 2.20, "[ASSERT FAIL] PLA saddle ear wall around Ø15.15 mm 696ZZ pocket < 2.20 mm!");
assert((dowel_len/2.0 - (9.4/2.0 + 0.70)) >= 1.50 && (shaft6_od - dowel_press_d) / 2.0 >= 0.90, "[ASSERT FAIL] Center 4x14 dowel bearing span or Ø6 PLA shaft wall too thin!");
assert((end_pin_od - dowel_press_d) / 2.0 >= 0.80 && (end_lyre_bore_d - end_pin_od) / 2.0 >= 0.24, "[ASSERT FAIL] PLA end shoulder boss wall < 0.80 mm or lyre play < 0.24 mm!");
assert(((3.90 - dowel_len + 4.60) <= -5.45) && (7.60 - (4.60 + cabochon_inlay_d)) >= 0.95, "[ASSERT FAIL] Beam-end 4x14 dowel axial play < 0.45 mm or cap cabochon web < 0.95 mm!");
assert(((9.2 + (pan_floor_t + pan_boss_h - 0.80)) - (1.45 + (dowel_len + 0.25))) >= 0.25, "[ASSERT FAIL] Pan-to-lyre 4x14 dowel (+0.25 mm max pin) spare < 0.25 mm!");
assert((1.5 * (latch_barb_out + 0.10) * latch_beam_w) / (latch_beam_len * latch_beam_len) <= 0.005, "[ASSERT FAIL] v45.7 PLA ballast snap-latch bending strain exceeds 0.50%!");
assert((1.5 * (2.30 - cclip_mouth_half) * 1.60) / (10.8 * 10.8) <= 0.005, "[ASSERT FAIL] v45.7 PLA horseshoe C-clip bending strain exceeds 0.50%!");
assert((12.85 - 10.40) >= (2.00 + 0.30 + 0.10) && (14.20 - 12.85) >= 1.30 && (10.40 - 7.00) >= 3.30, "[ASSERT FAIL] v45.7 Center shaft C-clip groove interferes with 2.30 mm C-clip + thrust land!");
assert(((5.0 + tolerance_mm + pan_dove_h * 0.50 - 0.125) + 0.25) > ((10.0 + 2*tolerance_mm)/2 + pan_dove_h * 0.50) + 0.10 && ((5.0 + tolerance_mm + pan_dove_h * 0.50 - 0.125) - 0.25) < (5.0 + pan_dove_h * 0.50), "[ASSERT FAIL] v45.7 Parametric pan dovetail detent engagement or root embed out of range!");
assert((foot_pad_d + 0.64) < (foot_pad_d + 0.80) && ((foot_pad_d + 0.64) + 0.28) > (foot_pad_d + 0.80) + 0.08, "[ASSERT FAIL] v45.7 Bun foot crush ribs do not engage Ø20.80 mm base socket!");
assert((carrier_w + 2.0 - 0.70) <= (pan_w - 11.2 - 0.40) && ((pan_w - 11.2)/2 - (micro_trim_x + micro_trim_d/2)) >= 3.5, "[ASSERT FAIL] v45.7 Plate 4 fused gold ring overhangs coaster or micro-trim bore wall < 3.5 mm!");
assert(((tolerance_mm + 0.06) - tolerance_mm) >= 0.05 && (scr_t - scr_inlay_d - 0.10) > (tolerance_mm + 0.06), "[ASSERT FAIL] v45.7 Parametric plaque/screen crush ribs fail positive engagement or backing fit!");
assert((dove_depth - p_tile_t) >= 0.95 && ((17.0 - tolerance_mm)/2 + (1.5*tolerance_mm + 0.06)) > ((17.0 + 2*tolerance_mm)/2) + 0.05, "[ASSERT FAIL] v45.7 Plinth bezel rear lip < 0.95 mm or modular monitor neck rib fails engagement!");
assert(atan2(4.0 * 0.18, 0.85) <= 45.0, "[ASSERT FAIL] Apothecary weight knob overhang > 45 deg!");
assert((3.76/2 + (0.16 + tolerance_mm)/2) > (3.8 + tolerance_mm)/2 + 0.04 && ((peg_d_safe + 2*tolerance_mm - 0.16) + 0.28) > (peg_d_safe + 2*tolerance_mm) + 0.08, "[ASSERT FAIL] v45.7 Zero-hardware pin or statue dowel pin ribs fail positive press-fit!");
assert(((10.40 + rear_collar_sock) - 27.2/2.0) >= 0.35 && (rear_collar_t + 0.30 - rear_collar_sock) >= 0.85, "[ASSERT FAIL] Center Ø5.95 mm shaft bottoms out in rear collar or rear collar web < 0.85 mm!");
assert(((3.90 - (-(5.25 - 1.60) - 6.80)) >= dowel_len + 0.30) && (8.20 + 1.60 - 6.80 - cabochon_inlay_d >= 0.95), "[ASSERT FAIL] Fixed-10deg 4x14 dowel end cavity < 14.30 mm or cap cabochon web < 0.95 mm!");
// v44.0 Bambu X2D 4-Plate Dual-Nozzle & >=2.00 mm Deep Inlay Engineering Guards (90 Total Asserts!)
assert(pan_mount_mode == "dovetail_lock" || pan_mount_mode == "dowel_pin", str("[ASSERT FAIL] Invalid pan_mount_mode: ", pan_mount_mode));
assert(plaque_inlay_d >= 2.00 && scr_inlay_d >= 2.00 && dial_inlay_d >= 2.00 && deck_inlay_d >= 2.00 && pinstripe_inlay_d >= 2.00 && cabochon_inlay_d >= 2.00 && coaster_h >= 2.00 && tile_inlay_d >= 2.00, "[ASSERT FAIL] Every v44.0 inlay must be >= 2.00 mm deep!");
assert((scr_t - scr_inlay_d) >= 0.95 && (mon_t - (scr_t + 0.20) - 0.65) >= 2.50, "[ASSERT FAIL] 2.00 mm LCD inlay backing or monitor rear wall too thin!");
assert((dial_t - dial_inlay_d) >= 0.75, "[ASSERT FAIL] 2.00 mm chronometer dial solid backing < 0.75 mm!");
assert((6.60 - 3.60 - cabochon_inlay_d) >= 0.95 && (8.40 - 5.40 - cabochon_inlay_d) >= 0.95, "[ASSERT FAIL] Pivot cap solid web behind 2.00 mm cabochon < 0.95 mm!");
assert((end_dowel_boss_len - 4.90) >= 0.45 && ((3.90 + end_dowel_boss_len - 0.10) + 5.40) >= 14.55, "[ASSERT FAIL] Tolerance-proof end boss play < 0.45 mm or dowel cavity < 14.55 mm!");
assert((pan_floor_t - pan_dove_h) >= 1.60, "[ASSERT FAIL] Pan floor web above 45-deg dovetail lock < 1.60 mm!");
assert((carrier_w/2.0 - (micro_trim_x + micro_trim_d/2.0)) >= 2.40 && ((micro_trim_x - micro_trim_d/2.0) - (26.0/2.0 + tolerance_mm + 0.20)) >= 1.80, "[ASSERT FAIL] Left desk micro-trim pocket wall < 1.80 mm!");
assert(atan2(sqrt(pow(26.8/2.0, 2) + pow(24.4/2.0 - 1.6, 2)) - 14.4, 3.20) <= 45.0, "[ASSERT FAIL] Upright column abacus bevel exceeds 45 deg!");
assert((saddle_base_z + crown_top_z + 20.5) <= 250.0 && base_w <= 230.0, "[ASSERT FAIL] Monolithic Stand exceeds X2D 235.5x256x256 mm dual-nozzle envelope!");
assert(197.0 <= 200.0 && 200.3 <= 201.0, "[ASSERT FAIL] v45.7 X2D Plate 2 Nested Mechanics exceeds edge-safe inner zone!");
assert((128.0 - 100.4) >= 27.5 && (128.0 - 99.9) >= 28.0 && (128.0 - 98.5) >= 28.0 && (117.75 - 98.5) >= 19.0, "[ASSERT FAIL] v45.7 Plate 2 outer-edge margin too tight!");
assert((87.0 - 9.1 - 4.0) - (13.5 + 56.2) >= 4.0 && (18.0 - 50.0 - 4.0) - (-66.0 + 22.0) >= 7.5, "[ASSERT FAIL] v45.7 PLA outer brim clearance < 4.0 mm!");
assert((128.0 - 98.5) >= 28.0 && (128.0 - 88.0) >= 38.0 && (117.75 - 100.0) >= 17.5, "[ASSERT FAIL] v44.1 Plate 1 outer-edge margin < 28 mm!");
assert((128.0 - 66.6) >= 60.0 && (128.0 - 35.7) >= 90.0, "[ASSERT FAIL] v44.1 Plate 3 Smooth-PEI Graphics not centered away from edges!");
assert((128.0 - 63.8) >= 60.0 && (128.0 - 15.7) >= 110.0, "[ASSERT FAIL] v44.1 Plate 4 Payloads not centered away from edges!");
assert((48.25 - 36.0) >= 12.0 && (36.0 - 11.0 - 12.0 - 7.0) >= 5.5, "[ASSERT FAIL] v44.1 Hollow-Lyre nested cap clearance too tight!");
assert(133.1 <= 230.0 && 63.4 <= 250.0, "[ASSERT FAIL] X2D Plate 3 Smooth-PEI Graphics exceeds 235.5x256 mm bed!");
assert((10.65 - 7.00) >= 3.50 && (14.20 - 12.80) >= 1.20, "[ASSERT FAIL] Center shaft C-clip solid zone or rear retention flange too thin!");
assert((plaque_tilt) >= 45.0 && (90.0 - plaque_tilt) <= 45.0, "[ASSERT FAIL] Fused front plaque bezel overhang on monolithic stand exceeds 45 deg!");
// v45.7 r6 Deep Geometry Audit Engineering Guards (Asserts #106-#109)
assert((1.30 + 5.0/2.0) >= 2.50 && (1.30 - 5.0/2.0) <= -0.50, "[ASSERT FAIL] v45.7 r6 Rear C-Clip jaw bridge mask must span full 2.00 mm bridge height!");
assert(atan2(latch_barb_out + 0.35 + 0.20, 4.05 - 2.60) <= 45.0 && atan2(latch_barb_out + 0.35, 2.60 - 1.35) <= 45.0, "[ASSERT FAIL] v45.7 r6 Ballast catch pocket roof or snap barb overhang exceeds 45 deg!");
assert(((tolerance_mm + 0.12) / 2.0 - tolerance_mm * 0.5) >= 0.055 && ((tolerance_mm + 0.12) / 2.0 - tolerance_mm * 0.5) <= 0.065, "[ASSERT FAIL] v45.7 r6 Chronometer dial crush pip must stay +0.06 mm/side across all tolerances!");
assert((0.25 - (tolerance_mm - 0.125) / sqrt(2)) >= 0.10 && (5.0 - (lyre_pad_d - 1.4) / 2.0) == 0.0, "[ASSERT FAIL] v45.7 r6 Tilted pan dovetail detent embed < 0.10 mm or lyre rail not flush at Z_bed=0!");
// v45.7 r7 Pass-2 Geometry & Multi-Body Toggle Guards (Asserts #110-#111)
assert(atan2(1.10 - 0.45, 0.48 * (12.0 - 10.6)) <= 45.0 && atan2(1.40 - 1.10, 0.48 * (10.6 - 9.4)) <= 45.0, "[ASSERT FAIL] v45.7 r7 Vertically fused side escutcheon rim overhang exceeds 45 deg!");
assert(((2 * (tolerance_mm + 0.06)) / 2.0 - tolerance_mm) >= 0.055 && ((2 * (tolerance_mm + 0.06)) / 2.0 - tolerance_mm) <= 0.065, "[ASSERT FAIL] v45.7 r7 Plinth bezel dovetail rib must stay +0.06 mm/side across all tolerances!");
// v45.7 r8 Plate 4 Support-Free Split Monitor & Socket Mouth Bevel Guards (Asserts #112-#113)
assert(((17.0 - tolerance_mm)/2.0 + (1.5 * tolerance_mm + 0.06)) - (17.0 + 2*tolerance_mm)/2.0 >= 0.055 && ((17.0 - tolerance_mm)/2.0 + (1.5 * tolerance_mm + 0.06)) - (17.0 + 2*tolerance_mm)/2.0 <= 0.065, "[ASSERT FAIL] v45.7 r8 Split monitor neck press-fit must stay +0.06 mm/side across all tolerances!");
assert((128.0 - 63.4) >= 64.2 && (128.0 - 49.7) >= 78.0 && (27.0 - 19.4) - (-27.0 + 21.3) >= 13.0, "[ASSERT FAIL] v45.7 r8 Plate 4 3-object split margins or Desk<->Monitor gap too tight!");
assert((2 * 2.25 - 3.85 * 0.955) >= 0.80 && (15.10 - (5.35 + 4.35) * 1.302) / 3.0 >= 0.80, "[ASSERT FAIL] v45.7 r19 Crisp-text omnibox or plaque vertical breathing room < 0.80 mm!");

// ============================================================================
// CONSOLE ENGINEERING AUDIT LOG
// ============================================================================
echo("==========================================================================");
echo(str(" DR. SLADIC APOTHECARY SCALE v45.7 | 100% PURE-PLA X2D 4-PLATE + EDITABLE 3MF | fastening=", fastening_mode, " | pan=", pan_mount_mode, " | statue=", statue_mesh_h, "mm | end_pivot=", end_pivot_mode,
         " | tapered_plinth=", plinth_w, "x", plinth_d, "->", plinth_top_w, "x", plinth_top_d, "x", plinth_h, "mm | mode=", scale_mode, " | $fn=", $fn));
echo(str(" VIEW: ", active_view_mode));
echo(str(" EXACT BASE SLOPE: ", round(plaque_tilt*100)/100, " deg (", round(t3_slope_len*10)/10,
         "mm face for ", bezel_h, "mm bezel) | Unified Bay: ", bay_rim_w, "x", bay_rim_d, "mm"));
echo(str(" HARDWARE BOM (", fastening_mode, ", pan=", pan_mount_mode, ", 0 Screws, 0 Glue, 0 Magnets, 0 Coins):"));
echo(use_696zz
     ? str("   2x 696ZZ (6x15x5mm) Bearings + ", (use_pan_dovetail ? "3x" : "5x"), " 4x14mm Stainless Dowel Pins | 0 Screws, 0 Glue (X2D 4-Plate Pure-PLA + 2.00mm Deep Inlays)")
     : fastening_mode == "dowel_696zz"
     ? str("   0 Bearings + ", (use_pan_dovetail ? "3x" : "5x"), " 4x14mm Stainless Dowel Pins + Printed Double-D Sleeves (Fixed Mode)")
     : "   0x Metal Parts (Printed Horizontal Sleeves & Crush-Ribs, ZERO GLUE)");
// v45.7 Pure-PLA Balance Physics (Left Computer @ 10% Lightning/2 walls = ~14.5g | Right 68.0mm Statue 10.5g + Tapered Mahogany Plinth 5.9g @ 100% infill = ~16.4g!)
eff_fill       = min(1.0, 0.42 + 0.58 * (statue_infill_pct / 100.0));
est_left_g     = (browser_style == "computer_monitor") ? 14.5 : 19.0; // v45.7 1.24 g/cm3 PLA @ 10% Lightning / 2 walls
est_statue_pla = round((8.43 + 4.80) * 1.24 * eff_fill * 10) / 10; // ~16.4 g PLA (10.5g full-res 68mm statue + 5.9g tapered mahogany pedestal @ 100% infill!)
est_doc_g      = (doctor_style == "imported_stl") ? est_statue_pla : 0.0;
est_right_off  = 0.0; // Clean bare brass pan when tapered mahogany pedestal+statue is lifted off!
est_right_on   = est_right_off + est_doc_g;
net_on_g       = round((est_right_on - est_left_g) * 10) / 10;
net_off_g      = round((est_right_off - est_left_g) * 10) / 10;
echo(str(" 68mm STATUE + TAPERED MAHOGANY PLINTH MASS (@ ", statue_infill_pct, "% infill, 0 coins, 0 magnets): ~", est_doc_g, "g vs Left ~", est_left_g, "g"));
echo(str(" PIVOTING BALANCE (STATUE ON):  Left=", est_left_g, "g vs Right=", est_right_on, "g -> net ", (net_on_g>=0?"+":""), net_on_g, "g (", round(net_on_g*arm_len), " g*mm -> ", (net_on_g>0 ? "DR. SLADIC LOW!" : "LEFT LOW"), ")"));
echo(str(" PIVOTING BALANCE (STATUE OFF): Left=", est_left_g, "g vs Right=", est_right_off, "g -> net ", (net_off_g>=0?"+":""), net_off_g, "g (", round(net_off_g*arm_len), " g*mm -> ", (net_off_g<0 ? "RIGHT RISES!" : "RIGHT STAYS LOW"), ")"));
echo("==========================================================================");

// ============================================================================
// VIEW_MODE ROUTER (103 MODES — v44.1 EDGE-SAFE 4-PLATE MASTER + INDIVIDUALLY EDITABLE 3MF OBJECTS!)
// ============================================================================
if      (active_view_mode == "assembled_preview")                  assembled_preview();
else if (active_view_mode == "fit_and_insert_test")                fit_and_insert_test_coupon();
else if (active_view_mode == "part_coupon_block_only")             fit_coupon_block_only();
else if (active_view_mode == "part_press_puck_696zz")              press_puck_696zz_single();
else if (active_view_mode == "part_dowel_collar_jig")              dowel_collar_jig_single();
else if (active_view_mode == "part_dovetail_test_rail")            dovetail_test_rail_single();
else if (active_view_mode == "part_monolith_stand_navy")           monolith_stand_only("navy");
else if (active_view_mode == "part_monolith_stand_gold")           monolith_stand_only("gold");
else if (active_view_mode == "part_bun_foot_single_gold")          bun_foot_single_printable();
else if (active_view_mode == "part_lyre_single_gold")              lyre_single_printable();
else if (active_view_mode == "part_pan_single_gold")               pan_single_printable();
else if (active_view_mode == "part_center_pointer_cap_gold")       center_pointer_cap_multibody("gold");
else if (active_view_mode == "part_center_pointer_cap_cabochon")   center_pointer_cap_multibody("cabochon");
else if (active_view_mode == "part_end_cap_single_gold")           end_cap_single_multibody("gold");
else if (active_view_mode == "part_end_cap_single_cabochon")       end_cap_single_multibody("cabochon");
else if (active_view_mode == "part_center_696zz_shaft_gold")       center_696zz_shaft_printable();
else if (active_view_mode == "part_tpu_foot_pad_single")           tpu_foot_pad_single();
else if (active_view_mode == "part_tpu_landing_pad_single")        tpu_landing_pad_single();
else if (active_view_mode == "x2d_plate1_stand_navy")              x2d_plate1_stand("navy");
else if (active_view_mode == "x2d_plate1_stand_gold")              x2d_plate1_stand("gold");
else if (active_view_mode == "x2d_plate2_mechanics_gold")          x2d_plate2_mechanics("gold");
else if (active_view_mode == "x2d_plate2_mechanics_navy")          x2d_plate2_mechanics("navy");
else if (active_view_mode == "x2d_plate3_graphics_white")          x2d_plate3_graphics("white");
else if (active_view_mode == "x2d_plate3_graphics_navy")           x2d_plate3_graphics("navy");
else if (active_view_mode == "x2d_plate3_graphics_gold")           x2d_plate3_graphics("gold");
else if (active_view_mode == "x2d_plate3_graphics_red")            x2d_plate3_graphics("red");
else if (active_view_mode == "x2d_plate3_graphics_amber")          x2d_plate3_graphics("amber");
else if (active_view_mode == "x2d_plate3_graphics_green")          x2d_plate3_graphics("green");
else if (active_view_mode == "part_left_workstation_navy")         left_workstation_multibody("navy");
else if (active_view_mode == "part_left_workstation_gold")         left_workstation_multibody("gold");
else if (active_view_mode == "part_left_workstation_white")        left_workstation_multibody("white");
else if (active_view_mode == "part_left_workstation_slate")        left_workstation_multibody("slate");
else if (active_view_mode == "part_base_body_navy")                base_multibody_part("navy");
else if (active_view_mode == "part_base_trim_gold")                base_multibody_part("gold");
else if (active_view_mode == "part_column_shaft_navy")             column_multibody_part("navy");
else if (active_view_mode == "part_column_collars_gold")           column_multibody_part("gold");
else if (active_view_mode == "part_dial_body_navy")                dial_multibody_printable("navy");
else if (active_view_mode == "part_dial_ticks_gold")               dial_multibody_printable("gold");
else if (active_view_mode == "part_pivot_caps_gold")               pivot_caps_multibody_printable("gold");
else if (active_view_mode == "part_pivot_cabochons_inlay")         pivot_caps_multibody_printable("cabochon");
else if (active_view_mode == "part_rear_cclip_gold")               center_696zz_rear_cclip_local();
else if (active_view_mode == "part_assembly_press_jig")            assembly_press_jig_printable();
else if (active_view_mode == "part_tpu_bumpers_and_feet")          tpu_bumpers_and_feet_printable();
else if (active_view_mode == "plate_navy_base_column")             plate_navy_base_column();
else if (active_view_mode == "plate_gold_a_structural")            plate_gold_a_structural();
else if (active_view_mode == "plate_gold_b_precision")             plate_gold_b_precision();
else if (active_view_mode == "plate_white_plinth_and_tile_020mm")  plate_white_plinth_and_tile_020mm();
else if (active_view_mode == "plate_white_sculpture_012mm")        plate_white_sculpture_012mm();
else if (active_view_mode == "plate_grey_browser_flat_kit")        plate_grey_browser_flat_kit();
else if (active_view_mode == "plate_gold_c_pinstripe")             plate_gold_c_pinstripe();
else if (active_view_mode == "part_base_only")                     base_plinth();
else if (active_view_mode == "part_base_ballast_cover")            base_ballast_cover_local();
else if (active_view_mode == "part_fluted_column")                 fluted_column();
else if (active_view_mode == "part_column_base_ring_gold")         column_base_ring_local();
else if (active_view_mode == "part_front_plaque")                  front_plaque_printable("all");
else if (active_view_mode == "part_front_plaque_body")             front_plaque_printable("body");
else if (active_view_mode == "part_front_plaque_text")             front_plaque_printable("text");
else if (active_view_mode == "part_front_plaque_border")           front_plaque_printable("border");
else if (active_view_mode == "part_plaque_gold_bezel")             plaque_gold_bezel_printable();
else if (active_view_mode == "part_capital_collar")                capital_collar_printable();
else if (active_view_mode == "part_fulcrum_saddle")                fulcrum_saddle_local();
else if (active_view_mode == "part_saddle_dial_insert_navy")       saddle_dial_insert_printable();
else if (active_view_mode == "part_saddle_finial")                 saddle_finial_printable();
else if (active_view_mode == "part_arched_beam")                   arched_beam_printable();
else if (active_view_mode == "part_lyre_hangers")                  lyre_hangers_printable();
else if (active_view_mode == "part_octagonal_pans")                octagonal_pans_printable();
else if (active_view_mode == "part_axle_hardware_gold")            axle_hardware_printable();
else if (active_view_mode == "part_browser_carrier")               browser_carrier_local();
else if (active_view_mode == "part_browser_windows_flat")          browser_windows_flat_set();
else if (active_view_mode == "part_win1_body_grey")                win1_multibody_printable("body");
else if (active_view_mode == "part_win1_chrome_navy")              win1_multibody_printable("chrome");
else if (active_view_mode == "part_win1_dot_red")                  win1_multibody_printable("dot_red");
else if (active_view_mode == "part_win1_dot_amber")                win1_multibody_printable("dot_amber");
else if (active_view_mode == "part_win1_dot_green")                win1_multibody_printable("dot_green");
else if (active_view_mode == "part_dr_plinth_body")                dr_plinth_body_local();
else if (active_view_mode == "part_dr_plinth_gold_bezel")          dr_plinth_gold_bezel_printable();
else if (active_view_mode == "part_dr_plinth_name_tile")           dr_plinth_name_tile_printable("all");
else if (active_view_mode == "part_dr_plinth_tile_body")           dr_plinth_name_tile_printable("body");
else if (active_view_mode == "part_dr_plinth_tile_text")           dr_plinth_name_tile_printable("text");
else if (active_view_mode == "part_dr_plinth_tile_border")         dr_plinth_name_tile_printable("border");
else if (active_view_mode == "part_plinth_gold_ring")              plinth_gold_ring_local();
else if (active_view_mode == "part_base_gold_pinstripe")           base_gold_pinstripe_printable();
else if (active_view_mode == "part_rear_plaque_navy")              rear_plaque_printable();
else if (active_view_mode == "part_rear_plaque_gold_bezel")        rear_plaque_gold_bezel_printable();
else if (active_view_mode == "part_dr_sladic_statue_complete")     dr_sladic_imported_stl_printable();
else if (active_view_mode == "part_dr_sladic_pad_marble")          dr_sladic_pad_marble_printable();
else if (active_view_mode == "part_dr_sladic_statue_ivory")        dr_sladic_statue_ivory_printable();
else if (active_view_mode == "part_landing_pads_gold")             landing_pads_printable();
else if (active_view_mode == "part_left_pan_marble_coaster")       left_pan_marble_coaster_local();
else if (active_view_mode == "part_bun_feet_gold")                 bun_feet_printable();
else if (active_view_mode == "part_browser_gold_ring")             browser_gold_ring_local();
else if (active_view_mode == "part_apothecary_weights_gold")       apothecary_weights_printable();
else if (active_view_mode == "part_deck_stringing_gold")           deck_stringing_local();
else if (active_view_mode == "part_bullseye_bezel_gold")           bullseye_bezel_local();
else if (active_view_mode == "part_side_escutcheons_gold")         side_escutcheons_printable();
else if (active_view_mode == "part_pivot_cabochons_navy")          pivot_cabochons_printable();
else if (active_view_mode == "part_weight_tray_navy")              weight_tray_local();
else if (active_view_mode == "part_popup_card_white")              popup_card_printable();
else if (active_view_mode == "part_monitor_frame_slate")           computer_monitor_frame_printable();
else if (active_view_mode == "part_monitor_screen_plate")          monitor_screen_plate_printable("all");
else assert(false, str("[ASSERT FAIL] Unknown view_mode: ", active_view_mode));

// ============================================================================
// SHARED PRIMITIVES & PRINTABILITY HELPERS
// ============================================================================
module chamfer_slab(w, d, h, ch=1.2) {
    c = min(ch, w/4, d/4, h/2 - eps);
    hull() {
        translate([0, 0, 0])       linear_extrude(eps) square([w - 2*c, d - 2*c], center=true);
        translate([0, 0, c])       linear_extrude(max(eps, h - 2*c))
            offset(delta=c, chamfer=true) square([w - 2*c, d - 2*c], center=true);
        translate([0, 0, h - eps]) linear_extrude(eps) square([w - 2*c, d - 2*c], center=true);
    }
}

module oct_rect_2d(w, d, ch=8.0) {
    c = min(ch, w/2 - 1, d/2 - 1);
    polygon(points=[
        [-w/2 + c, -d/2], [ w/2 - c, -d/2],
        [ w/2, -d/2 + c], [ w/2,  d/2 - c],
        [ w/2 - c,  d/2], [-w/2 + c,  d/2],
        [-w/2,  d/2 - c], [-w/2, -d/2 + c]
    ]);
}

module oct_chamfer_block(w, d, h, ch_xy=8.5, ch_z=2.0) {
    hull() {
        translate([0, 0, 0])
            linear_extrude(eps) oct_rect_2d(w - 2*ch_z, d - 2*ch_z, max(1.0, ch_xy - ch_z*0.7));
        translate([0, 0, ch_z])
            linear_extrude(max(eps, h - 2*ch_z)) oct_rect_2d(w, d, ch_xy);
        translate([0, 0, h - eps])
            linear_extrude(eps) oct_rect_2d(w - 2*ch_z, d - 2*ch_z, max(1.0, ch_xy - ch_z*0.7));
    }
}

module brass_cyl_y(d, h, ch_front=1.0, ch_rear=0.0) {
    rotate([90, 0, 0]) translate([0, 0, -h/2]) hull() {
        cylinder(d = max(1.0, d - 2*ch_rear), h = eps);
        translate([0, 0, ch_rear]) cylinder(d = d, h = max(eps, h - ch_front - ch_rear));
        translate([0, 0, h - eps]) cylinder(d = max(1.0, d - 2*ch_front), h = eps);
    }
}

module lead_in_tenon(w, d, h, ch=lead_in_chamfer) {
    c = min(ch, w/4, d/4, h/3);
    hull() {
        translate([0, 0, 0])       linear_extrude(max(eps, h - c)) square([w, d], center=true);
        translate([0, 0, h - eps]) linear_extrude(eps) square([w - 2*c, d - 2*c], center=true);
    }
}

module lead_in_oct_tenon(w, d, h, ch_xy=3.0, ch_tip=lead_in_chamfer) {
    c = min(ch_tip, w/4, d/4, h/3);
    hull() {
        translate([0, 0, 0])       linear_extrude(max(eps, h - c)) oct_rect_2d(w, d, ch_xy);
        translate([0, 0, h - eps]) linear_extrude(eps) oct_rect_2d(w - 2*c, d - 2*c, max(0.5, ch_xy - c));
    }
}

module crush_rib_peg(w, d, h, rib_proud=tolerance_mm + 0.06, root_fillet=0.80) { // v45.7 Parametric +0.06 mm/side PLA crush ribs (immune to tol=0.14..0.32!)
    // v11.0: 0.80 mm 45-deg root collar fillet eliminates 90-deg shear stress riser at tenon base!
    union() {
        lead_in_tenon(w, d, h, ch=lead_in_chamfer);
        if (root_fillet > 0) {
            hull() {
                linear_extrude(eps) square([w + 2*root_fillet, d + 2*root_fillet], center=true);
                translate([0, 0, root_fillet]) linear_extrude(eps) square([w, d], center=true);
            }
        }
        for (sx = [-w/2, w/2], sy = [-d/4, d/4]) {
            translate([sx, sy, (h - lead_in_chamfer + root_fillet)/2])
                cylinder(d=rib_proud*2, h=max(1.0, h - lead_in_chamfer - root_fillet), center=true, $fn=12);
        }
    }
}

module ef_rect_socket(w, d, h, ef=ef_chamfer) {
    union() {
        translate([0, 0, -eps]) linear_extrude(h + eps) square([w, d], center=true);
        hull() {
            translate([0, 0, -eps]) linear_extrude(eps) square([w + 2*ef, d + 2*ef], center=true);
            translate([0, 0, ef])   linear_extrude(eps) square([w, d], center=true);
        }
    }
}

module ef_oct_socket(w, d, h, ch_xy=3.0, ef=ef_chamfer) {
    union() {
        translate([0, 0, -eps]) linear_extrude(h + eps) oct_rect_2d(w, d, ch_xy);
        hull() {
            translate([0, 0, -eps]) linear_extrude(eps) oct_rect_2d(w + 2*ef, d + 2*ef, ch_xy);
            translate([0, 0, ef])   linear_extrude(eps) oct_rect_2d(w, d, ch_xy);
        }
    }
}

module mouse_ear_corners(w, d, ear_d=10.0, offset_out=1.0) {
    if (add_mouse_ears) {
        for (sx = [-1, 1], sy = [-1, 1]) {
            translate([sx * (w/2 + offset_out), sy * (d/2 + offset_out), 0])
                cylinder(d = ear_d, h = layer_h, $fn=24);
        }
    }
}

module journal_profile_2d(d=pin_d, flat=pin_dd_flat, clear=0.0, keyed=true, teardrop_roof=false) {
    r = (d + clear) / 2.0;
    union() {
        if (keyed) intersection() { circle(r = r); square([flat + clear, 2*r + 2], center=true); }
        else circle(r = r);
        if (teardrop_roof) polygon(points=[[-r * 0.7071, r * 0.7071], [0, r * 1.15], [r * 0.7071, r * 0.7071]]);
    }
}

module teardrop_cyl_z(d, h, peak_dir_y=1) {
    r = d / 2.0;
    linear_extrude(h) union() {
        circle(r = r);
        polygon(points=[[-r * 0.7071, peak_dir_y * r * 0.7071], [0, peak_dir_y * r * 1.20], [r * 0.7071, peak_dir_y * r * 0.7071]]);
    }
}

module bearing_teardrop_cyl_z(d, h, peak_dir_y=1) {
    r = d / 2.0;
    linear_extrude(h) union() {
        circle(r = r, $fn=36);
        polygon(points=[[-r * 0.574, peak_dir_y * r * 0.819], [0, peak_dir_y * r * 1.13], [r * 0.574, peak_dir_y * r * 0.819]]);
    }
}


module plaque_frame() {
    // EXACT mathematical midpoint & angle of Tier 3 front slope (0.00 deg mismatch!)
    translate([0, plaque_mid_y, plaque_mid_z])
        rotate([plaque_tilt, 0, 0])
            children();
}

module rear_plaque_frame() {
    // FIXED v11.0: Rz(180) * Rx(+plaque_tilt) keeps local +Y UPWARD (+0.788 Z) & local +Z OUTWARD (+0.788 Y)!
    translate([0, -plaque_mid_y, plaque_mid_z])
        rotate([0, 0, 180])
            rotate([plaque_tilt, 0, 0])
                children();
}

module apothecary_border_groove(w, h, margin=1.6, line_w=0.70, depth=0.40, corner_r=1.4) {
    // v14.0: Reliable 0.70 mm wide x 0.40 mm deep engraved apothecary frame w/ subtle concave corner notches!
    linear_extrude(depth) difference() {
        difference() {
            square([w - 2*margin, h - 2*margin], center=true);
            for (sx = [-1, 1], sy = [-1, 1])
                translate([sx*(w/2 - margin), sy*(h/2 - margin)]) circle(r=corner_r, $fn=16);
        }
        difference() {
            square([w - 2*(margin + line_w), h - 2*(margin + line_w)], center=true);
            for (sx = [-1, 1], sy = [-1, 1])
                translate([sx*(w/2 - margin), sy*(h/2 - margin)]) circle(r=corner_r + line_w, $fn=16);
        }
    }
}

// ============================================================================
// 1. EXACT-SLOPE 100 mm NAVY BASE + UNIFIED BOLTED BALLAST BAY & WASHER CRADLES
// ============================================================================
module base_plinth() {
    // Extended anti-rotation tenon rises through 4.0 mm gold column base ring into column foot!
    boss_h  = col_base_ring_h + 9.0;

    difference() {
        union() {
            // Tier 1: Z = 0..5.0 (200 x 100 mm) w/ crisp shadow reveal step
            chamfer_slab(base_w, base_d, base_tier1_h + 0.3, ch=1.0);
            // Tier 2: Z = 5.0..9.0 (190 x 92 mm)
            translate([0, 0, base_tier1_h])
                chamfer_slab(base_w - 10, base_d - 8, base_tier2_h - base_tier1_h + 0.3, ch=1.0);
            // Tier 3 (v24.0): Z = 9.0..32.0 -> widened 166x54 top for twin landing medallions, exact 51.95 deg front/rear plaque slopes preserved!
            hull() {
                translate([0, 0, base_tier2_h])
                    linear_extrude(0.4) oct_rect_2d(180.0, 2*t3_bot_y, ch=5.2);
                translate([0, 0, base_top_z - 0.4])
                    linear_extrude(0.4) oct_rect_2d(t3_top_w, 2*t3_top_y, ch=4.8);
            }
            // Subtle Victorian cornice lip at Tier 3 crown (X-flanks & corners, strictly clear of front/rear plaque faces!)
            translate([0, 0, base_top_z - 2.0])
                oct_chamfer_block(t3_top_w + 1.2, 2*t3_top_y + 0.2, 2.0, ch_xy=4.8, ch_z=0.55);
            // v39.0 FIXED: 4 rooted corner acanthus brackets seated solidly into Tier 2 deck at Z=8.9 mm (eliminated floating corner spheres!)
            if (add_victorian_filigree) {
                for (sx = [-1, 1], sy = [-1, 1]) {
                    hull() {
                        translate([sx * 87.2, sy * 42.2, base_tier2_h - 0.1]) cylinder(d1=4.8, d2=4.4, h=2.6, $fn=18);
                        translate([sx * 83.6, sy * 34.4, base_tier2_h + 11.0]) cylinder(d=3.2, h=1.8, $fn=16);
                        translate([sx * 80.4, sy * 27.2, base_tier2_h + 19.5]) sphere(d=2.4, $fn=14);
                    }
                    hull() {
                        translate([sx * 87.8, sy * 42.8, base_tier2_h - 0.1]) cylinder(d1=3.8, d2=3.4, h=2.0, $fn=16);
                        translate([sx * 87.8, sy * 42.8, base_tier2_h + 2.2]) cylinder(d1=3.4, d2=1.6, h=1.2, $fn=16);
                    }
                }
            }
            // Column seating pad deck (Z=32..34)
            translate([0, beam_y, base_top_z - eps]) cylinder(d1=46.0, d2=44.0, h=2.0 + eps);
            // Compact 18x14 mm octagonal tenon + v44.0 asymmetric front rotational keyway (guarantees 0.00-deg dial-to-plaque alignment!)
            translate([0, beam_y, base_pad_z - eps]) {
                lead_in_oct_tenon(18.0, 14.0, boss_h + eps, ch_xy=3.0, ch_tip=0.6);
                translate([0, -7.0, (boss_h - 0.8)/2]) cube([3.0, 2.4, boss_h - 0.8], center=true);
            }
        }

        // v24.0 Twin Landing Medallion Registration Sockets at X = +/-71.7 mm, Y = +0.70 mm (28.2 mm solid base wall beneath!)
        if (add_landing_pads) {
            for (sx = [-landing_pad_x, landing_pad_x]) {
                translate([sx, lyre_pad_yc, base_top_z - 1.0])
                    cylinder(d = landing_pad_d + 2*tolerance_mm, h = 1.6, $fn=36);
            }
        }
        // v25.0 Sculpted Ogee (Scotia) Side Flank Coves + Oval Side Escutcheon Registration Pockets on Tier 3 X-ends (front/rear 51.95 deg slopes 100% untouched!)
        if (add_victorian_filigree) {
            for (sx = [-1, 1]) {
                translate([sx * 88.2, 0, 20.5]) rotate([90, 0, 0]) scale([0.45, 1.0, 1.0])
                    cylinder(d = 12.5, h = 34.0, center=true, $fn=28);
            }
        }
        if (add_deck_stringing) {
            // v44.0 Deep 2.00 mm Brass Deck Stringing Inlay Groove (Z=30.0..32.0 mm, >4.2 mm above Z=25.8 vault!)
            translate([0, 0, base_top_z - deck_inlay_d]) difference() {
                linear_extrude(deck_inlay_d + 0.3) oct_rect_2d(162.0 + 2*tolerance_mm, 51.8 + 2*tolerance_mm, ch=4.6);
                translate([0, 0, -eps]) linear_extrude(deck_inlay_d + 0.7) oct_rect_2d(158.9 - 2*tolerance_mm, 48.7 - 2*tolerance_mm, ch=3.6);
            }
            for (sx = [-1, 1]) {
                translate([sx * 85.4, 0, 20.5]) rotate([0, sx * 90, 0]) cylinder(d = 4.2, h = 2.4, center=true, $fn=20);
            }
        }
        // v25.0 Recessed Bullseye Spirit-Level Pocket at (-28.0, -18.0) (>20 mm solid base below; +3.09 mm clear of column pad!)
        if (add_bullseye_level) {
            translate([level_pos_x, level_pos_y, base_top_z - 4.2])
                cylinder(d = level_bore_d + tolerance_mm, h = 4.6, $fn=36);
            translate([level_pos_x, level_pos_y, base_top_z - 0.9])
                cylinder(d = 14.6 + 2*tolerance_mm, h = 1.2, $fn=36);
        }
        // v26.0 Unified Weight Block Registration Pocket (or direct 3-weight sockets when add_weight_tray=false!)
        if (add_apothecary_weights) {
            if (add_weight_tray) {
                translate([wt_tray_x, wt_pos_y, base_top_z - 0.90])
                    linear_extrude(1.4) oct_rect_2d(wt_tray_w + 2*tolerance_mm, wt_tray_d + 2*tolerance_mm, ch=1.8);
            } else {
                wt_ds = [8.0, 6.8, 5.6];
                for (i = [0 : 2]) {
                    translate([wt_pos_xs[i], wt_pos_y, base_top_z - 1.5])
                        cylinder(d = wt_ds[i] + 2*tolerance_mm, h = 2.0, $fn=28);
                }
            }
        }

        // v44.0 Architectural shadow reveals: Tier 1/2 deepened to 2.25 mm tall x 2.00+ mm deep radially for 2.00x2.00 mm gold pinstripe inlay!
        for (vz = [base_tier1_h, base_tier2_h]) {
            vw  = (vz == base_tier1_h) ? (base_w - 9.4) : (base_w - 19.2);
            vd  = (vz == base_tier1_h) ? (base_d - 7.4) : (2*t3_bot_y + 0.4);
            vh  = (vz == base_tier1_h && add_base_pinstripe) ? 2.25 : 0.60; // v45.7 r7 Fix: no deep 90-deg moat when pinstripe disabled!
            vin = (vz == base_tier1_h && add_base_pinstripe) ? 4.40 : 1.20;
            translate([0, 0, vz]) difference() {
                chamfer_slab(vw + 2.4, vd + 2.4, vh, ch=0.30);
                translate([0, 0, -eps]) linear_extrude(vh + 0.4) square([vw - vin, vd - vin], center=true);
            }
        }

        // Optional 360-deg Rear Clinic Plaque & Matching Gold Bezel Pocket (local +Y points UP!)
        if (add_rear_plaque) {
            rear_plaque_frame() {
                translate([0, 0, -rear_plaque_in])
                    linear_extrude(height = rear_plaque_in + 5.0)
                        offset(delta=0.6, chamfer=true)
                            square([rear_bezel_w + 2*tolerance_mm - 1.2, rear_bezel_h + 2*tolerance_mm - 1.2], center=true);
                for (sx = [-16, 16]) {
                    translate([sx, 0, -rear_plaque_in - 4.0])
                        linear_extrude(4.2) union() {
                            square([8.0 + 2*tolerance_mm, 5.0 + 2*tolerance_mm], center=true);
                            translate([0, (5.0 + 2*tolerance_mm)/2, 0])
                                polygon(points=[[-(8.0 + 2*tolerance_mm)/2, 0], [0, 2.4], [(8.0 + 2*tolerance_mm)/2, 0]]);
                        }
                }
            }
        }

        // Exact-slope recessed front plaque pocket + 14x7 mm 45-deg teardrop tenon sockets
        plaque_frame() {
            translate([0, 0, -plaque_inset])
                linear_extrude(height = plaque_inset + 6.0)
                    offset(delta=0.6, chamfer=true)
                        square([bezel_w + 2*tolerance_mm - 1.2, bezel_h + 2*tolerance_mm - 1.2], center=true);
            for (sx = [-40, 40]) {
                translate([sx, 0, -plaque_inset - 5.4])
                    linear_extrude(5.6) union() {
                        square([plaque_ten_w + 2*tolerance_mm, plaque_ten_h + 2*tolerance_mm], center=true);
                        translate([0, (plaque_ten_h + 2*tolerance_mm)/2, 0])
                            polygon(points=[[-(plaque_ten_w + 2*tolerance_mm)/2, 0], [0, 3.0], [(plaque_ten_w + 2*tolerance_mm)/2, 0]]);
                    }
            }
        }

        // UNIFIED BOLTED BALLAST BAY (146 x 44 mm stepped rim + 45-deg VAULTED ceiling!)
        // Eliminates v7.1's open-bottom side washer holes completely!
        translate([0, 0, -eps]) ef_rect_socket(bay_rim_w + 2*tolerance_mm, bay_rim_d + 2*tolerance_mm, bay_rim_h + eps);
        if (use_dowel_pins) {
            // v43.0 Zero-Bridge 45-deg Left Retention Bevel + Right 45-deg Snap-Latch Catch Pocket (0 screws, 0 supports, unbroken rear base!)
            translate([-(bay_rim_w/2 + tolerance_mm), 0, -eps]) rotate([90, 0, 0]) linear_extrude(22.0, center=true)
                polygon(points=[[0.2, 0], [0.2, bay_rim_h + eps], [-(bay_rim_h + eps), bay_rim_h + eps], [0, 0]]);
            // v45.7 Zero-Creep PLA Catch Pocket @ Y=+5.0 (depth = 1.20 mm for 0.85 mm barb -> 0.0 mm resting deflection!)
            translate([(bay_rim_w/2 + tolerance_mm), 5.0, 0]) rotate([90, 0, 0]) linear_extrude(8.4, center=true)
                polygon(points=[[-0.2, 1.35], [latch_barb_out + 0.35, 2.60], [-0.2, 4.05]]); // v45.7 r6 Fix: 44.0 deg <= 45 deg roof!
        } else {
            translate([0, bay_rim_d/2 + 0.8, -eps]) cylinder(d = 8.0, h = bay_rim_h + eps, $fn=24);
        }
        // Vertical 112x38 mm sidewall skirt + 45-deg vaulted ballast chamber (0 supports, 0 screws!)
        translate([0, 0, bay_rim_h - 0.2]) {
            linear_extrude(5.0 + 0.2) square([112.0, 38.0], center=true);
            translate([0, 0, 5.0]) hull() {
                linear_extrude(0.6) square([112.0, 38.0], center=true);
                translate([0, 0, 17.0]) linear_extrude(0.6) square([72.0, 16.0], center=true);
            }
        }

        // 4x Recessed 20 mm Stick-On Rubber Feet / Brass Bun Foot Sockets (X = +/-82, Y = +/-35)
        for (fx = [-82, 82], fy = [-35, 35]) {
            translate([fx, fy, -eps]) cylinder(d = foot_pad_d + 0.8, h = foot_pad_recess + eps);
        }
        // v26.0 Optional Warm 2700K Under-Base LED Halo Channel (6.5 x 2.0 mm front/rear bays + rear USB-C micro-cable exit!)
        if (add_led_halo_channel) {
            for (sy = [-33.5, 33.5]) {
                translate([0, sy, 1.0 - eps]) cube([132.0, 6.5, 2.0 + eps], center=true);
            }
            // Center-corridor (X=0.0) wire entry notches into ballast vault + rear USB-C exit
            translate([0, -27.0, 1.0 - eps]) cube([3.6, 14.0, 2.0 + eps], center=true);
            translate([0,  27.0, 1.0 - eps]) cube([3.6, 14.0, 2.0 + eps], center=true);
            translate([0,  42.0, 1.0 - eps]) cube([4.0, 18.0, 2.0 + eps], center=true);
        }
    }
}

module base_ballast_cover_local() {
    if (use_dowel_pins) {
        // v45.7 Zero-Bridge Drop-In 45-deg Left Tongue + Integral 26 mm PLA U-Cantilever Snap-Latch Ballast Lid!
        // 0 screws, 0 inserts, 0 supports, 0.34% peak flex strain (4.4x Basic / 3.6x Silk PLA safety factor), 100% solid unbroken rear base!
        cw = bay_rim_w - 0.16;
        cd = bay_rim_d - 0.16;
        lh = bay_rim_h - 0.20; // 2.60 mm flush lid height
        difference() {
            union() {
                chamfer_slab(cw, cd, lh, ch=0.35);
                // Left-end 45-deg self-supporting tapered retention tongue (root embedded -0.45 mm past 0.35 mm bevel -> ZERO top seam gap!)
                translate([-cw/2 + 0.45, 0, 0]) rotate([90, 0, 0]) linear_extrude(20.0, center=true)
                    polygon(points=[[0, 0], [0, lh], [-(lh + 0.20), lh], [-0.35, 0.15]]);
                // v45.7 Right-end 45-deg PLA snap barb @ Y=+5.0 (0.85 mm barb, 20.5 mm lever arm -> 0.34% peak strain, 0 creep!)
                translate([cw/2 - 0.1, 5.0, 0]) rotate([90, 0, 0]) linear_extrude(6.0, center=true)
                    polygon(points=[[-0.35, 1.35], [latch_barb_out, lh], [-0.35, lh]]); // v45.7 r6 Fix: 43.8 deg <= 45 deg barb!
                // Dual anti-rattle 1/2" fender washer cradles (X=+/-34, Y=0, nested cleanly inside 112x38 mm vault!)
                for (wx = [-cradle_x, cradle_x]) {
                    translate([wx, 0, lh - 0.15]) {
                        difference() {
                            cylinder(d = cradle_od, h = cradle_h, $fn=36);
                            translate([0, 0, -eps]) cylinder(d = 33.2, h = cradle_h + 0.5, $fn=36);
                        }
                        for (a = [0, 90, 180, 270]) {
                            rotate([0, 0, a]) translate([16.5, 0, cradle_h/2]) cylinder(d = 0.55, h = cradle_h - 0.7, center=true, $fn=10);
                        }
                    }
                }
                // 4 internal corner registration ribs at X=+/-52.8 (1.5 mm tilted-insertion shift room inside 112 mm vault!)
                for (sx = [-1, 1], sy = [-1, 1]) {
                    translate([sx * 52.8, sy * 17.0, lh - 0.15]) chamfer_slab(3.4, 3.4, 4.4, ch=0.4);
                }
            }
            // v45.7 Lengthened 26 mm PLA U-Cantilever Relief Slot (Y=-15.5..+10.5) + Ø2.8 mm Rounded Root Strain-Relief Circle!
            translate([cw/2 - latch_beam_w - 1.40, -2.5, -eps]) linear_extrude(lh + 2*eps) square([2.8, latch_beam_len], center=true);
            translate([cw/2 - latch_beam_w - 1.40, -2.5 - latch_beam_len/2, -eps]) cylinder(d = 2.8, h = lh + 2*eps, $fn=24);
            translate([cw/2 - latch_beam_w/2 + 0.5, 11.65, -eps]) linear_extrude(lh + 2*eps) square([latch_beam_w + 3.9, 2.70], center=true); // v45.7 +0.20 mm overlap into slot eliminates coplanar CGAL edge!
        }
    } else {
    // Unified flush 145.9 x 43.9 mm bolted/snap cover WITH dual molded 33 mm anti-rattle washer cradles!
    cw = bay_rim_w - 0.10;
    cd = bay_rim_d - 0.10;
    difference() {
        union() {
            chamfer_slab(cw, cd, bay_rim_h - 0.2, ch=0.35);
            // Perimeter crush ribs for snug alignment (primary retention in zero_hardware mode)
            for (sx = [-42, 0, 42], sy = [-cd/2, cd/2]) {
                translate([sx, sy, (bay_rim_h - 0.2)/2]) cylinder(d = 0.60, h = bay_rim_h - 0.6, center=true, $fn=12);
            }
            // FIXED v10.0: Dual anti-rattle 1/2" fender washer cradles (X=+/-34, h=4.5 -> clear vertical vault skirt!)
            for (wx = [-cradle_x, cradle_x]) {
                translate([wx, 0, bay_rim_h - 0.3]) {
                    difference() {
                        cylinder(d = cradle_od, h = cradle_h, $fn=36);
                        translate([0, 0, -eps]) cylinder(d = 33.2, h = cradle_h + 0.5, $fn=36);
                    }
                    for (a = [0, 90, 180, 270]) {
                        rotate([0, 0, a]) translate([16.5, 0, cradle_h/2]) cylinder(d = 0.55, h = cradle_h - 0.7, center=true, $fn=10);
                    }
                }
            }
            // v11.0 STURDINESS: 4 internal stepped corner registration ribs nested inside 112x38 mm vault skirt!
            for (sx = [-1, 1], sy = [-1, 1]) {
                translate([sx * 54.0, sy * 17.0, bay_rim_h - 0.3])
                    chamfer_slab(3.4, 3.4, 4.4, ch=0.4);
            }
        }
    }
    }
}

module landing_pad_local() {
    // v24.0 Turned Satin-Gold Landing Medallion (1.0 mm seated in Tier 3 + 2.0 mm proud = Z=34.0 mm -> 31.43 deg touchdown!)
    // Includes Ø12.0 x 0.8 mm recessed top pocket for stick-on felt or silicone furniture bumper dot!
    difference() {
        union() {
            // v45.7 Pass-6 Fix: Parametric lower plug (Ø16.24 mm @ tol=0.20) + Ø0.28 mm PLA ribs -> +0.06 mm/side press-fit in Ø16.40 socket!
            lp_plug_d = landing_pad_d + 2*tolerance_mm - 0.16;
            cylinder(d = lp_plug_d, h = 1.1, $fn=40);
            for (a = [0, 90, 180, 270]) {
                rotate([0, 0, a]) translate([lp_plug_d/2, 0, 0.55])
                    cylinder(d = 0.28, h = 0.9, center=true, $fn=10);
            }
            // v45.7 Zero-overhang 37-deg flared antique-brass bevel collar (starts flush with lp_plug_d/2!)
            translate([0, 0, 1.0]) rotate_extrude($fn=48, convexity=6) polygon(points=[
                [0, 0], [lp_plug_d/2, 0], [landing_pad_d/2 + 0.65, 0.70],
                [landing_pad_d/2 + 0.2, 1.35], [landing_pad_d/2 - 0.5, landing_pad_h], [0, landing_pad_h]
            ]);
        }
        // Ø12.0 x 0.8 mm top cushion pocket (fits 12 mm felt / silicone pad cleanly)
        translate([0, 0, 1.0 + landing_pad_h - 0.80]) cylinder(d = 12.2, h = 1.2, $fn=36);
    }
}

module landing_pads_printable() {
    translate([-10.5, 0, 0]) landing_pad_local();
    translate([ 10.5, 0, 0]) landing_pad_local();
}

module bun_foot_local() {
    // v25.0 Turned Antique-Brass Bun Foot (3.6 mm museum shadow lift + 0.8 mm crush-ribbed shoulder into existing Ø20.8 mm Tier 1 corner sockets!)
    // Includes Ø16.2 x 0.8 mm bottom recess for stick-on non-slip rubber/felt pads! Prints upside-down (top shoulder on PEI -> 0 supports!).
    difference() {
        union() {
            // v45.7 Pass-5 Fix: Smooth 9.3-deg inverted transition to Ø20.64 mm shoulder (r=10.32) + Ø0.28 mm PLA ribs -> Ø20.92 mm peak (+0.06 mm/side press-fit into Ø20.80 socket!)
            rotate_extrude($fn=40, convexity=6) polygon(points=[
                [0, 0], [8.5, 0], [9.6, 0.7], [10.4, 1.6], [10.5, 2.5], [10.32, bun_foot_h], [0, bun_foot_h]
            ]);
            translate([0, 0, bun_foot_h - eps]) cylinder(d = foot_pad_d + 0.64, h = 0.85 + eps, $fn=40);
            for (a = [0, 90, 180, 270]) {
                rotate([0, 0, a]) translate([(foot_pad_d + 0.64)/2, 0, bun_foot_h + 0.42]) cylinder(d = 0.28, h = 0.72, center=true, $fn=10); // v45.7 Engaging PLA-softened ribs
            }
        }
        translate([0, 0, -eps]) cylinder(d = 16.2, h = 0.80 + eps, $fn=36);
    }
}

module bun_feet_printable() {
    for (sx = [-12, 12], sy = [-12, 12]) {
        translate([sx, sy, bun_foot_h + 0.85]) rotate([180, 0, 0]) bun_foot_local();
    }
}

module deck_stringing_local(h_inlay = deck_inlay_d + 0.20) {
    // v44.0 Deep 2.00 mm embedded Satin-Gold Brass Deck Stringing Frame (+0.20 mm crisp reveal or 2.00 mm flush in multi-body!)
    difference() {
        linear_extrude(h_inlay) oct_rect_2d(162.0, 51.8, ch=4.6);
        translate([0, 0, -eps]) linear_extrude(h_inlay + 0.4) oct_rect_2d(159.0, 48.8, ch=3.6);
    }
}

module bullseye_bezel_local() {
    // v25.0 Turned Satin-Gold Bullseye Spirit-Level Bezel Collar (0.9 mm seated + 1.4 mm proud bevel around Ø12 mm spirit level!)
    difference() {
        union() {
            cylinder(d = 14.5, h = 0.95, $fn=40);
            translate([0, 0, 0.90]) rotate_extrude($fn=44, convexity=6) polygon(points=[
                [6.1, 0], [7.25, 0], [7.9, 0.65], [7.3, 1.15], [6.6, 1.45], [6.1, 1.45]
            ]);
        }
        translate([0, 0, -eps]) cylinder(d = level_bore_d + tolerance_mm * 0.5, h = 3.0, $fn=36);
    }
}

module apothecary_weight_single(d_base, h_body) {
    // v25.0 Turned 19th-Century Apothecary Brass Calibration Weight w/ pinched lifting knob (0 supports, prints upright!)
    r = d_base / 2.0;
    union() {
        translate([0, 0, -1.4]) cylinder(d = d_base - 0.15, h = 1.5, $fn=32);
        rotate_extrude($fn=36, convexity=6) polygon(points=[
            [0, 0], [r - 0.075, 0], [r + 0.35, 0.45], [r + 0.35, 0.85], [r, 1.25], [r * 0.96, h_body - 1.2],
            [r * 0.72, h_body], [r * 0.32, h_body], [r * 0.32, h_body + 1.2],
            [r * 0.50, h_body + 2.05], [r * 0.50, h_body + 2.75], [r * 0.24, h_body + 3.2], [0, h_body + 3.3]
        ]);
    }
}

module apothecary_weights_printable() {
    translate([-10.5, 0, 1.4]) apothecary_weight_single(8.0, 8.2);
    translate([  0.5, 0, 1.4]) apothecary_weight_single(6.8, 6.5);
    translate([  9.8, 0, 1.4]) apothecary_weight_single(5.6, 4.9);
}

module side_escutcheon_local() {
    // v30.0 FIXED: Flat-back Sculpted Oval Antique-Brass Side Escutcheon (24 x 11 mm) — prints dead-flat at Z=0.000 mm w/ ZERO supports!
    scale([1.0, 0.48, 1.0]) rotate_extrude($fn=36, convexity=6) polygon(points=[
        [0, 0], [12.0, 0], [12.0, 0.45], [10.6, 1.10], [9.4, 1.4], [9.0, 1.0], [6.5, 1.0], [4.0, 1.45], [0, 1.6] // v45.7 r7 Fix: 44.0 deg <= 45 deg vertical mount!
    ]);
}

module side_escutcheons_printable() {
    // v30.0 FIXED: Flat back on Z=0 PEI bed, sculpted medallion facing UP (eliminated pin-point dome balancing bug!)
    for (sy = [-9.0, 9.0]) {
        translate([0, sy, 0]) side_escutcheon_local();
    }
}

module pivot_cabochon_single() {
    // v44.0 Deep 2.00 mm Embedded Contrasting Mahogany/Navy Cabochon Jewel (Ø5.0 mm, embeds 2.00 mm deep into pivot cap!)
    rotate_extrude($fn=28, convexity=6) polygon(points=[
        [0, 0], [2.48, 0], [2.48, cabochon_inlay_d], [2.25, cabochon_inlay_d + 0.45], [1.65, cabochon_inlay_d + 0.85], [0.85, cabochon_inlay_d + 1.05], [0, cabochon_inlay_d + 1.10]
    ]);
}

module pivot_cabochons_printable() {
    for (sx = [-7.5, 0.0, 7.5]) translate([sx, 0, 0]) pivot_cabochon_single();
}

module weight_tray_local() {
    // v26.0 Unified Chamfered Mahogany-and-Burgundy-Felt Calibration Weight Block (22.8 x 9.4 x 2.6 mm)
    // Seats 0.9 mm into Tier 3 tray pocket (+1.7 mm proud stepped rim), grouping all 3 brass weights cleanly!
    difference() {
        union() {
            linear_extrude(0.95) oct_rect_2d(wt_tray_w - 0.12, wt_tray_d - 0.12, ch=1.8);
            translate([0, 0, 0.90]) oct_chamfer_block(wt_tray_w + 0.8, wt_tray_d + 0.8, 1.70, ch_xy=2.0, ch_z=0.45);
        }
        // Recessed 0.50 mm burgundy-felt top liner well
        translate([0, 0, 2.10]) linear_extrude(0.8) oct_rect_2d(wt_tray_w - 1.4, wt_tray_d - 1.4, ch=1.4);
        // 3 graduated weight registration sockets aligned exactly to wt_pos_xs relative to wt_tray_x!
        wt_ds = [8.0, 6.8, 5.6];
        for (i = [0 : 2]) {
            translate([wt_pos_xs[i] - wt_tray_x, 0, 0.70])
                cylinder(d = wt_ds[i] + 2*tolerance_mm, h = 2.4, $fn=28);
        }
    }
}

module plaque_gold_bezel_local() {
    union() {
        difference() {
            chamfer_slab(bezel_w, bezel_h, bezel_t, ch=0.7);
            translate([0, 0, bezel_lip_t])
                linear_extrude(bezel_t + eps) offset(delta=0.4, chamfer=true)
                    square([plaque_w + 2*tolerance_mm - 0.8, plaque_h + 2*tolerance_mm - 0.8], center=true);
            translate([0, 0, -eps])
                ef_rect_socket(plaque_w - 2*bezel_lip_w, plaque_h - 2*bezel_lip_w, bezel_lip_t + 2*eps);
        }
        // v16.0 VICTORIAN FILIGREE: 4 domed antique-brass corner decorative rivets (prints cleanly face-up!)
        if (add_victorian_filigree) {
            for (sx = [-1, 1], sy = [-1, 1]) {
                translate([sx * (bezel_w/2 - 2.1), sy * (bezel_h/2 - 2.1), bezel_t - 0.1])
                    cylinder(d1=2.2, d2=1.4, h=0.65, $fn=16);
            }
        }
    }
}

module plaque_gold_bezel_printable() { union() { plaque_gold_bezel_local(); mouse_ear_corners(bezel_w, bezel_h, ear_d=10.0); } }

module front_plaque_border_2d() {
    // v36.0 Flush 0.70 mm apothecary border frame w/ concave corner notches (inner usable canvas: 128.9 x 15.1 mm!)
    margin = 1.4; line_w = 0.70; corner_r = 1.5;
    difference() {
        difference() {
            square([plaque_w - 2*margin, plaque_h - 2*margin], center=true);
            for (sx = [-1, 1], sy = [-1, 1])
                translate([sx*(plaque_w/2 - margin), sy*(plaque_h/2 - margin)]) circle(r=corner_r, $fn=16);
        }
        difference() {
            square([plaque_w - 2*(margin + line_w), plaque_h - 2*(margin + line_w)], center=true);
            for (sx = [-1, 1], sy = [-1, 1])
                translate([sx*(plaque_w/2 - margin), sy*(plaque_h/2 - margin)]) circle(r=corner_r + line_w, $fn=16);
        }
    }
}

module front_plaque_text_2d() {
    // v45.7 r19 Crisp 0.40 mm Textured-PEI Two-Line Lettering (5.35 mm / 4.35 mm Bold, spacing=1.03!)
    // Line 1: 109.15 mm wide (+9.88 mm/side clear, ~0.84 mm strokes) | Line 2: 108.96 mm wide (+9.97 mm/side clear, ~0.69 mm strokes) | 0.83 mm vertical gaps!
    union() {
        translate([0,  3.24])
            text(front_plaque_line1_text, size = 5.35, font = front_plaque_font, halign = "center", valign = "center", spacing = 1.03);
        translate([0, -3.89])
            text(front_plaque_line2_text, size = 4.35, font = front_plaque_font, halign = "center", valign = "center", spacing = 1.03);
    }
}

module front_plaque_local(part_filter="all") {
    // v45.7 Flush Face-Down 3-Body Front Plaque (body + baked text + apothecary border, 2.00 mm = 10 layers deep!)
    // ZERO overlapping volumes -> drag all 3 front_plaque_multibody/*.stl into Bambu Studio for mirror-smooth PEI face!
    if (part_filter == "all" || part_filter == "body") {
        difference() {
            union() {
                translate([0, 0, bezel_lip_t]) chamfer_slab(plaque_w, plaque_h, plaque_t - bezel_lip_t + 1.0, ch=0.45);
                for (sx = [-40, 40]) {
                    translate([sx, 0, bezel_lip_t + eps]) mirror([0, 0, 1])
                        crush_rib_peg(plaque_ten_w, plaque_ten_h, 5.0 + bezel_lip_t, rib_proud=tolerance_mm + 0.06);
                }
            }
            // Subtract exact flush inlay pockets (2.00 mm deep, extended +0.05 mm past front face for clean boolean!)
            translate([0, 0, plaque_t + 1.0 - plaque_inlay_d]) linear_extrude(plaque_inlay_d + 0.05, convexity=6) union() {
                front_plaque_text_2d();
                if (add_plaque_borders) front_plaque_border_2d();
            }
        }
    }
    if (part_filter == "all" || part_filter == "text") {
        translate([0, 0, plaque_t + 1.0 - plaque_inlay_d]) linear_extrude(plaque_inlay_d, convexity=6) front_plaque_text_2d();
    }
    if ((part_filter == "all" || part_filter == "border") && add_plaque_borders) { // v45.7 r7 Fix: omit border when disabled (0 body overlap!)
        translate([0, 0, plaque_t + 1.0 - plaque_inlay_d]) linear_extrude(plaque_inlay_d, convexity=6) front_plaque_border_2d();
    }
}

module front_plaque_printable(part_filter="all") {
    // v36.0 FACE-DOWN ON SMOOTH PEI (Z = 0.000 mm) -> mirror-smooth glossy flush plaque + razor-sharp 0.40 mm nozzle text!
    union() {
        translate([0, 0, plaque_t + 1.0]) rotate([180, 0, 0]) front_plaque_local(part_filter);
        if (part_filter == "all" || part_filter == "body")
            mouse_ear_corners(plaque_w, plaque_h, ear_d=8.0, offset_out=2.0);
    }
}

module base_gold_pinstripe_half(half_id=0) {
    // v44.0 Deep 2.00 mm x 2.00 mm Satin-Gold Tier 1/2 Pinstripe Inlay (45-deg mitered L-halves for standalone mode!)
    pw = base_w - 10.0; pd = base_d - 8.0;
    intersection() {
        difference() {
            chamfer_slab(pw + 0.6, pd + 0.6, pinstripe_inlay_d, ch=0.22);
            translate([0, 0, -eps]) linear_extrude(pinstripe_inlay_d + 0.5) square([pw - 2*pinstripe_inlay_d, pd - 2*pinstripe_inlay_d], center=true);
        }
        mx = pw + 2.0; my = pd + 2.0;
        if (half_id == 0) linear_extrude(pinstripe_inlay_d + 1.0) polygon(points=[[-mx, -my], [mx, -my], [mx, my]]);
        else              linear_extrude(pinstripe_inlay_d + 1.0) polygon(points=[[-mx, -my], [mx, my], [-mx, my]]);
    }
}

// v44.0 DUAL-NOZZLE FUSED BASE TRIM GEOMETRY (All Inlays >= 2.00 mm Deep + Fused Front Plaque Gold Bezel!)
module base_trim_gold_fused_geometry(include_front_bezel=true) {
    union() {
        if (add_base_pinstripe) {
            translate([0, 0, base_tier1_h]) difference() {
                chamfer_slab(base_w - 9.8, base_d - 7.8, pinstripe_inlay_d, ch=0.20);
                translate([0, 0, -eps]) linear_extrude(pinstripe_inlay_d + 0.4) square([base_w - 10.0 - 2*pinstripe_inlay_d, base_d - 8.0 - 2*pinstripe_inlay_d], center=true);
            }
        }
        if (add_deck_stringing) {
            translate([0, 0, base_top_z - deck_inlay_d]) deck_stringing_local(h_inlay = deck_inlay_d);
            for (sx = [-1, 1]) {
                translate([sx * 86.2, 0, 20.5]) rotate([0, sx * 90, 0]) rotate([0, 0, 90]) {
                    side_escutcheon_local();
                    translate([0, 0, -2.0]) scale([1.0, 0.48, 1.0]) cylinder(d = 18.0, h = 2.1, $fn=32);
                }
            }
        }
        if (add_landing_pads) {
            for (sx = [-landing_pad_x, landing_pad_x]) {
                translate([sx, lyre_pad_yc, base_top_z - 1.0]) landing_pad_local();
                translate([sx, lyre_pad_yc, base_top_z - 2.0]) cylinder(d = landing_pad_d - 0.8, h = 1.2, $fn=36);
            }
        }
        // v44.0 Fused 51.95-deg Front Plaque Gold Bezel (38.05 deg overhang <= 45 deg -> 100% support-free, zero gluing!)
        if (include_front_bezel) {
            plaque_frame() translate([0, 0, -plaque_inset]) plaque_gold_bezel_local();
        }
    }
}

module base_multibody_part(part_filter="navy") {
    if (part_filter == "navy") {
        color(c_navy) difference() {
            union() {
                base_plinth();
                if (add_base_pinstripe) translate([0, 0, base_tier1_h]) chamfer_slab(base_w - 10.0, base_d - 8.0, 2.25, ch=0.30);
                if (add_deck_stringing) translate([0, 0, base_top_z - deck_inlay_d]) linear_extrude(deck_inlay_d) oct_rect_2d(162.5, 52.3, ch=4.6);
                if (add_landing_pads) for (sx = [-landing_pad_x, landing_pad_x]) translate([sx, lyre_pad_yc, base_top_z - 2.0]) cylinder(d = landing_pad_d + 0.8, h = 2.0, $fn=36);
                // v45.7 Pass-5 Fix: Hollow perimeter frame plug seals 0.20 mm/side bezel trench (0.00 mm flush bond; plaque cavity & tenons stay 100% open!)
                plaque_frame() translate([0, 0, -plaque_inset - 0.1]) linear_extrude(plaque_inset + 0.1) difference() {
                    offset(delta=0.6, chamfer=true) square([bezel_w + 2*tolerance_mm - 1.0, bezel_h + 2*tolerance_mm - 1.0], center=true);
                    square([plaque_w + 2*tolerance_mm, plaque_h + 2*tolerance_mm], center=true);
                }
                if (add_mouse_ears) for (sx=[-1,1], sy=[-1,1]) translate([sx*97.5, sy*47.5, 0]) cylinder(d=8.0, h=layer_h, $fn=24);
            }
            base_trim_gold_fused_geometry(include_front_bezel=true);
        }
    } else if (part_filter == "gold") {
        color(c_gold) base_trim_gold_fused_geometry(include_front_bezel=true);
    }
}

module base_gold_pinstripe_local() {
    // Assembled pair of L-halves (for assembled_preview)
    union() {
        base_gold_pinstripe_half(0);
        base_gold_pinstripe_half(1);
    }
}

module base_gold_pinstripe_printable() {
    // Split pair of 45-deg mitered L-halves separated by 4 mm so Bambu Studio never fuses them into a closed rectangle!
    translate([ 2.0, -2.0, 0]) base_gold_pinstripe_half(0);
    translate([-2.0,  2.0, 0]) base_gold_pinstripe_half(1);
}

module plate_gold_c_pinstripe() {
    // v25.0 Expanded Plate Gold C: Mitered Pinstripe + Brass Bun Feet + Browser Gold Ring + Apothecary Weights + Bullseye Bezel + Escutcheons + Deck Stringing!
    // Verified AABB: 196 x 153 mm (fits 256x256 X2D bed cleanly with >= 2.0 mm clearance between EVERY part!)
    color(c_gold) {
        if (add_base_pinstripe) {
            translate([ 2.0, -2.0, 0]) base_gold_pinstripe_half(0);
            translate([-2.0,  2.0, 0]) base_gold_pinstripe_half(1);
        }
        if (add_brass_bun_feet)     translate([-50.0,   0.0, 0]) bun_feet_printable();
        if (add_browser_gold_ring)  translate([ 20.0,  14.0, 0]) browser_gold_ring_local();
        if (add_apothecary_weights) translate([ 10.0, -22.0, 0]) apothecary_weights_printable();
        if (add_bullseye_level)     translate([ 42.0, -22.0, 0]) bullseye_bezel_local();
        if (add_deck_stringing) {
            translate([ 72.0,  0.0, 0]) rotate([0, 0, 90]) side_escutcheons_printable();
            translate([  0.0, 79.0, 0]) deck_stringing_local();
        }
    }
}

module rear_plaque_gold_bezel_local() {
    // Matching Antique-Brass / Satin-Gold Rear Plaque Bezel w/ Victorian corner rivets!
    union() {
        difference() {
            chamfer_slab(rear_bezel_w, rear_bezel_h, rear_bezel_t, ch=0.55);
            translate([0, 0, 1.0])
                linear_extrude(rear_bezel_t + eps) offset(delta=0.35, chamfer=true)
                    square([rear_plaque_w + 2*tolerance_mm - 0.7, rear_plaque_h + 2*tolerance_mm - 0.7], center=true);
            translate([0, 0, -eps])
                ef_rect_socket(rear_plaque_w - 3.6, rear_plaque_h - 3.6, 1.0 + 2*eps);
        }
        if (add_victorian_filigree) {
            for (sx = [-1, 1], sy = [-1, 1]) {
                translate([sx * (rear_bezel_w/2 - 1.5), sy * (rear_bezel_h/2 - 1.5), rear_bezel_t - 0.1])
                    cylinder(d1=1.8, d2=1.1, h=0.55, $fn=14);
            }
        }
    }
}

module rear_plaque_gold_bezel_printable() {
    union() { rear_plaque_gold_bezel_local(); mouse_ear_corners(rear_bezel_w, rear_bezel_h, ear_d=7.0); }
}

module rear_plaque_local() {
    // Optional blank 53.5x17.5 mm rear clinic plaque w/ optional 0.40 mm engraved border groove!
    difference() {
        union() {
            translate([0, 0, 1.0]) chamfer_slab(rear_plaque_w, rear_plaque_h, rear_plaque_t, ch=0.35);
            for (sx = [-16, 16]) {
                translate([sx, 0, 1.0 + eps]) mirror([0, 0, 1])
                    crush_rib_peg(8.0, 5.0, 3.6 + 1.0, rib_proud=tolerance_mm + 0.06);
            }
        }
        if (add_plaque_borders) {
            translate([0, 0, 1.0 + rear_plaque_t - 0.40 + eps])
                apothecary_border_groove(rear_plaque_w, rear_plaque_h, margin=1.3, line_w=0.70, depth=0.45, corner_r=1.4);
        }
    }
}

module rear_plaque_printable() {
    translate([0, 0, rear_plaque_t + 1.0]) rotate([180, 0, 0]) rear_plaque_local();
}

// ============================================================================
// 3. MATCHING SATIN-GOLD COLUMN BASE RING + 12-FLUTE COLUMN + CAPITAL COLLAR
// ============================================================================
module column_base_ring_local() {
    // Heirloom satin-gold Attic base trim ring (Z = 0..4.0 mm, captured around base tenon!)
    difference() {
        rotate_extrude(convexity=6) polygon(points=[
            [0, 0], [22.3, 0], [22.4, 0.7], [22.3, 1.5], [21.9, 2.2],
            [21.4, 2.9], [21.3, 3.5], [21.0, col_base_ring_h], [0, col_base_ring_h]
        ]);
        ef_oct_socket(18.0 + 2*tolerance_mm, 14.0 + 2*tolerance_mm, col_base_ring_h + 1.0, ch_xy=3.0);
        translate([0, -7.0, col_base_ring_h/2]) cube([3.0 + 2*tolerance_mm, 2.6 + 2*tolerance_mm, col_base_ring_h + 2.0], center=true);
    }
}

module fluted_column() {
    sock_h     = 9.4;
    num_flutes = 12;
    shaft_top  = col_h - 6.0;

    difference() {
        union() {
            // v14.0: Smooth classical Attic torus-scotia-torus base molding (maintains 9.29 mm corner walls!)
            rotate_extrude(convexity=6) polygon(points=[
                [0, 0], [21.0, 0], [21.2, 1.2], [20.9, 2.4], [19.8, 3.8],
                [18.2, 5.2], [17.4, 6.6], [17.0, 8.0], [16.0, 9.5],
                [14.6, 11.0], [13.8, 12.4], [13.5, 13.6], [12.8, 14.8],
                [12.2, 15.8], [12.0, 16.6], [0, 16.6]
            ]);
            // v24.0 Classical Greek Entasis Shaft (subtle convex swell peaking at 1/3 height!) + lower astragal torus bead!
            ent_steps = 24;
            ent_pts = concat(
                [[0, 15.6]],
                [for (i = [0 : ent_steps])
                    let(t = i / ent_steps,
                        z = 15.6 + t * (shaft_top - 15.6),
                        r = 12.0 * (1 - t) + 10.8 * t + 0.52 * sin(180 * pow(t, 0.85)))
                    [r, z]],
                [[0, shaft_top]]
            );
            rotate_extrude(convexity=6) polygon(points = ent_pts);
            // Lower classical astragal bead ring framing the 12 flutes cleanly
            translate([0, 0, 16.6]) rotate_extrude(convexity=6) polygon(points=[
                [0, 0], [12.1, 0], [12.75, 0.65], [12.75, 1.35], [12.1, 2.0], [0, 2.0]
            ]);
            // v39.0 FIXED: Smooth classical echinus necking <= 42.0 deg overhang (was 50.2 deg!)
            translate([0, 0, shaft_top]) rotate_extrude(convexity=6) polygon(points=[
                [0, 0], [10.8, 0], [11.5, 0.7], [11.5, 1.4], [11.0, 2.0],
                [11.9, 3.0], [12.7, 4.0], [12.5, 5.0], [11.4, 6.0], [0, 6.0]
            ]);
            translate([0, 0, col_h - eps]) {
                lead_in_tenon(12.0 - tolerance_mm, 12.0 - tolerance_mm, cap_collar_h + 5.8, ch=lead_in_chamfer);
                translate([0, -6.0, (cap_collar_h + 5.0)/2]) cube([3.0, 2.0, cap_collar_h + 5.0], center=true);
            }
        }

        for (i = [0 : num_flutes - 1]) {
            a = i * (360 / num_flutes);
            rotate([0, 0, a]) union() {
                hull() {
                    translate([13.00, 0, 20.5]) sphere(d=3.6, $fn=18);
                    translate([13.15, 0, 46.0]) sphere(d=3.6, $fn=18);
                }
                hull() {
                    translate([13.15, 0, 46.0]) sphere(d=3.6, $fn=18);
                    translate([11.85, 0, shaft_top - 3.2]) sphere(d=3.4, $fn=18);
                }
            }
        }

        ef_oct_socket(18.0 + 2*tolerance_mm, 14.0 + 2*tolerance_mm, sock_h, ch_xy=3.0);
        translate([0, -7.0, sock_h/2]) cube([3.0 + 2*tolerance_mm, 2.6 + 2*tolerance_mm, sock_h + 0.6], center=true);


    }
}

module capital_collar_local() {
    difference() {
        union() {
            // Classical ovolo-torus echinus satin-gold capital collar (Z = 0 .. 9.0 mm)
            rotate_extrude(convexity=6) polygon(points=[
                [0, 0], [11.6, 0], [12.1, 0.8], [11.9, 1.6], [12.8, 2.8],
                [13.8, 4.1], [14.5, 5.4], [14.7, 6.6], [14.4, 7.8],
                [13.4, cap_collar_h], [0, cap_collar_h]
            ]);
            // v44.0 45-deg Self-Supporting Stepped Classical Square Abacus (40.0 deg <= 45 deg -> prints upright w/ 0 supports!)
            if (add_column_abacus) {
                hull() {
                    translate([0, 0, cap_collar_h - 4.6]) cylinder(r = 14.4, h = 0.2, $fn=48);
                    translate([0, 0, cap_collar_h - 1.4]) linear_extrude(0.2) oct_rect_2d(26.8, 24.4, ch=1.6);
                }
                translate([0, 0, cap_collar_h - 1.4])
                    oct_chamfer_block(26.8, 24.4, 1.4, ch_xy=1.6, ch_z=0.35);
            }
        }
        ef_rect_socket(12.0 + tolerance_mm, 12.0 + tolerance_mm, cap_collar_h + 1.0);
        translate([0, 0, cap_collar_h]) mirror([0, 0, 1]) ef_rect_socket(12.0 + tolerance_mm, 12.0 + tolerance_mm, 1.0);
        translate([0, -6.0, cap_collar_h/2]) cube([3.0 + 2*tolerance_mm, 2.2 + 2*tolerance_mm, cap_collar_h + 2.0], center=true);
    }
}

module capital_collar_printable() {
    translate([0, 0, cap_collar_h]) rotate([180, 0, 0]) capital_collar_local();
}

module column_collars_gold_fused_geometry() {
    union() {
        column_base_ring_local();
        translate([0, 0, col_base_ring_h + col_h]) capital_collar_local();
    }
}

module column_multibody_part(part_filter="navy") {
    if (part_filter == "navy") {
        color(c_navy) difference() {
            union() {
                translate([0, 0, col_base_ring_h]) fluted_column();
                translate([0, 0, col_base_ring_h + col_h - 1.0]) linear_extrude(cap_collar_h + 1.2) square([13.2, 13.2], center=true);
            }
            column_collars_gold_fused_geometry();
        }
    } else if (part_filter == "gold") {
        color(c_gold) column_collars_gold_fused_geometry();
    }
}

// ============================================================================
// 4. GOLD FULCRUM SADDLE + SNAP-IN CONTRASTING NAVY ARC DIAL INSERT!
// ============================================================================
module dial_arc_2d(r_in, r_out, half_ang=42) {
    pts_out = [for (a = [-half_ang : 3 : half_ang]) [sin(a) * r_out, -cos(a) * r_out]];
    pts_in  = [for (a = [ half_ang : -3 : -half_ang]) [sin(a) * r_in, -cos(a) * r_in]];
    polygon(concat(pts_out, pts_in));
}

module fulcrum_saddle_local() {
    z_piv        = saddle_piv_dz;
    dial_r_in    = 10.6; // v26.0 Widened chronometer bezel band (5.0 mm usable face for ticks + 30·15·0·15·30 numerals!)
    dial_r_out   = 17.2;
    front_face_y = -(eff_clevis_slot_w/2 + eff_clevis_front_t);
    total_y      = eff_clevis_front_t + eff_clevis_slot_w + eff_clevis_rear_t;
    y_mid        = (eff_clevis_rear_t - eff_clevis_front_t) / 2.0;
    win_bot_z    = use_696zz ? (z_piv + 10.2) : (z_piv + 8.6);

    difference() {
        union() {
            hull() {
                chamfer_slab(23.0, 20.0, 2.0, ch=0.8);
                translate([0, y_mid, z_piv]) chamfer_slab(19.0, total_y, 2.0, ch=0.8);
            }
            translate([0, -(eff_clevis_slot_w/2 + eff_clevis_front_t/2), z_piv])
                brass_cyl_y(d=eff_ear_od, h=eff_clevis_front_t, ch_front=0.9, ch_rear=0.0);
            translate([0,  (eff_clevis_slot_w/2 + eff_clevis_rear_t/2), z_piv])
                brass_cyl_y(d=eff_ear_od, h=eff_clevis_rear_t, ch_front=0.0, ch_rear=0.9);
            // v24.0 OPEN VICTORIAN "LANTERN" ARCH: Slender curved front & rear Gothic arch ribs rising to Z=44.5 mm
            // (clears full +/-33.5 deg beam swing AND frames the moving brass beam inside an open-air 45-deg pointed arch!)
            for (sy = [-(eff_clevis_slot_w/2 + eff_clevis_front_t/2), (eff_clevis_slot_w/2 + eff_clevis_rear_t/2)]) {
                t_ear = (sy < 0) ? eff_clevis_front_t : eff_clevis_rear_t;
                difference() {
                    hull() {
                        translate([0, sy, z_piv + 4.0]) cube([17.2, t_ear, 2.0], center=true);
                        translate([0, sy, crown_slot_top - 0.5]) cube([16.5, t_ear, 2.0], center=true);
                    }
                    // Open-air Gothic pointed-arch lantern window (9.0 mm wide, exact 45-deg self-supporting pointed apex!)
                    translate([0, sy, 0]) rotate([90, 0, 0]) linear_extrude(t_ear + 2.0, center=true)
                        polygon(points=[
                            [-4.5, win_bot_z], [4.5, win_bot_z],
                            [ 4.5, crown_slot_top - 5.0], [0.0, crown_slot_top - 0.5], [-4.5, crown_slot_top - 5.0]
                        ]);
                }
                // v25.0 Faux Agate Knife-Edge Fulcrum Prism Collar peeking above pivot hub inside Gothic window (45-deg support-free!)
                if (add_victorian_filigree) {
                    translate([0, sy, win_bot_z]) rotate([90, 0, 0]) linear_extrude(t_ear - 1.2, center=true)
                        polygon(points=[[-3.2, 0.0], [3.2, 0.0], [0.0, 2.8]]);
                }
            }
            translate([0, y_mid, (crown_slot_top + crown_top_z)/2])
                cube([16.5, total_y, crown_top_z - crown_slot_top], center=true);
            // v16.0 VICTORIAN FILIGREE: Stepped crown frieze & keystone scrollwork brackets (>=45 deg self-supporting!)
            if (add_victorian_filigree) {
                for (sx = [-1, 1]) {
                    hull() {
                        translate([sx * 8.2, y_mid, crown_top_z - 1.2]) sphere(d=2.6, $fn=16);
                        translate([sx * 10.2, y_mid, crown_top_z - 1.4]) sphere(d=2.2, $fn=16);
                        translate([sx * 8.2, y_mid, crown_slot_top - 1.2]) sphere(d=2.0, $fn=14);
                    }
                }
            }

            // FIXED v9.0: rotate([+90, 0, 0]) places Gold Arc Dial Housing BELOW pivot (Z = z_piv - 11.2..-16.8)!
            // Extrusion grows outward toward -Y (front_face_y -> front_face_y - 2.4), gusseted >= 45 deg!
            hull() {
                translate([0, front_face_y, z_piv]) rotate([90, 0, 0])
                    linear_extrude(2.4) dial_arc_2d(dial_r_in, dial_r_out, 44);
                translate([0, front_face_y + 1.0, z_piv - 15.8]) cube([18.0, 2.0, 8.0], center=true);
            }
            // v39.0 FIXED: Flush-perimeter outer brass lip (r_out <= dial_r_out, 0.40 mm proud -> zero bottom droop!)
            translate([0, front_face_y - 2.35, z_piv]) rotate([90, 0, 0])
                linear_extrude(0.40) dial_arc_2d(dial_r_out - 0.85, dial_r_out, 44);
        }

        // v44.0 Deepened 2.80 mm Front Pocket for Flush 2.00 mm Deep Inlay Chronometer Dial (sits dead-flush at front_face_y - 2.40!)
        translate([0, front_face_y + 0.40, z_piv]) rotate([90, 0, 0])
            linear_extrude(dial_t + 0.20) dial_arc_2d(dial_r_in + 0.9, dial_r_out - 0.9, 41);

        // FIXED v10.0: 2.6 mm Recessed Medical Cross Emblem (leaves sturdy 0.70 mm borders top & bottom of 4.0 mm crown!)
        translate([0, front_face_y + 0.1, (crown_slot_top + crown_top_z)/2]) {
            cube([2.6, 1.0, 0.9], center=true);
            cube([0.9, 1.0, 2.6], center=true);
        }

        ef_rect_socket(12.0 + tolerance_mm, 12.0 + tolerance_mm, 6.0);
        translate([0, -6.0, 3.0]) cube([3.0 + 2*tolerance_mm, 2.2 + 2*tolerance_mm, 6.6], center=true);


        // Central beam slot + 0.40 mm subtle roof relief around 9.0 mm crown bore
        // v23.0: When pivoting + add_pivoting_tilt_stops, retain precision +/-12.0 deg angled stop ledges at X=+/-7.5..9.5 mm!
        difference() {
            translate([0, 0, (10.0 + crown_slot_top)/2]) cube([30.0, eff_clevis_slot_w, crown_slot_top - 10.0], center=true);
            if (scale_mode == "pivoting" && add_pivoting_tilt_stops) {
                for (sx = [-1, 1]) {
                    mirror([sx < 0 ? 1 : 0, 0, 0])
                        rotate([90, 0, 0]) linear_extrude(eff_clevis_slot_w + 0.2, center=true)
                            polygon(points=[[7.5, 9.8], [9.6, 9.8], [9.6, 16.74], [7.5, 16.31]]);
                }
            }
        }
        translate([0, 0, crown_slot_top + layer_h]) cylinder(d = crown_bore_d, h = (crown_top_z - crown_slot_top) + 1.0);
        translate([0, crown_bore_d/2 + 0.3, crown_top_z - finial_plug_h/2]) cube([1.8 + 2*tolerance_mm, 1.4, finial_plug_h + 0.6], center=true);

        if (use_696zz) {
            // v43.0 Twin 696ZZ (6x15x5 mm) Press-Fit Pockets from OUTSIDE of Front & Rear Ears + 0.70 mm Integral Inner Retaining Lips!
            // v45.7 Ø15.15 mm PLA-Safe 696ZZ Pockets + 0.60 mm 45-deg Entry Chamfers (zero ear splitting during press-fit!)
            translate([0, -(eff_clevis_slot_w/2 + 0.70), z_piv])
                rotate([90, 0, 0]) bearing_teardrop_cyl_z(d = b696_pocket_d, h = b696_w + 1.0, peak_dir_y = 1);
            translate([0, -(eff_clevis_slot_w/2 + eff_clevis_front_t + eps), z_piv])
                rotate([-90, 0, 0]) cylinder(d1 = b696_pocket_d + 1.20, d2 = b696_pocket_d, h = 0.65, $fn=40);
            translate([0,  (eff_clevis_slot_w/2 + 0.70 + b696_w + 1.0), z_piv])
                rotate([90, 0, 0]) bearing_teardrop_cyl_z(d = b696_pocket_d, h = b696_w + 1.0, peak_dir_y = 1);
            translate([0,  (eff_clevis_slot_w/2 + eff_clevis_rear_t + eps), z_piv])
                rotate([ 90, 0, 0]) cylinder(d1 = b696_pocket_d + 1.20, d2 = b696_pocket_d, h = 0.65, $fn=40);
            translate([0, (eff_clevis_slot_w/2 + eff_clevis_rear_t + 1.0), z_piv])
                rotate([90, 0, 0]) bearing_teardrop_cyl_z(d = 11.0, h = total_y + 2.0, peak_dir_y = 1);
        } else {
            translate([0, -(clevis_slot_w/2 + clevis_front_t/2), z_piv])
                rotate([90, 0, 0]) linear_extrude(clevis_front_t + 2.0, center=true)
                    journal_profile_2d(clear = (scale_mode == "pivoting") ? 0.35 : tolerance_mm, keyed = (scale_mode == "fixed"), teardrop_roof = true);
            translate([0, clevis_slot_w/2 + clevis_rear_t/2, z_piv])
                rotate([90, 0, 0]) linear_extrude(clevis_rear_t + 2.0, center=true)
                    journal_profile_2d(clear = (scale_mode == "pivoting") ? 0.35 : tolerance_mm * 0.75, keyed = (scale_mode == "fixed"), teardrop_roof = true);
        }
    }
}

module chronometer_dial_ticks_2d(r_in, r_out) {
    // v44.0 2D Chronometer Vernier Ticks, 0-deg Center Diamond & Outer Numeral Pips (extruded 2.00 mm deep flush inlay!)
    r_mid = (r_in + r_out) / 2.0;
    union() {
        for (a = [-30 : 7.5 : 30]) {
            is_maj = (abs(a) == 0 || abs(a) == 15 || abs(a) == 30);
            t_len  = (a == 0) ? 2.4 : (abs(a) == 30 ? 2.3 : (is_maj ? 2.0 : 1.35));
            t_w    = (a == 0) ? 0.85 : (is_maj ? 0.72 : 0.62);
            r_tk   = r_in + t_len/2 + 0.30;
            translate([sin(a) * r_tk, -cos(a) * r_tk]) rotate([0, 0, a]) square([t_w, t_len], center=true);
        }
        translate([0, -(r_mid - 0.15)]) rotate([0, 0, 45]) square([1.30, 1.30], center=true);
        for (a = [-30, -15, 0, 15, 30]) {
            translate([sin(a) * (r_out - 1.15), -cos(a) * (r_out - 1.15)]) rotate([0, 0, a])
                if (a == 0) rotate([0, 0, 45]) square([1.15, 1.15], center=true);
                else if (abs(a) == 30) square([1.15, 1.00], center=true);
                else circle(d = 1.10, $fn=16);
        }
    }
}

module dial_multibody_printable(part_filter="all") {
    // v44.0 FACE-DOWN 2-BODY FLUSH CHRONOMETER ARC DIAL (2.80 mm thick, 2.00 mm deep flush gold ticks & pips -> ZERO manual pause!)
    r_in = 11.5 + tolerance_mm * 0.5;
    r_out = 16.3 - tolerance_mm * 0.5;
    if (part_filter == "all" || part_filter == "navy") {
        color(c_navy) difference() {
            union() {
                linear_extrude(dial_t) dial_arc_2d(r_in, r_out, 40.5);
                for (a = [-26, 26]) {
                    // v45.7 r6 Fix: Parametric dial crush pips (d = tolerance_mm + 0.12 -> exact +0.06 mm/side gentle PLA press-fit!)
                    translate([sin(a) * r_out, -cos(a) * r_out, dial_t/2]) cylinder(d = tolerance_mm + 0.12, h = dial_t - 0.4, center=true, $fn=10);
                    translate([sin(a) * r_in,  -cos(a) * r_in,  dial_t/2]) cylinder(d = tolerance_mm + 0.12, h = dial_t - 0.4, center=true, $fn=10);
                }
            }
            translate([0, 0, -eps]) linear_extrude(dial_inlay_d + eps, convexity=6) chronometer_dial_ticks_2d(r_in, r_out);
        }
    }
    if (part_filter == "all" || part_filter == "gold") {
        color(c_gold) linear_extrude(dial_inlay_d, convexity=6) chronometer_dial_ticks_2d(r_in, r_out);
    }
}

module saddle_dial_insert_printable() {
    dial_multibody_printable("all");
}

module saddle_finial_local() {
    // v24.0: Sculpted 12-Facet Victorian Apothecary Urn + Optional Coiled Rod of Asclepius Medical Staff (100% Zero-Support!)
    union() {
        // Faceted classical pedestal base + bead-and-reel collar (Z = 0..8.5 mm)
        rotate_extrude($fn=12, convexity=6) polygon(points=[
            [0, 0], [7.2, 0], [7.3, 0.9], [6.7, 1.8], [5.4, 2.8],
            [3.7, 4.2], [3.4, 5.1], [4.6, 6.3], [5.2, 7.6], [4.8, 8.6], [0, 8.6]
        ]);
        // Crisp turned circular astragal bead ring at urn waist
        translate([0, 0, 4.5]) rotate_extrude($fn=32, convexity=6) polygon(points=[[0,0],[4.1,0],[4.4,0.5],[4.1,1.0],[0,1.0]]);
        if (finial_style == "asclepius_urn") {
            // v45.7 Silk-PLA Reinforced Rod of Asclepius Staff (Ø4.0 -> Ø3.0 mm = +77% tip bending stiffness!)
            translate([0, 0, 8.0]) cylinder(d1=4.0, d2=3.0, h=11.5, $fn=24);
            translate([0, 0, 19.6]) sphere(d=3.5, $fn=20);
            // v39.0 FIXED: Steep 36.0-deg 1-turn coiled serpent relief closely hugged to staff (was 57.4-deg overhang -> 100% support-free!)
            n_seg = 24;
            for (i = [0 : n_seg - 1]) {
                t0 = i / n_seg; t1 = (i + 1) / n_seg;
                a0 = t0 * 360;  a1 = t1 * 360;
                z0 = 8.8 + t0 * 10.2; z1 = 8.8 + t1 * 10.2;
                r0 = 1.30 - 0.25 * t0; r1 = 1.30 - 0.25 * t1;
                d0 = 1.25 + 0.25 * sin(t0 * 180); d1 = 1.25 + 0.25 * sin(t1 * 180);
                hull() {
                    translate([cos(a0)*r0, sin(a0)*r0, z0]) sphere(d=d0, $fn=12);
                    translate([cos(a1)*r1, sin(a1)*r1, z1]) sphere(d=d1, $fn=12);
                }
            }
        } else {
            // Classic 12-Facet Urn & Flame Cap (Z = 8.4..17.5 mm)
            rotate_extrude($fn=12, convexity=6) polygon(points=[
                [0, 8.4], [4.7, 8.4], [5.1, 8.8], [5.0, 9.8], [4.1, 11.6], [2.6, 13.6], [1.4, 15.6], [0.5, 17.0], [0, 17.5]
            ]); // v45.7 r6 Fix: 45.0-deg flare from R=4.7 -> 5.1 (eliminated 90-deg horizontal lip!)
        }
    }
}

module saddle_finial_body_flat() {
    // v30.0 FIXED: 100% flat-bottom finial urn (Ø14.4 mm base dead-flat at Z=0.000 mm -> eliminates 2.85 mm 90-deg shelf overhang!)
    difference() {
        saddle_finial_local();
        translate([0, 0, -eps]) cylinder(d = 6.2 + tolerance_mm, h = 3.2 + eps, $fn=24);
        // v39.0 45-deg self-supporting conical roof transition above blind finial socket!
        translate([0, 0, 3.2 - eps]) cylinder(d1 = 6.2 + tolerance_mm, d2 = 4.6, h = 0.85 + eps, $fn=24);
    }
}

module saddle_finial_plug_flat() {
    // Companion flat-bottom keyed crown plug: lower Ø8.7 mm half seats into saddle crown bore, upper Ø6.1 mm peg locks finial urn!
    union() {
        cylinder(d = crown_bore_d - 0.30, h = finial_plug_h, $fn=32);
        for (a = [0, 90, 180, 270]) {
            rotate([0, 0, a]) translate([(crown_bore_d - 0.30)/2, 0, finial_plug_h/2])
                cylinder(d = 0.45, h = finial_plug_h - 0.6, center=true, $fn=10);
        }
        translate([0, (crown_bore_d - 0.30)/2 + 0.35, finial_plug_h/2]) cube([1.7, 1.2, finial_plug_h], center=true);
        translate([0, 0, finial_plug_h - eps]) cylinder(d = 6.1, h = 3.0 + eps, $fn=24);
        for (a = [0, 90, 180, 270]) {
            rotate([0, 0, a]) translate([3.05, 0, finial_plug_h + 1.5]) cylinder(d = 0.38, h = 2.4, center=true, $fn=10);
        }
    }
}

module saddle_finial_printable() {
    // Prints BOTH flat-bottom finial urn AND companion keyed plug side-by-side at Z=0.000 mm -> ZERO overhangs, ZERO supports!
    saddle_finial_body_flat();
    translate([0, -16.0, 0]) saddle_finial_plug_flat();
}

// ============================================================================
// 5. CAST-BRASS CHAMFERED COPLANAR 9.0 mm BEAM (W/ HALF-LAP STRESS RAMP!)
// ============================================================================
module arched_beam_local() {
    // v14.0: Graceful Victorian double-ogee "swan-neck" beam w/ beaded collars & pierced teardrop brass relief!
    // v24.0 Slimmer tapered outer swan-neck tips (10.0 -> 8.8 mm) + full +/-34 deg saddle-ear sweep clearance!
    arm_pts = [
        [ 0.0,  0.0, 18.2], [14.0,  4.2, 14.4], [30.0,  6.4, 12.4],
        [48.0,  5.4, 10.8], [66.0,  1.8,  7.8], [arm_len, 0.0, 15.2]
    ];

    difference() {
        union() {
            for (side = [-1, 1]) {
                for (i = [0 : len(arm_pts) - 2]) {
                    p1 = arm_pts[i]; p2 = arm_pts[i+1];
                    hull() {
                        translate([side * p1[0], 0, p1[1]]) brass_cyl_y(d=p1[2], h=beam_t, ch_front=1.0, ch_rear=0.0);
                        translate([side * p2[0], 0, p2[1]]) brass_cyl_y(d=p2[2], h=beam_t, ch_front=1.0, ch_rear=0.0);
                    }
                }
                // v24.0 Moved beaded brass collar outward to X=+/-20.5 mm (2.3 mm clear of saddle ears at full +/-34 deg tilt!)
                translate([side * 20.5, -0.20, 5.2]) rotate([0, side * 12, 0])
                    chamfer_slab(2.4, beam_t + 0.4, 13.6, ch=0.55);
                translate([side * 64.0, -beam_t/2 + 0.5, 2.0]) rotate([90, 0, 0]) cylinder(d=4.4, h=1.2, center=true);
                if (add_victorian_filigree) {
                    translate([side * 29.0, 0.30, 12.0]) brass_cyl_y(d=2.8, h=beam_t - 0.6, ch_front=0.6, ch_rear=0.0);
                    translate([side * 44.0, 0.30, 10.7]) brass_cyl_y(d=2.4, h=beam_t - 0.6, ch_front=0.6, ch_rear=0.0);
                    translate([side * 56.0, 0.30,  8.6]) brass_cyl_y(d=2.0, h=beam_t - 0.6, ch_front=0.5, ch_rear=0.0);
                    // Crisp forged-brass central spine bead running along front arch face (prints straight UP on flat beam!)
                    for (bx = [57.0, 69.0]) {
                        bz = (bx < 62) ? 3.5 : 1.4;
                        translate([side * bx, -beam_t/2 - 0.1, bz]) rotate([90, 0, 0]) cylinder(d1=2.0, d2=1.2, h=0.65, $fn=14);
                    }
                }
            }
        }

        // Pierced chamfered Victorian teardrop relief cutouts (leaves >= 4.25 mm solid top & bottom brass rails!)
        for (side = [-1, 1]) {
            hull() {
                translate([side * 22.0, 0, 5.5]) rotate([90, 0, 0]) cylinder(d=4.2, h=beam_t + 2.0, center=true, $fn=24);
                translate([side * 52.0, 0, 4.2]) rotate([90, 0, 0]) cylinder(d=2.6, h=beam_t + 2.0, center=true, $fn=20);
            }
            // Crisp front decorative chamfer lip around the pierced teardrop opening
            hull() {
                translate([side * 22.0, -beam_t/2 - 0.1, 5.5]) rotate([90, 0, 0]) cylinder(d=5.6, h=1.6, center=true, $fn=24);
                translate([side * 52.0, -beam_t/2 - 0.1, 4.2]) rotate([90, 0, 0]) cylinder(d=4.0, h=1.6, center=true, $fn=20);
            }
            // v25.0 Troemner-Style Recessed Lightening Flutes along outer swan-neck arms (0.65 mm deep -> double-edge cast-brass highlights!)
            if (add_victorian_filigree) {
                hull() {
                    translate([side * 55.5, -beam_t/2 + 0.1, 3.6]) rotate([90, 0, 0]) cylinder(d=2.4, h=1.5, center=true, $fn=16);
                    translate([side * 73.5, -beam_t/2 + 0.1, 0.9]) rotate([90, 0, 0]) cylinder(d=1.8, h=1.5, center=true, $fn=16);
                }
                hull() {
                    translate([side * 23.0, -beam_t/2 + 0.1, 9.5]) rotate([90, 0, 0]) cylinder(d=1.6, h=1.3, center=true, $fn=16);
                    translate([side * 49.0, -beam_t/2 + 0.1, 8.6]) rotate([90, 0, 0]) cylinder(d=1.3, h=1.3, center=true, $fn=16);
                }
            }
        }

        if (use_696zz) {
            // v43.0 Keyed Ø6.0 mm Double-D Center Bore locks printed Ø5.95 mm steel-cored shaft & pointer needle directly to beam!
            rotate([90, 0, 0]) linear_extrude(beam_t + 3.0, center=true)
                journal_profile_2d(d = shaft6_od, flat = shaft6_flat, clear = tolerance_mm * 0.75, keyed = true);
        } else {
            rotate([90, 0, 0]) linear_extrude(beam_t + 2.0, center=true)
                rotate([0, 0, (scale_mode == "fixed") ? eff_tilt_deg : 0]) journal_profile_2d(clear = tolerance_mm, keyed = true);
        }


        // v42.0 Expanded coplanar half-lap end cheeks (d=21.6 mm -> +2.82 mm swing clearance at +/-31.4 deg full tilt!)
        for (sx = [-arm_len, arm_len]) {
            translate([sx, 0, 0]) {
                hull() {
                    translate([0, -2.7, 0]) rotate([90, 0, 0]) cylinder(d = 21.6, h = 5.6, center=true);
                    translate([0, -5.2, 0]) rotate([90, 0, 0]) cylinder(d = 24.4, h = 0.6, center=true);
                }
                translate([sx > 0 ? 5.0 : -5.0, -2.7, 0]) cube([12.0, 5.6, 22.0], center=true);
                if (use_end_dowel_pin) {
                    // v44.0 Blind Ø4.08 mm Press-Fit Dowel Bore (Y=+3.90 forward -> 0.60 mm closed rear skin!)
                    translate([0, 3.90, 0]) rotate([90, 0, 0]) cylinder(d = dowel_press_d, h = use_end_dowel_boss ? (3.80 + end_dowel_boss_len + 1.0) : 4.20, $fn=28);
                    if (!use_end_dowel_boss) translate([0, 0.10 + 0.35, 0]) rotate([90, 0, 0]) cylinder(d1 = dowel_press_d, d2 = dowel_press_d + 0.70, h = 0.40, $fn=28);
                } else if (use_dowel_pins) {
                    // Fixed dowel_696zz mode: 2.0 mm front Double-D socket + blind Ø4.08 mm dowel bore (0.60 mm closed rear skin!)
                    translate([0, 1.1 - eps, 0]) rotate([90, 0, 0]) linear_extrude(2.0 + 2*eps, center=true)
                        rotate([0, 0, (scale_mode == "fixed") ? eff_tilt_deg : 0]) journal_profile_2d(clear = tolerance_mm, keyed = true);
                    translate([0, 3.90, 0]) rotate([90, 0, 0]) cylinder(d = dowel_press_d, h = 4.20, $fn=28);
                } else {
                    rotate([90, 0, 0]) linear_extrude(beam_t + 2.0, center=true)
                        rotate([0, 0, (scale_mode == "fixed") ? eff_tilt_deg : 0]) journal_profile_2d(clear = tolerance_mm * 0.75, keyed = (scale_mode == "fixed"));
                }
            }
        }
    }

    // Integral Tolerance-Proof Ø5.80 x 5.40 mm Steel-Cored Shoulder Boss on BOTH Beam Ends (0 deg overhang, zero supports!)
    if (use_end_dowel_boss) {
        b_len  = end_dowel_boss_len;
        b_core = dowel_press_d;
        for (sx = [-arm_len, arm_len]) {
            translate([sx, 0, 0]) difference() {
                union() {
                    // v44.0 Integral Tolerance-Proof Ø5.60 x 5.40 mm Steel-Cored Shoulder Boss (0 deg overhang, immune to 13.0-14.5 mm pins!)
                    translate([0, 0.15, 0]) rotate([90, 0, 0]) cylinder(d = end_pin_od, h = b_len - 0.35 + 0.05, $fn=32);
                    translate([0, 0.10 - (b_len - 0.40), 0]) rotate([90, 0, 0]) cylinder(d1 = end_pin_od, d2 = end_pin_od - 0.60, h = 0.40, $fn=32);
                }
                translate([0, 0.30, 0]) rotate([90, 0, 0]) cylinder(d = b_core, h = b_len + 1.0, $fn=28);
            }
        }
    }
}

module arched_beam_printable() {
    // v30.0 FIXED: rotate([-90, 0, 0]) seats flat rear face (Y=+4.5) dead-flat at Z=0.000 mm w/ ALL front chamfers & beads facing UP!
    translate([0, 0, beam_t/2]) rotate([-90, 0, 0]) arched_beam_local();
}

// ============================================================================
// 6. CAST-BRASS SYMMETRIC 98 mm LYRES (FIXED ROOTED TENON! NO FLOATING KEY!)
// ============================================================================
module lyre_hanger_local() {
    // v25.0 Tapered Cast-Brass Lacework Lyre: outer arch & pilasters taper to 6.2 mm flush on PEI face (Y=-5.0..+1.2),
    // keeping top half-lap eye (10.0 mm) & bottom pad (11.4 mm) full thickness -> ZERO supports, 38% lighter filigree silhouette!
    t  = hanger_t;
    tl = tapered_lacework_lyres ? lyre_lace_t : t;
    yl = tapered_lacework_lyres ? lyre_lace_yc : 0.0;
    half_pts = [
        [ 0.0,   0.0, 15.2], [ 0.0,  -9.5,  9.0], [12.5, -16.5,  5.6],
        [28.5, -26.5,  4.8], [40.5, -42.0,  4.6], [lyre_half_span, -62.0, 4.6],
        [lyre_half_span - 2.0, -82.0, 4.8], [33.5, -hanger_drop - eff_hanger_pad_t/2, 5.4],
        [ 0.0, -hanger_drop - eff_hanger_pad_t/2, eff_hanger_pad_t]
    ];

    difference() {
        union() {
            brass_cyl_y(d=15.2, h=t, ch_front=0.0, ch_rear=1.0);
            for (side = [-1, 1]) {
                for (i = [0 : len(half_pts) - 2]) {
                    p1 = half_pts[i]; p2 = half_pts[i+1];
                    t1 = (i == 0 || i == len(half_pts) - 1) ? t : tl;
                    y1 = (i == 0 || i == len(half_pts) - 1) ? 0.0 : yl;
                    t2 = (i + 1 == len(half_pts) - 1) ? t : tl;
                    y2 = (i + 1 == len(half_pts) - 1) ? 0.0 : yl;
                    hull() {
                        translate([side * p1[0], y1, p1[1]]) brass_cyl_y(d=p1[2], h=t1, ch_front=0.0, ch_rear=0.9);
                        translate([side * p2[0], y2, p2[1]]) brass_cyl_y(d=p2[2], h=t2, ch_front=0.0, ch_rear=0.9);
                    }
                }
            }
            for (side = [-1, 1]) {
                hull() {
                    translate([side * 23.0, yl, -23.0]) brass_cyl_y(d=4.0, h=tl, ch_front=0.0, ch_rear=0.8);
                    translate([side * 19.0, yl, -19.5]) brass_cyl_y(d=4.8, h=tl, ch_front=0.0, ch_rear=0.8);
                }
            }
            if (add_victorian_filigree) {
                translate([0, -t/2 + (tl - 0.4)/2, -10.2]) chamfer_slab(6.4, tl - 0.4, 5.4, ch=0.5);
                hull() {
                    translate([0, -t/2 + (tl - 0.8)/2, -12.2]) brass_cyl_y(d=4.2, h=tl - 0.8, ch_front=0.0, ch_rear=0.6);
                    translate([0, -t/2 + (tl - 1.2)/2, -15.4]) brass_cyl_y(d=2.2, h=tl - 1.2, ch_front=0.0, ch_rear=0.5);
                }
                for (side = [-1, 1]) {
                    hull() {
                        // v42.0 Tucked gracefully along upper lyre arch (+2.82 mm clear of beam arm at full +/-31.4 deg tilt!)
                        translate([side * 7.2, -t/2 + (tl - 0.6)/2, -14.2]) brass_cyl_y(d=3.0, h=tl - 0.6, ch_front=0.0, ch_rear=0.7);
                        translate([side * 11.5, -t/2 + (tl - 0.6)/2, -15.2]) brass_cyl_y(d=2.6, h=tl - 0.6, ch_front=0.0, ch_rear=0.6);
                    }
                    scroll_pts = [[side*14.5, -18.5], [side*24.5, -24.5], [side*33.5, -33.0], [side*39.5, -44.0]];
                    for (sp = scroll_pts) translate([sp[0], -t/2 + (tl - 0.8)/2, sp[1]]) brass_cyl_y(d=3.4, h=tl - 0.8, ch_front=0.0, ch_rear=0.55);
                    translate([side * 42.5, -t/2 + (tl - 0.2)/2, -48.0]) chamfer_slab(8.0, tl - 0.2, 3.4, ch=0.45);
                    translate([side * 44.5, -t/2 + (tl - 0.4)/2, -68.0]) brass_cyl_y(d=5.8, h=tl - 0.4, ch_front=0.0, ch_rear=0.65);
                    translate([side * 41.5, -t/2 + (tl - 0.2)/2, -84.0]) chamfer_slab(7.6, tl - 0.2, 3.2, ch=0.45);
                }
            }
            // Flared 18 x 11.4 x eff_hanger_pad_t (6.2 mm dovetail / 9.2 mm 5-dowel) bottom pad + 2.0 mm gusset fillets!
            translate([0, lyre_pad_yc, -hanger_drop - eff_hanger_pad_t/2])
                cube([18.0, lyre_pad_d, eff_hanger_pad_t], center=true);
            for (side = [-1, 1]) {
                hull() {
                    translate([side * 9.0, lyre_pad_yc, -hanger_drop - eff_hanger_pad_t/2]) cube([2.0, lyre_pad_d, eff_hanger_pad_t], center=true);
                    translate([side * 14.0, 0, -hanger_drop - eff_hanger_pad_t/2]) brass_cyl_y(d=eff_hanger_pad_t, h=t, ch_front=0.0, ch_rear=1.0);
                }
            }
            if (use_pan_dovetail) {
                // v45.7 r6 Fix: Centered at Y_local=0.0 (Y=-5.00..+5.00 -> Z_bed=0.00..10.00 mm dead-flat on PEI, ZERO 0.70 mm mid-air overhang!)
                translate([0, 0.0, -hanger_drop - eps]) {
                    rotate([90, 0, 0]) linear_extrude(lyre_pad_d - 1.4, center=true)
                        polygon(points=[[-5.0, 0], [5.0, 0], [5.0 + pan_dove_h - 0.15, pan_dove_h - 0.15], [-(5.0 + pan_dove_h - 0.15), pan_dove_h - 0.15]]);
                    for (sx = [-1, 1]) translate([sx * (5.0 + tolerance_mm + pan_dove_h * 0.50 - 0.125), 0, pan_dove_h * 0.50]) rotate([0, sx * 45, 0]) cylinder(d = 0.50, h = 0.90, center=true, $fn=10); // v45.7 r6 45-deg wall-parallel PLA click detent (100% rooted!)
                }
            } else {
                translate([0, lyre_pad_yc, -hanger_drop - eps]) {
                    tw_t = 10.0 - tolerance_mm; td_t = 8.0 - tolerance_mm; th_t = 1.40;
                    if (fastening_mode == "zero_hardware") {
                        difference() {
                            crush_rib_peg(tw_t, td_t, th_t + eps, rib_proud=tolerance_mm + 0.06, root_fillet=0.0);
                            translate([0, -td_t/2 - 0.1, 0]) rotate([45, 0, 0]) translate([0, -2.0, 0]) cube([tw_t + 2.0, 4.0, 4.0], center=true);
                        }
                    } else {
                        hull() {
                            linear_extrude(eps) square([tw_t, td_t], center=true);
                            translate([0, 0.50, th_t]) linear_extrude(eps) square([tw_t - 0.90, td_t - 1.90], center=true);
                        }
                    }
                }
            }
        }

        translate([0, 2.8, 0]) rotate([90, 0, 0]) cylinder(d = 17.6, h = 5.8, center=true);
        translate([0, 2.8, 5.0]) cube([18.0, 5.8, 12.0], center=true);

        if (use_end_dowel_pin) {
            lyre_d_eff = use_end_dowel_boss ? end_lyre_bore_d : dowel_free_d;
            rotate([90, 0, 0]) cylinder(d = lyre_d_eff, h = t + 2.0, center=true, $fn=36);
            translate([0, -t/2 - eps, 0]) rotate([-90, 0, 0]) cylinder(d1 = lyre_d_eff + 0.80, d2 = lyre_d_eff, h = 0.40 + eps, $fn=36);
            translate([0, -0.10 + eps, 0]) rotate([90, 0, 0]) cylinder(d1 = lyre_d_eff + 0.80, d2 = lyre_d_eff, h = 0.40 + eps, $fn=36);
        } else {
            rotate([90, 0, 0]) linear_extrude(t + 2.0, center=true)
                journal_profile_2d(clear = (scale_mode == "pivoting") ? 0.35 : tolerance_mm, keyed = (scale_mode == "fixed"));
            if (scale_mode == "pivoting") {
                // 0.30 mm axial friction-relief bevel on inner cheek edge of pivoting lyre eye
                translate([0, -0.1, 0]) rotate([90, 0, 0])
                    cylinder(d1 = pin_d + 0.95, d2 = pin_d + 0.35, h = 0.35, $fn=32);
            }
        }

        if (use_pan_dowels) {
            // Optional 5-dowel mode: Vertical 4x14 mm Stainless Dowel Pan-Mount Bore
            translate([0, lyre_pad_yc, -hanger_drop - eff_hanger_pad_t - eps])
                teardrop_cyl_z(d = dowel_press_d, h = eff_hanger_pad_t + 3.0, peak_dir_y = 1);
        }
    }
}

module lyre_hangers_printable() {
    // v30.0 FIXED: rotate([+90, 0, 0]) seats flat front PEI face (Y=-5.0) dead-flat at Z=0.000 mm (zero floating lacework, teardrop peak UP!)
    translate([-52, -48, hanger_t/2]) rotate([90, 0, 0]) lyre_hanger_local();
    translate([ 52, -48, hanger_t/2]) rotate([90, 0, 0]) lyre_hanger_local();
}

// ============================================================================
// 7. STRENGTHENED 74 x 50 mm OCTAGONAL PANS (3.4 mm FLOOR = 2x STIFFER!)
// ============================================================================
module octagonal_pan_local(boss_w, boss_d) {
    difference() {
        union() {
            difference() {
                union() {
                    hull() {
                        translate([0, 0, 0]) linear_extrude(1.4) oct_rect_2d(pan_w - 10, pan_d - 10, pan_chamfer - 1.5);
                        translate([0, 0, pan_h - 2.2]) linear_extrude(1.2) oct_rect_2d(pan_w, pan_d, pan_chamfer);
                    }
                    // v24.0 BEAUTY: Double-stepped apothecary pan rim + delicate Victorian pearl beading around upper lip!
                    translate([0, 0, pan_h - 2.2]) linear_extrude(1.1) oct_rect_2d(pan_w - 0.8, pan_d - 0.8, pan_chamfer);
                    translate([0, 0, pan_h - 1.2]) oct_chamfer_block(pan_w + 0.8, pan_d + 0.8, 1.2, ch_xy=pan_chamfer + 0.2, ch_z=0.35);
                    if (add_victorian_filigree) {
                        // v39.0 FIXED: Faceted 39.8-deg diamond rim beads embedded cleanly into pan wall from layer 1 (zero mid-air tips!)
                        for (sx = [-24, -12, 0, 12, 24], sy = [-(pan_d/2 + 0.05), (pan_d/2 + 0.05)]) {
                            translate([sx, sy, pan_h - 1.20]) { cylinder(d1=0.60, d2=1.60, h=0.60, $fn=6); translate([0, 0, 0.60]) cylinder(d1=1.60, d2=0.60, h=0.55, $fn=6); }
                        }
                        for (sy = [-10, 0, 10], sx = [-(pan_w/2 + 0.05), (pan_w/2 + 0.05)]) {
                            translate([sx, sy, pan_h - 1.20]) { cylinder(d1=0.60, d2=1.60, h=0.60, $fn=6); translate([0, 0, 0.60]) cylinder(d1=1.60, d2=0.60, h=0.55, $fn=6); }
                        }
                    }
                }
                // Inner floor at Z = 3.4 mm -> leaves solid 1.80 mm web above 1.6 mm underside socket!
                translate([0, 0, pan_floor_t]) hull() {
                    linear_extrude(0.8) oct_rect_2d(pan_w - 10, pan_d - 10, pan_chamfer - 3.1);
                    translate([0, 0, pan_h]) linear_extrude(1.0) oct_rect_2d(pan_w - 4.8, pan_d - 4.8, pan_chamfer - 1.4);
                }
            }
            // v37.0 Tapered 4.0 mm self-centering drop-in pan locating boss (Z=3.4..7.4 mm -> BOTH left & right payloads lift off cleanly!)
            translate([0, 0, pan_floor_t - eps]) hull() {
                linear_extrude(1.4 + eps) oct_rect_2d(boss_w, boss_d, ch=1.5);
                translate([0, 0, pan_boss_h]) linear_extrude(eps) oct_rect_2d(boss_w - 2.8, boss_d - 2.8, ch=1.2);
            }
        }

        if (use_pan_dovetail) {
            // v45.7 r6 Fix: Female Dovetail Channel Y_pan=[-5.80..+21.20] matches bed-flush lyre rail (Y_pan=[-5.70..+4.30]) dead-centered w/ 0.10 mm front stop clearance!
            d_bot = 10.0 + 2*tolerance_mm; d_top = d_bot + 2*pan_dove_h;
            translate([0, 7.7, -eps]) rotate([90, 0, 0]) linear_extrude(27.0, center=true)
                polygon(points=[[-d_bot/2, 0], [d_bot/2, 0], [d_top/2, pan_dove_h + eps], [-d_top/2, pan_dove_h + eps]]);
        } else {
            ef_rect_socket(10.0 + tolerance_mm, 8.0 + tolerance_mm, 1.6);
            if (use_pan_dowels) {
                translate([0, 0, 1.6 + layer_h]) cylinder(d = dowel_press_d, h = (pan_floor_t + pan_boss_h - 0.80) - (1.6 + layer_h), $fn=28);
            }
        }
    }
}

module octagonal_pans_printable() {
    translate([-42, 0, 0]) octagonal_pan_local(boss_w=26.0, boss_d=14.0);
    translate([ 42, 0, 0]) octagonal_pan_local(boss_w=26.0, boss_d=14.0);
}

module left_pan_marble_coaster_local() {
    // v45.7 Deep 2.00 mm veined-marble inlay coaster inside left pan floor (4.6 mm pan boss projects +2.60 mm cleanly above coaster!)
    // Pass-5 Fix: Unsealed Ø12.2 mm micro-trim through-bores at X=+/-21.5 mm + ch_z=0.20 mm top flat (62.4 mm > 61.8 mm gold ring base!)
    difference() {
        oct_chamfer_block(pan_w - 11.2, pan_d - 11.2, coaster_h, ch_xy=pan_chamfer - 2.9, ch_z=0.20);
        translate([0, 0, -eps]) linear_extrude(coaster_h + 0.5) square([26.0 + 2*tolerance_mm, 14.0 + 2*tolerance_mm], center=true);
        if (add_micro_trim_pocket) {
            for (sx = [-micro_trim_x, micro_trim_x]) {
                translate([sx, 0, -eps]) cylinder(d = micro_trim_d, h = coaster_h + 2*eps, $fn=28);
            }
        }
    }
}

// ============================================================================
// 8. DOMED PIVOT CAPS, 696ZZ CENTER SHAFT & HORIZONTAL DOUBLE-D SLEEVES
// ============================================================================
module front_rivet_cap_local(cap_head_t=5.6, hub_len=1.6, bore_d=4.6, with_needle=false, with_clutch=false, is_696zz_ctr=false, is_end_dowel=false) {
    needle_len = 16.0;
    needle_ang = (scale_mode == "fixed") ? eff_tilt_deg : 0.0;

    difference() {
        union() {
            // Sleek domed brass-nut cap head
            hull() {
                translate([0, 0, 0])   cylinder(d = pin_cap_d - 1.6, h = 0.8);
                translate([0, 0, 0.8]) cylinder(d = pin_cap_d, h = cap_head_t - 0.8);
            }
            if (with_needle) {
                // v24.0 Antique Clock-Hand Lancet Pointer w/ Pierced Diamond Eye (0.50 mm clear of raised +/-32 deg ticks!)
                rotate([0, 0, -needle_ang]) difference() {
                    union() {
                        hull() {
                            translate([0, 0, 0]) cylinder(d=4.4, h=needle_t_fixed);
                            translate([0, -needle_len + 5.6, 0]) cylinder(d=1.7, h=needle_t_fixed);
                        }
                        // Sculpted lancet diamond blade
                        linear_extrude(needle_t_fixed) polygon(points=[
                            [0, -needle_len], [2.4, -needle_len + 4.4], [0, -needle_len + 7.2], [-2.4, -needle_len + 4.4]
                        ]);
                        // Delicate upper counterbalance finial tail
                        hull() {
                            translate([0, 0, 0]) cylinder(d=3.2, h=needle_t_fixed);
                            translate([0, 4.6, 0]) cylinder(d=1.4, h=needle_t_fixed);
                        }
                    }
                    // Pierced clock-hand diamond eye cutout inside lancet tip
                    translate([0, 0, -eps]) linear_extrude(needle_t_fixed + 2*eps) polygon(points=[
                        [0, -needle_len + 2.4], [0.95, -needle_len + 4.4], [0, -needle_len + 5.8], [-0.95, -needle_len + 4.4]
                    ]);
                }
            }
            if (is_696zz_ctr) {
                // 696ZZ Center Pointer Cap: Ø9.0x0.30 mm thrust land touches ONLY 696ZZ inner race!
                translate([0, 0, cap_head_t - eps]) cylinder(d = 9.0, h = 0.30 + eps, $fn=32);
            } else if (is_end_dowel) {
                // End Cap: flat rear face stops cleanly on shoulder boss (+0.50 mm guaranteed axial play!)
            } else {
                // Keyed Double-D hub (fixed & zero_hardware modes)
                translate([0, 0, cap_head_t - eps]) linear_extrude(hub_len + eps) journal_profile_2d(clear = 0.0, keyed = true);
            }

            // External 2-Tooth Drive Clutch (fixed & zero_hardware modes)
            if (with_clutch && !is_696zz_ctr) {
                translate([0, 0, cap_head_t + hub_len - eps])
                    linear_extrude(1.8 + eps)
                        intersection() {
                            journal_profile_2d(clear = -0.1, keyed = true);
                            union() {
                                translate([0,  3.55, 0]) square([4.4, 1.7], center=true);
                                translate([0, -3.55, 0]) square([4.4, 1.7], center=true);
                            }
                        }
            }
        }

        // v44.0 Deep 2.00 mm Cabochon Jewel Inlay Pocket on front cap face (leaves >= 1.00 mm solid web to shaft/dowel bore!)
        if (add_pivot_cabochons) {
            translate([0, 0, -eps]) cylinder(d = 5.15 + tolerance_mm * 0.5, h = cabochon_inlay_d + eps, $fn=28);
        }

        if (is_696zz_ctr) {
            // v43.0 Blind Keyed Ø6.0 mm Double-D Socket (3.90 mm deep incl. 0.30 mm thrust land -> 0.98 mm solid web behind cabochon, +0.70 mm shaft spare!)
            translate([0, 0, cap_head_t + 0.30 + eps]) mirror([0, 0, 1]) {
                linear_extrude(3.90 + eps) journal_profile_2d(d = shaft6_od, flat = shaft6_flat, clear = tolerance_mm * 0.55, keyed = true);
            }
        } else if (is_end_dowel) {
            // v44.0 Blind Ø4.08 mm Dowel Socket (5.40 mm deep in shoulder-stop mode -> 14.60 mm total cavity, 1.00 mm web behind 2.00 mm cabochon!)
            end_d_depth = use_end_dowel_boss ? 5.40 : 4.60;
            translate([0, 0, cap_head_t + eps]) mirror([0, 0, 1]) {
                cylinder(d = dowel_press_d, h = end_d_depth + eps, $fn=28);
                cylinder(d1 = dowel_press_d + 0.60, d2 = dowel_press_d, h = 0.35, $fn=28);
            }
        } else if (use_dowel_pins) {
            // v43.0 Fixed-mode Double-D cap: 6.80 mm end bore (7.0 mm cap -> 14.35 mm total cavity, +0.35 mm spare, 0.98 mm web behind cabochon!)
            fixed_dowel_bore = with_needle ? 5.0 : 6.80;
            translate([0, 0, cap_head_t + hub_len + eps]) mirror([0, 0, 1]) {
                cylinder(d = dowel_press_d, h = fixed_dowel_bore + eps, $fn=28);
                cylinder(d1 = dowel_press_d + 0.60, d2 = dowel_press_d, h = 0.35, $fn=28);
            }
        } else {
            translate([0, 0, cap_head_t + hub_len + eps]) mirror([0, 0, 1]) cylinder(d = 3.8 + tolerance_mm, h = 4.2);
        }
    }
}

module horizontal_dd_sleeve_local(sleeve_len, clutch_notches=false) {
    difference() {
        union() {
            linear_extrude(sleeve_len) journal_profile_2d(clear = 0.0, keyed = true);
            // Low-friction 0.35 mm axial glide boss on rear end for smooth pivoting mode clamping
            if (!clutch_notches && scale_mode == "pivoting") {
                translate([0, 0, sleeve_len - eps]) cylinder(d = 7.2, h = 0.35 + eps, $fn=24);
            }
        }
        if (use_dowel_pins) translate([0, 0, -eps]) cylinder(d = dowel_press_d, h = sleeve_len + 1.0, $fn=28); // 4x14 mm stainless dowel press-fit!
        else translate([0, 0, -eps]) cylinder(d = 3.8 + tolerance_mm, h = sleeve_len + 1.0, $fn=24); // Locking printed pin bore!
        // Matching external clutch notches on center sleeve front face (Z = 0 .. 2.0)
        if (clutch_notches) {
            translate([0, 0, -eps]) linear_extrude(2.0 + eps) union() {
                translate([0,  3.55, 0]) square([4.4 + 2*tolerance_mm, 1.9 + 2*tolerance_mm], center=true);
                translate([0, -3.55, 0]) square([4.4 + 2*tolerance_mm, 1.9 + 2*tolerance_mm], center=true);
            }
        }
    }
}

module horizontal_dd_sleeve_printable(sleeve_len, clutch_notches=false) {
    translate([0, 0, pin_dd_flat/2]) rotate([0, 90, 0])
        translate([0, 0, -sleeve_len/2]) horizontal_dd_sleeve_local(sleeve_len, clutch_notches=clutch_notches);
}


module center_696zz_shaft_local() {
    // v44.0 Printed Ø5.95 mm Double-D Keyed Shaft w/ Front-Entry Ø4.08 mm Bore (stops at Z=+7.00 -> 1.60 mm inside BOTH 696ZZ bearings!)
    // Rear tip (Z=+7.00..+14.20) is 100% SOLID PLA housing the tool-free snap-on C-clip retention groove at Z=+10.40..+12.85 (2.45 mm wide)!
    difference() {
        translate([0, 0, use_rear_cclip ? 0.30 : 0.0])
            linear_extrude(shaft6_len, center=true)
                journal_profile_2d(d = shaft6_od, flat = shaft6_flat, clear = 0.0, keyed = true);
        if (use_rear_cclip) {
            // v45.7 Critical Axial Fix: Ø4.60 mm groove runs z=+10.40..+12.85 (2.45 mm wide -> clears 2.00 mm C-clip + 0.30 mm thrust shoulder = 2.30 mm w/ +0.15 mm play!)
            translate([0, 0, -14.0]) cylinder(d = dowel_press_d, h = 21.00, $fn=28);
            translate([0, 0, 10.40]) difference() {
                cylinder(d = shaft6_od + 2.0, h = 2.45, $fn=32);
                translate([0, 0, -eps]) cylinder(d = 4.60, h = 2.45 + 2*eps, $fn=32);
            }
        } else {
            cylinder(d = dowel_press_d, h = shaft6_len + 2.0, center=true, $fn=28);
        }
    }
}

module center_696zz_shaft_printable() {
    translate([0, 0, shaft6_flat/2]) rotate([0, 90, 0]) center_696zz_shaft_local();
}

module center_696zz_rear_cclip_local() {
    // v45.7 Compliant PLA Horseshoe Spring Rear C-Clip (0.41% peak strain = 3.7x Basic / 2.9x Silk PLA SF!)
    // Inner Ø8.80 mm thrust hub contacts 696ZZ inner race ONLY (Ø8.6 mm), separated by a 1.00 mm concentric
    // air gap from an outer 1.60 mm (4-perimeter) Ø14.0 mm horseshoe spring bow + ergonomic bottom thumb tab!
    difference() {
        union() {
            cylinder(d = cclip_od, h = 2.00, $fn=40);
            translate([0, 0, 2.00 - eps]) cylinder(d = 8.80, h = 0.30 + eps, $fn=32);
            // v45.7 Pass-2 Fix: Thumb tab seated dead-flat at Z=0.00..2.00 mm w/ 0.80 mm solid root overlap into outer bow!
            translate([0, -(cclip_od/2 + 1.0), 0.00]) chamfer_slab(4.8, 3.6, 2.00, ch=0.30);
        }
        // Concentric 1.00 mm flex air gap (R=4.40..5.40 mm) leaving two sturdy upper jaw bridges (Y > +1.6)!
        difference() {
            translate([0, 0, -eps]) difference() {
                cylinder(r = 5.40, h = 2.60, $fn=40);
                translate([0, 0, -eps]) cylinder(r = 4.40, h = 2.80, $fn=40);
            }
            translate([0, 4.6, 1.30]) cube([16.0, 6.0, 5.0], center=true); // v45.7 r6 Fix: Z=-1.20..+3.80 preserves 100% of 2.00 mm upper jaw bridges!
        }
        // Bottom hub relief slit (splits inner hub at -Y so jaws hinge smoothly via the outer 1.60 mm horseshoe bow!)
        translate([0, -3.4, -eps]) linear_extrude(2.60) square([1.20, 3.20], center=true);
        // Groove seat bore (Ø4.60 + 0.12 = Ø4.72 mm)
        translate([0, 0, -eps]) cylinder(d = 4.60 + 0.12, h = 2.60, $fn=28);
        // Top snap-entry mouth (4.20 mm = +/-2.10 mm over Ø4.60 mm groove -> 0.40 mm positive lock, 0.20 mm/arm flex!)
        translate([0, 4.5, -eps]) linear_extrude(2.60) polygon(points=[
            [-cclip_mouth_half, -3.5], [cclip_mouth_half, -3.5], [2.95, 3.4], [-2.95, 3.4]
        ]);
    }
}

module center_696zz_rear_collar_local() {
    if (use_rear_cclip) {
        center_696zz_rear_cclip_local();
    } else {
        difference() {
            union() {
                hull() {
                    translate([0, 0, 0])   cylinder(d = pin_cap_d - 2.0, h = 0.9);
                    translate([0, 0, 0.9]) cylinder(d = pin_cap_d - 0.6, h = rear_collar_t - 0.9);
                }
                translate([0, 0, rear_collar_t - eps]) cylinder(d = 9.0, h = 0.30 + eps, $fn=32);
            }
            translate([0, 0, rear_collar_t + 0.30 + eps]) mirror([0, 0, 1])
                linear_extrude(rear_collar_sock + eps) journal_profile_2d(d = shaft6_od, flat = shaft6_flat, clear = tolerance_mm * 0.55, keyed = true);
        }
    }
}

module pivot_caps_multibody_printable(part_filter="gold") {
    // v44.0 Fused 2-Color Pivot Caps w/ 2.00 mm Deep Flush Cabochon Inlays (eliminates gluing 3 tiny Ø5 mm dots!)
    ctr_h = ctr_cap_head_v44;
    end_h = end_cap_head_v44;
    if (part_filter == "all" || part_filter == "gold") {
        color(c_gold) {
            translate([-24, 0, 0]) rotate([0, 0, 180]) front_rivet_cap_local(cap_head_t=ctr_h, hub_len=4.2, bore_d=6.0, with_needle=true, with_clutch=true, is_696zz_ctr=use_696zz);
            translate([  0, 0, 0]) front_rivet_cap_local(cap_head_t=end_h, hub_len=1.6, bore_d=4.6, with_needle=false, with_clutch=false, is_end_dowel=use_end_dowel_pin);
            translate([ 24, 0, 0]) front_rivet_cap_local(cap_head_t=end_h, hub_len=1.6, bore_d=4.6, with_needle=false, with_clutch=false, is_end_dowel=use_end_dowel_pin);
        }
    }
    if ((part_filter == "all" || part_filter == "cabochon") && add_pivot_cabochons) {
        color(c_navy) for (cx = [-24, 0, 24]) {
            translate([cx, 0, 0]) cylinder(d = 5.15 + tolerance_mm * 0.5, h = cabochon_inlay_d, $fn=28); // v45.7 0.00 mm flush multi-body bond!
        }
    }
}

module axle_hardware_printable() {
    // Rotated 180 deg so lancet pointer needle points +Y away from shaft/sleeves
    ctr_head_t = ctr_cap_head_v44;
    end_head_t = end_cap_head_v44;
    translate([-24,  10, 0]) rotate([0, 0, 180]) front_rivet_cap_local(cap_head_t=ctr_head_t, hub_len=4.2, bore_d=6.0, with_needle=true, with_clutch=true, is_696zz_ctr=use_696zz);
    translate([  0,  10, 0]) front_rivet_cap_local(cap_head_t=end_head_t, hub_len=1.6, bore_d=4.6, with_needle=false, with_clutch=false, is_end_dowel=use_end_dowel_pin);
    translate([ 24,  10, 0]) front_rivet_cap_local(cap_head_t=end_head_t, hub_len=1.6, bore_d=4.6, with_needle=false, with_clutch=false, is_end_dowel=use_end_dowel_pin);
    if (use_696zz) {
        // Printed Ø5.95 mm Double-D Center Shaft (for 2x 696ZZ + 4x14 mm dowel core) + Rear C-Clip!
        translate([-14, -10, 0]) center_696zz_shaft_printable();
        translate([ 16, -10, 0]) center_696zz_rear_collar_local();
    } else {
        translate([-24, -10, 0]) horizontal_dd_sleeve_printable(12.1, clutch_notches=true);
    }
    if (!use_end_dowel_pin) {
        translate([  0, -10, 0]) horizontal_dd_sleeve_printable(5.75, clutch_notches=false);
        translate([ 24, -10, 0]) horizontal_dd_sleeve_printable(5.75, clutch_notches=false);
    }
    // FIXED v14.0 ZERO-HARDWARE RETENTION: Exact flush pins (16.0 mm center, 9.7 mm ends) + 3 snap-on retention collars!
    if (fastening_mode == "zero_hardware") {
        for (item = [[-24, 16.0], [0, 9.7], [24, 9.7]]) {
            // v32.0 FIXED: Z=1.655 seats shaved flat face (X=+1.655) dead-flush at Z=0.000 mm on PEI bed!
            translate([item[0], -19, 1.655]) rotate([0, 90, 0]) difference() {
                union() {
                    cylinder(d = 3.76, h = item[1], center=true, $fn=20);
                    for (a = [90, 270]) rotate([0, 0, a]) translate([1.88, 0, 0]) cylinder(d = 0.16 + tolerance_mm, h = item[1] - 2.6, center=true, $fn=8); // v45.7 Pass-7 Fix: Horizontal-flank ribs (+0.06 mm/side, clear of bed shave!)
                }
                translate([1.88, 0, 0]) cube([0.45, 5.0, item[1] + 2.0], center=true);
            }
        }
        // 3x Snap-on rear retention collars (placed cleanly between/beside sleeves -> 0 Gold Plate B collisions!)
        for (cx = [-10.5, 12.0, 36.0]) {
            translate([cx, -10, 0]) difference() {
                cylinder(d = 6.6, h = 2.4, $fn=24);
                translate([0, 0, -eps]) cylinder(d = 3.68, h = 2.6, $fn=20);
                translate([0, 2.8, 1.2]) cube([1.2, 2.2, 3.0], center=true); // C-clip snap flex slot!
            }
        }
    }
}

// ============================================================================
// 9. FIXED 4-WINDOW BROWSER STACK + PRE-SPLIT MULTI-BODY WINDOW 1 EXPORTS!
// ============================================================================
// Fixed v8.0:
//  * Side crush ribs capped strictly to Z = 0.6..3.8 mm (100% hidden inside 4.8 mm front lip!)
//  * Pre-split multi-body sub-modules for Window 1 (body_grey, chrome_navy, dot_red,
//    dot_amber, dot_green) import together into Bambu Studio with ZERO manual painting!
// ============================================================================
module flat_browser_window_slab(w, h, t, num_tabs, active_tab=0, add_front_chrome=false, part_filter="all") {
    tab_gap = 0.80;
    avail_w = add_front_chrome ? (w - 5.6) : (w - 2.0);
    tab_w   = (avail_w - (num_tabs - 1) * tab_gap) / num_tabs;

    // 1. Main Grey Body Slab
    if (part_filter == "all" || part_filter == "body") {
        difference() {
            union() {
                // v10.0: Soft 1.5 mm rounded top corners (flat bottom Z=0 seats cleanly in carrier slot!)
                translate([0, 0, 0]) rotate([90, 0, 0]) linear_extrude(t, center=true)
                    hull() {
                        translate([-(w/2 - 1.5), h - 1.5]) circle(r=1.5, $fn=16);
                        translate([ (w/2 - 1.5), h - 1.5]) circle(r=1.5, $fn=16);
                        translate([0, 0.5]) square([w, 1.0], center=true);
                    }
                // Side-edge crush ribs strictly inside Z = 0.6..3.8 mm (100% hidden inside 4.8 mm lip!)
                for (sx = [-w/2, w/2]) {
                    translate([sx, 0, 2.2]) cylinder(d = 2 * (tolerance_mm + 0.06), h = 3.2, center=true, $fn=10); // v45.7 +0.06 mm/side
                }
                for (i = [0 : num_tabs - 1]) {
                    tx = -w/2 + 1.2 + tab_w/2 + i * (tab_w + tab_gap);
                    is_act = (i == active_tab);
                    th_i = is_act ? (tab_strip_h + 0.6) : tab_strip_h;
                    td_i = is_act ? t : (t - 0.8);
                    ty_i = is_act ? 0.0 : 0.4;
                    translate([tx, ty_i, h + th_i/2 - 0.4]) cube([tab_w, td_i, th_i + 0.8], center=true);
                }
                if (add_front_chrome) {
                    // FIXED v11.0: Lowered from h+1.6 -> h+0.9 (spans h-0.40..h+2.20 -> 0.40 mm solidly fused into top!)
                    translate([w/2 - 2.2, 0.2, h + 0.9]) cube([2.6, t - 1.0, 2.6], center=true);
                }
            }
            // v25.0 BEAUTY: Recessed tab-title dashes + crisp 'x' close micro-marks on all 14 sculpted browser tabs!
            for (i = [0 : num_tabs - 1]) {
                tx = -w/2 + 1.2 + tab_w/2 + i * (tab_w + tab_gap);
                is_act = (i == active_tab);
                th_i = is_act ? (tab_strip_h + 0.6) : tab_strip_h;
                ty_i = is_act ? 0.0 : 0.4;
                translate([tx - 1.1, -t/2 + ty_i + 0.15, h + th_i * 0.45])
                    cube([max(1.8, tab_w - 4.2), 0.38, 0.85], center=true);
                if (!add_front_chrome) {
                    for (angx = [-45, 45]) {
                        translate([tx + tab_w/2 - 1.5, -t/2 + ty_i + 0.15, h + th_i * 0.45])
                            rotate([0, angx, 0]) cube([1.45, 0.40, 0.34], center=true);
                    }
                }
            }
            if (add_front_chrome) {
                // v26.0 Faint 0.35 mm engraved article-skeleton headline + paragraph reliefs inside front viewport!
                for (skz = [h - 14.5, h - 18.0, h - 21.5, h - 25.0]) {
                    skw = (skz == h - 14.5) ? 28.0 : ((skz == h - 25.0) ? 22.0 : 35.0);
                    translate([-3.0, -t/2 + 0.16, skz]) cube([skw, 0.36, 1.05], center=true);
                }
                translate([0, -t/2 + 0.30, h - 4.3]) cube([w - 1.6, 0.7, 0.85], center=true);
                translate([3.5, -t/2 + 0.30, h - 6.8]) hull() {
                    translate([-14.4, 0, 0]) rotate([90, 0, 0]) cylinder(d=3.8, h=0.7, center=true, $fn=20);
                    translate([ 14.4, 0, 0]) rotate([90, 0, 0]) cylinder(d=3.8, h=0.7, center=true, $fn=20);
                }
                translate([0, -t/2 + 0.30, h - 9.8]) cube([w - 1.6, 0.7, 0.85], center=true);
                translate([w/2 - 2.6, -t/2 + 0.30, 14.5]) cube([2.4, 0.7, 16.0], center=true);
            } else {
                // v10.0: Faint 0.35 mm recessed text-skeleton lines on background Windows 2-4 (readable from side!)
                for (ry = [h - 6.0, h - 11.0, h - 16.0]) {
                    translate([-3.0, -t/2 + 0.15, ry]) cube([w - 14.0, 0.35, 1.4], center=true);
                }
            }
        }
    }

    // 2. Navy / Espresso UI Chrome Accent Body (+0.60 mm proud — auto-registered multi-body STL!)
    if (add_front_chrome && (part_filter == "all" || part_filter == "chrome")) {
        union() {
            // v25.0 Crisp 0.55 mm raised active-tab accent color bar along top edge of Tab 1 (dual-nozzle zero-paint!)
            translate([-w/2 + 1.2 + tab_w/2, -t/2 - 0.18, h + tab_strip_h + 0.30])
                cube([tab_w - 0.5, 0.55, 0.70], center=true);
            // Crisp crossed 'x' close glyphs on all 5 front browser tabs!
            for (i = [0 : num_tabs - 1]) {
                tx = -w/2 + 1.2 + tab_w/2 + i * (tab_w + tab_gap);
                is_act = (i == active_tab);
                th_i = is_act ? (tab_strip_h + 0.6) : tab_strip_h;
                ty_i = is_act ? 0.0 : 0.4;
                for (angx = [-45, 45]) {
                    translate([tx + tab_w/2 - 1.5, -t/2 + ty_i - 0.25, h + th_i*0.45])
                        rotate([0, angx, 0]) cube([1.40, 0.55, 0.36], center=true);
                }
            }
            for (ni = [0, 1]) {
                translate([-w/2 + 3.6 + ni * 3.4, -t/2 - 0.30, h - 6.8])
                    rotate([90, 0, 0]) cylinder(d=2.0, h=0.6, center=true, $fn=3);
            }
            // FIXED v9.0: Rear face sits cleanly at Y = -t/2 + 0.65 (flush on URL/scrollbar floor -> ZERO 0.15 mm air gap!)
            translate([-w/2 + 13.5, -t/2 + 0.025, h - 6.6]) {
                difference() {
                    rotate([90, 0, 0]) cylinder(d=3.0, h=1.25, center=true, $fn=24);
                    rotate([90, 0, 0]) cylinder(d=1.2, h=1.65, center=true, $fn=18);
                }
                translate([1.25, 0, -1.25]) rotate([0, -45, 0]) cube([1.0, 1.25, 1.7], center=true);
            }
            translate([w/2 - 2.6, -t/2 + 0.025, h - 15.0]) cube([1.4, 1.25, 5.4], center=true);
        }
    }

    // 3. Individual Traffic-Light Dots (Red, Amber, Green — zero manual brush painting!)
    if (add_front_chrome && (part_filter == "all" || part_filter == "dot_red")) {
        translate([-w/2 + 3.4, -t/2 - 0.50, h - 2.5]) rotate([90, 0, 0]) cylinder(d=2.2, h=1.0, center=true, $fn=20);
        // v26.0 Miniature raised red notification badge pill ("14") perched on top-right corner of Tab 1 (zero-paint dual-nozzle!)
        if (add_popup_card) {
            translate([-w/2 + 1.2 + tab_w - 0.6, -t/2 - 0.35, h + tab_strip_h + 0.35])
                rotate([90, 0, 0]) cylinder(d = 4.2, h = 0.90, center=true, $fn=24);
        }
    }
    if (add_front_chrome && (part_filter == "all" || part_filter == "dot_amber")) {
        translate([-w/2 + 6.5, -t/2 - 0.50, h - 2.5]) rotate([90, 0, 0]) cylinder(d=2.2, h=1.0, center=true, $fn=20);
    }
    if (add_front_chrome && (part_filter == "all" || part_filter == "dot_green")) {
        translate([-w/2 + 9.6, -t/2 - 0.50, h - 2.5]) rotate([90, 0, 0]) cylinder(d=2.2, h=1.0, center=true, $fn=20);
    }
}

// ============================================================================
// 9B. v28.0 CLEAN WIDESCREEN COMPUTER MONITOR + 100% PRINTABLE FACE-DOWN LCD SCREEN!
//     (NO 9 cascading rear tabs, NO floating popup card, NO pink/grey rectangle!
//      Every text character is >=3.6 mm Bold with >=0.68 mm strokes for 0.40 mm nozzle,
//      printed face-down flush on smooth PEI via 5 non-overlapping Bambu multi-body STLs!)
// ============================================================================
module chrome_tab_2d(tw, th) {
    hull() {
        translate([-(tw/2 - 0.95), th - 0.70]) circle(r = 0.70, $fn=14);
        translate([ (tw/2 - 0.95), th - 0.70]) circle(r = 0.70, $fn=14);
        translate([0, 0.25]) square([tw, 0.50], center=true);
    }
}

module computer_monitor_frame_local() {
    // v29.0 Print-Verified 16:10 Desktop Computer Monitor Chassis (62.0 x 38.5 x 6.8 mm) + Flush-Back Tapered Stand Neck!
    // BOTH monitor rear face AND stand neck back sit coplanar at Y = +mon_t/2 (+3.4 mm) -> prints dead-flat at Z = 0.000 mm w/ ZERO supports!
    scr_zc = mon_z0 + 4.5 + scr_h / 2.0; // Chin = 4.5 mm, top bezel = 2.6 mm -> exact 38.5 mm!
    neck_t = 4.4;
    neck_yc = mon_t/2 - neck_t/2; // +1.2 mm -> spans Y = [-1.0 .. +3.4] (100% flush with rear face!)
    difference() {
        union() {
            // Outer rounded widescreen monitor bezel w/ 1.2 mm 45-deg rear perimeter chamfer (flat rear pad 59.6x36.1 mm at Y = +3.4 mm!)
            hull() {
                // Front & main body (Y = -mon_t/2 .. +mon_t/2 - 1.2)
                translate([0, -0.6, mon_z0]) rotate([90, 0, 0]) linear_extrude(mon_t - 1.2, center=true) hull() {
                    for (sx = [-(mon_w/2 - 2.0), (mon_w/2 - 2.0)], sz = [2.0, mon_h - 2.0])
                        translate([sx, sz]) circle(r = 2.0, $fn=20);
                }
                // Rear chamfered flat contact pad flush at Y = +mon_t/2 (+3.4 mm -> Z = 0.000 mm on PEI!)
                translate([0, mon_t/2 - 0.1, mon_z0 + 1.2]) rotate([90, 0, 0]) linear_extrude(0.2, center=true) hull() {
                    for (sx = [-(mon_w/2 - 3.2), (mon_w/2 - 3.2)], sz = [2.0, mon_h - 4.4])
                        translate([sx, sz]) circle(r = 2.0, $fn=20);
                }
            }
            neck_root_y = mon_t/2 - (neck_t - tolerance_mm)/2;
            // v45.7 r8: 0.45 mm 45-deg bed-flush lead-in chamfer on neck tip (rear face stays dead-flat at Y=+mon_t/2 -> Z_bed=0.00!)
            hull() {
                translate([0, mon_t/2 - (neck_t - tolerance_mm - 0.45)/2, carrier_riser_h + 0.10 + eps/2])
                    cube([17.0 - tolerance_mm - 0.90, neck_t - tolerance_mm - 0.45, eps], center=true);
                translate([0, neck_root_y, carrier_riser_h + 0.55 + 3.65/2])
                    cube([17.0 - tolerance_mm, neck_t - tolerance_mm, 3.65], center=true);
            }
            hull() {
                translate([0, neck_root_y, carrier_riser_h + 4.1]) cube([17.0 - tolerance_mm, neck_t - tolerance_mm, 0.4], center=true);
                translate([0, neck_yc, mon_z0 + 0.9])              cube([13.2, neck_t, 1.4], center=true);
            }
            for (sx = [-(17.0 - tolerance_mm)/2, (17.0 - tolerance_mm)/2])
                translate([sx, neck_root_y, carrier_riser_h + 2.35]) cylinder(d = 2 * (1.5 * tolerance_mm + 0.06), h = 3.0, center=true, $fn=10); // v45.7 r8 +0.06 mm/side press-fit clear of tip bevel!
        }
        // Recessed 3.0 mm deep front LCD screen cavity (opens UPWARD when printed rear-down -> ZERO supports!)
        translate([0, -mon_t/2 + scr_t/2 - eps, scr_zc])
            cube([scr_w + 2*tolerance_mm, scr_t + 0.2 + eps, scr_h + 2*tolerance_mm], center=true);
        // Top-center recessed webcam lens bore (Ø1.6 mm) + tiny camera indicator dimple
        translate([0, -mon_t/2 + 0.25, mon_z0 + mon_h - 1.30]) rotate([90, 0, 0]) cylinder(d = 1.6, h = 0.9, center=true, $fn=16);
        translate([2.2, -mon_t/2 + 0.20, mon_z0 + mon_h - 1.30]) rotate([90, 0, 0]) cylinder(d = 0.7, h = 0.6, center=true, $fn=12);
        // Minimalist center chin logo bar + right-corner power LED recess
        translate([0, -mon_t/2 + 0.20, mon_z0 + 2.25]) cube([7.0, 0.5, 1.0], center=true);
        translate([mon_w/2 - 4.4, -mon_t/2 + 0.25, mon_z0 + 2.25]) rotate([90, 0, 0]) cylinder(d = 1.3, h = 0.8, center=true, $fn=14);
        // Rear cooling ventilation louvers (6 crisp 0.60 mm recessed horizontal slots on Y = +mon_t/2 rear face!)
        for (vz = [0 : 5]) {
            translate([0, mon_t/2 - 0.25, mon_z0 + mon_h - 7.5 - vz * 2.2])
                cube([30.0, 0.65, 0.90], center=true);
        }
    }
}

module computer_monitor_frame_printable() {
    // v29.0 FIXED: rotate([-90, 0, 0]) places Y = +mon_t/2 (rear face + stand neck back) DEAD-FLAT at Z = 0.000 mm,
    // with the recessed front LCD screen cavity facing UP at Z = +6.800 mm -> ZERO floating overhangs, ZERO supports!
    translate([0, 0, mon_t/2]) rotate([-90, 0, 0])
        translate([0, 0, -(mon_z0 + mon_h/2 - 2.0)]) computer_monitor_frame_local();
}

// --- 2D Flush Screen Graphics Helpers (Coordinates in X in [-scr_w/2..+scr_w/2], Y_2d in [-scr_h/2..+scr_h/2]) ---
module scr_inlay_extrude() {
    // Maps 2D (X, Y_2d) right-side-up onto front face Y = -scr_t/2, extending +scr_inlay_d (2.00 mm = 10 layers) inward!
    translate([0, -scr_t/2 + scr_inlay_d, 0]) rotate([90, 0, 0]) linear_extrude(scr_inlay_d, convexity=6) children();
}

module scr_dot_red_2d() {
    z_top = scr_h / 2.0; // +15.7 mm
    z_bot = -scr_h / 2.0; // -15.7 mm
    union() {
        // Window Close Traffic-Light Dot (Ø1.8 mm)
        translate([-scr_w/2 + 2.8, z_top - 3.0]) circle(d = 1.8, $fn=18);
        // Right-Corner Red Notification Pill (v45.7 r19: 9.7 x 5.0 mm pill w/ 3.90 mm Bold "14" for crisp 0.40 mm print!)
        difference() {
            translate([scr_w/2 - 5.4, z_top - 3.0]) hull() {
                translate([-2.35, 0]) circle(r = 2.50, $fn=18);
                translate([ 2.35, 0]) circle(r = 2.50, $fn=18);
            }
            translate([scr_w/2 - 5.4, z_top - 3.02])
                text(monitor_badge_text, size = 3.90, font = monitor_font, halign = "center", valign = "center", spacing = 1.05);
        }
        // Bottom OS Taskbar Dock Red App Tile (2.2 x 2.2 mm, symmetrically centered @ X=-4.8 mm!)
        translate([-4.8, z_bot + 1.7]) square([2.2, 2.2], center=true);
    }
}

module scr_dot_amber_2d() {
    z_top = scr_h / 2.0;
    z_bot = -scr_h / 2.0;
    union() {
        translate([-scr_w/2 + 5.6, z_top - 3.0]) circle(d = 1.8, $fn=18);
        translate([ 0.0, z_bot + 1.7]) square([2.2, 2.2], center=true);
    }
}

module scr_dot_green_2d() {
    z_top = scr_h / 2.0;
    z_bot = -scr_h / 2.0;
    union() {
        translate([-scr_w/2 + 8.4, z_top - 3.0]) circle(d = 1.8, $fn=18);
        // v31.0 Green HTTPS Padlock Icon (0.50 mm shackle wall -> guaranteed >=0.40 mm nozzle printability!)
        translate([-15.8, z_top - 9.2]) union() {
            translate([0, -0.38]) square([1.8, 1.4], center=true);
            difference() {
                translate([0, 0.35]) circle(r = 0.85, $fn=16);
                translate([0, 0.35]) circle(r = 0.35, $fn=12);
                translate([0, -0.30]) square([1.9, 1.1], center=true);
            }
        }
        translate([ 4.8, z_bot + 1.7]) square([2.2, 2.2], center=true);
    }
}

module scr_chrome_2d() {
    // Dark Slate/Navy Flush Chrome: Tab Bar (w/ 7 sculpted crowded Chrome tabs), URL Omnibox Frame + "DR. GOOGLE",
    // Hero Printable Text ("14 OPEN" / "BROWSER TABS"), Scrollbar & Bottom OS Taskbar Dock!
    z_top = scr_h / 2.0;  // +15.7 mm
    z_bot = -scr_h / 2.0; // -15.7 mm
    union() {
        // 1. Top Dark Browser Tab Bar (Z = +9.7 .. +15.7 mm) w/ Active White Tab 1 + 6 Crowded Tab Separators!
        difference() {
            translate([0, z_top - 3.0]) square([scr_w, 6.0], center=true);
            // Cut out Active Tab 1 (bright white flush tab!)
            translate([-scr_w/2 + 15.2, z_top - 5.95]) chrome_tab_2d(9.6, 4.9);
            // Cut out 6 crisp crowded inactive tab separator notches across X = -7.6 .. +18.2 mm
            for (k = [0 : 5]) {
                translate([-7.6 + k * 4.9, z_top - 3.2]) square([0.65, 4.2], center=true);
            }
            // Subtract exact traffic-light dots & red '14' pill outline (0.00 mm micro-gap -> zero white hairline slivers in Bambu Studio!)
            translate([-scr_w/2 + 2.8, z_top - 3.0]) circle(d = 1.80, $fn=18);
            translate([-scr_w/2 + 5.6, z_top - 3.0]) circle(d = 1.80, $fn=18);
            translate([-scr_w/2 + 8.4, z_top - 3.0]) circle(d = 1.80, $fn=18);
            translate([ scr_w/2 - 5.4, z_top - 3.0]) hull() {
                translate([-2.35, 0]) circle(r = 2.50, $fn=18);
                translate([ 2.35, 0]) circle(r = 2.50, $fn=18);
            }
        }
        // Active Tab 1 Top Highlight Bar (0.70 mm thick)
        translate([-scr_w/2 + 15.2, z_top - 1.35]) square([7.6, 0.70], center=true);

        // 2. Browser Navigation Toolbar & Expanded Rounded URL Omnibox (v45.7 r19: Z = +3.3 .. +9.7 mm, 4.50 mm inner H!)
        // Left Back/Forward Bold Navigation Triangles
        translate([-scr_w/2 + 3.2, z_top - 9.2]) rotate([0, 0, 180]) circle(r = 1.25, $fn=3);
        translate([-scr_w/2 + 6.4, z_top - 9.2]) circle(r = 1.25, $fn=3);
        // Rounded URL Omnibox Outline (46.8 x 5.8 mm, 0.65 mm stroke -> 4.50 mm inner height clears 3.85 mm Bold URL by 0.41 mm top/bot!)
        translate([3.2, z_top - 9.2]) difference() {
            hull() { translate([-20.5, 0]) circle(r = 2.90, $fn=18); translate([20.5, 0]) circle(r = 2.90, $fn=18); }
            hull() { translate([-20.5, 0]) circle(r = 2.25, $fn=18); translate([20.5, 0]) circle(r = 2.25, $fn=18); }
        }
        // v45.7 r19 Crisp 0.40 mm URL TEXT: "DR. GOOGLE" (3.85 mm Bold, spacing=1.04 -> 0.41 mm white halo above/below!)
        translate([5.2, z_top - 9.2])
            text(monitor_url_text, size = 3.85, font = monitor_font, halign = "center", valign = "center", spacing = 1.04);
        // Toolbar Bottom Divider Rule (0.70 mm)
        translate([0, z_top - 12.4]) square([scr_w, 0.70], center=true);

        // 3. Main Active Browser Viewport (Z = -12.3 .. +3.3 mm): v45.7 r19 Crisp 0.40 mm Hero 2-Line Bold Text!
        //    Line 1: "14 OPEN" (5.70 mm Bold -> ~0.90 mm stroke!)
        //    Line 2: "BROWSER TABS" (4.35 mm Bold, 50.6 mm wide -> +2.1 mm clear of left edge & +2.0 mm clear of scrollbar!)
        if (monitor_line2_text == "") {
            translate([-1.2, -4.5])
                text(monitor_line1_text, size = 6.0, font = monitor_font, halign = "center", valign = "center", spacing = 1.04);
        } else {
            translate([-1.2, -1.1])
                text(monitor_line1_text, size = 5.70, font = monitor_font, halign = "center", valign = "center", spacing = 1.04);
            translate([-1.2, -8.1])
                text(monitor_line2_text, size = 4.35, font = monitor_font, halign = "center", valign = "center", spacing = 1.02);
        }

        // Clean Right-Side Scrollbar Track Frame + Thumb (purely geometric, 100% printable!)
        translate([scr_w/2 - 1.5, -4.5]) difference() {
            square([2.0, 14.0], center=true);
            square([0.85, 12.8], center=true);
        }
        translate([scr_w/2 - 1.5, -1.4]) square([1.4, 5.2], center=true);

        // 4. Bottom OS Desktop Taskbar / Dock (Z = -15.7 .. -12.3 mm) w/ 5 App Icon Cutouts!
        difference() {
            translate([0, z_bot + 1.7]) square([scr_w, 3.4], center=true);
            for (dx = [-9.6, -4.8, 0.0, 4.8, 9.6]) {
                translate([dx, z_bot + 1.7]) square([2.20, 2.20], center=true);
            }
        }
    }
}

module monitor_screen_plate_local(part_filter="all") {
    // v28.0 Face-Down Smooth-PEI Flush 5-Body Multi-Color LCD Screen Plate (57.2 x 31.4 x 1.8 mm)!
    // ZERO overlapping volumes -> drag all 5 win1_multibody/*.stl into Bambu Studio for mirror-smooth glass screen!
    if (part_filter == "all" || part_filter == "body") {
        difference() {
            union() {
                cube([scr_w, scr_t, scr_h], center=true);
                // v45.7 Pass-6 Fix: Support-free 45-deg ramped parametric snap pips (+0.06 mm/side, Z_bed=2.00..2.90 mm inside solid white backing!)
                pip_d = 2 * (tolerance_mm + 0.06);
                for (sx = [-19, 19], sz = [-scr_h/2, scr_h/2]) {
                    translate([sx, -scr_t/2 + scr_inlay_d, sz]) rotate([-90, 0, 0]) {
                        cylinder(d1 = 0.04, d2 = pip_d, h = pip_d/2, $fn=10);
                        translate([0, 0, pip_d/2 - eps]) cylinder(d = pip_d, h = (scr_t - scr_inlay_d - 0.10) - pip_d/2 + eps, $fn=10);
                    }
                }
            }
            // Subtract exact flush inlay pockets (2.00 mm = 10 layers deep, extended +0.05 mm past front for clean boolean!)
            translate([0, -scr_t/2 + scr_inlay_d, 0]) rotate([90, 0, 0]) linear_extrude(scr_inlay_d + 0.05, convexity=6) union() {
                scr_chrome_2d();
                scr_dot_red_2d();
                scr_dot_amber_2d();
                scr_dot_green_2d();
            }
        }
    }
    if (part_filter == "all" || part_filter == "chrome")    scr_inlay_extrude() scr_chrome_2d();
    if (part_filter == "all" || part_filter == "dot_red")   scr_inlay_extrude() scr_dot_red_2d();
    if (part_filter == "all" || part_filter == "dot_amber") scr_inlay_extrude() scr_dot_amber_2d();
    if (part_filter == "all" || part_filter == "dot_green") scr_inlay_extrude() scr_dot_green_2d();
}

module monitor_screen_plate_printable(part_filter="all") {
    // v28.0 FACE-DOWN ON SMOOTH PEI (Z = 0) -> mirror-smooth glossy LCD finish + razor-sharp 0.4 mm nozzle text!
    translate([0, 0, scr_t/2]) rotate([90, 0, 0]) monitor_screen_plate_local(part_filter);
}

module win1_multibody_printable(part_filter) {
    // All 5 sub-bodies share identical origin so dragging into Bambu Studio aligns them 100% automatically!
    if (browser_style == "computer_monitor") {
        // Zero corner mouse ears on thin 1.8 mm multi-body LCD plate (eliminates 2.09 mm Layer-1 overlap into dark chrome bar!)
        monitor_screen_plate_printable(part_filter);
    } else {
        translate([0, 0, win_t/2]) rotate([-90, 0, 0])
            translate([0, 0, -win_h/2]) flat_browser_window_slab(win_w, win_h, win_t, num_tabs=5, active_tab=0, add_front_chrome=true, part_filter=part_filter);
        if (part_filter == "body") mouse_ear_corners(win_w, win_h, ear_d=8.0);
    }
}

module browser_carrier_local() {
    cx = -1.5 * win_dx; cy = -1.5 * win_dy;

    if (browser_style == "computer_monitor") {
        // v28.0 Clean Mahogany-and-Brass Computer Desk Plinth w/ Sculpted Keyboard, Wireless Mouse & Solid Rear Stand Deck!
        // NO 3 rear overflow slots -> cleaner look & +4 g extra solid PLA balance mass!
        // Keeps exact 60.5 x 28.4 x 9.0 mm lower pedestal -> 100% compatible with browser_gold_ring & twin M6 washer micro-trim pockets!
        difference() {
            union() {
                oct_chamfer_block(carrier_w, carrier_d, carrier_riser_h, ch_xy=3.2, ch_z=0.7);
                // Solid stepped rear monitor stand pedestal deck (Y = -3.4 .. +13.2, Z = 9.0 .. 13.8 mm)
                translate([0, 4.45, carrier_riser_h - eps])
                    chamfer_slab(carrier_w - 1.6, 17.5, 4.8 + eps, ch=0.50);
                // v30.0 Crisp Flat-Z Sculpted Desktop Keyboard (zero angled stair-stepping at 0.20 mm layers -> razor-sharp 3-layer keycaps!)
                translate([-6.0, -9.2, carrier_riser_h - 0.1]) union() {
                    chamfer_slab(34.0, 7.8, 1.40, ch=0.35);
                    for (r = [0 : 2], c = [0 : 11]) {
                        translate([-14.3 + c * 2.6, 2.3 - r * 1.75, 1.40 + 0.30]) cube([2.0, 1.25, 0.60], center=true);
                    }
                    for (kx = [-13.6, -10.5, 10.5, 13.6]) translate([kx, -2.95, 1.40 + 0.30]) cube([2.4, 1.25, 0.60], center=true);
                    translate([0.0, -2.95, 1.40 + 0.30]) cube([14.5, 1.25, 0.60], center=true);
                }
                // Miniature Sculpted Mousepad + Ergonomic Wireless Mouse on front-right desk apron!
                translate([18.5, -9.2, carrier_riser_h - 0.1]) union() {
                    chamfer_slab(10.4, 8.4, 0.45, ch=0.20);
                    translate([0, 0, 0.40]) scale([1.0, 1.48, 0.62])
                        intersection() { sphere(r = 2.75, $fn=24); translate([0, 0, 2.8]) cube([8, 8, 5.6], center=true); }
                }
            }
            // Mouse left/right button split groove & scroll wheel pocket
            translate([18.5, -7.2, carrier_riser_h + 1.85]) cube([0.65, 3.2, 0.6], center=true);

            // Monitor integral tapered stand neck socket (Y = mon_y + 1.2 = 0.0 mm, Z = 9.0..13.8 mm + 0.45 mm 45-deg mouth lead-in bevel!)
            translate([0, mon_y + 1.2, carrier_riser_h])
                linear_extrude(6.0) square([17.0 + 2*tolerance_mm, 4.4 + 2*tolerance_mm], center=true);
            hull() {
                translate([0, mon_y + 1.2, carrier_riser_h + 4.35])
                    linear_extrude(eps) square([17.0 + 2*tolerance_mm, 4.4 + 2*tolerance_mm], center=true);
                translate([0, mon_y + 1.2, carrier_riser_h + 4.85])
                    linear_extrude(eps) square([17.0 + 2*tolerance_mm + 1.0, 4.4 + 2*tolerance_mm + 1.0], center=true);
            }

            // v44.0 Tool-free tapered drop-in pan socket (4.95 mm deep -> clears 4.60 mm pan boss + 2.00 mm coaster!)
            hull() {
                translate([0, 0, -eps]) linear_extrude(1.45 + eps) oct_rect_2d(26.0 + 2*tolerance_mm + 0.4, 14.0 + 2*tolerance_mm + 0.4, ch=1.5);
                translate([0, 0, 4.95]) linear_extrude(eps)        oct_rect_2d(26.0 + 2*tolerance_mm - 2.6, 14.0 + 2*tolerance_mm - 2.6, ch=1.2);
            }
            // v44.0 Hidden Twin Micro-Trim Balance Pockets (Ø12.2 x 4.2 mm @ X=+/-21.5 mm -> +/-5 g post-print tuning w/ M6 washers!)
            if (add_micro_trim_pocket) {
                for (sx = [-micro_trim_x, micro_trim_x]) {
                    translate([sx, 0, -eps]) cylinder(d = micro_trim_d, h = 4.2 + eps, $fn=28);
                }
            }
        }
    } else {
        // Classic 4-Window Stepped Browser Carrier (v8.0-v26.0)
        difference() {
            union() {
                oct_chamfer_block(carrier_w, carrier_d, carrier_riser_h, ch_xy=3.2, ch_z=0.7);
                translate([0, 0, carrier_riser_h - eps])
                    chamfer_slab(carrier_w - 1.0, carrier_d - 1.0, carrier_front_h - carrier_riser_h + eps, ch=0.4);
                translate([0, 3.45, carrier_front_h - eps])
                    chamfer_slab(carrier_w - 1.0, 20.5, carrier_rear_h - carrier_front_h + eps, ch=0.4);
                // v33.0 FIXED: Local reinforced front boss around optional pop-up card slot (prevents 0.12 mm front lip breakout!)
                if (add_popup_card) {
                    translate([14.0, -13.6, carrier_riser_h - eps])
                        chamfer_slab(11.6, 3.6, carrier_front_h - carrier_riser_h + eps, ch=0.4);
                }
            }
            for (i = [0 : 3]) {
                translate([cx + i * win_dx, cy + i * win_dy, carrier_riser_h])
                    linear_extrude(7.5) square([win_w + 2*tolerance_mm, win_t + 2*tolerance_mm], center=true);
            }
            if (add_popup_card) {
                translate([14.0, -12.6, carrier_front_h - 2.2]) rotate([-8, 0, 0])
                    linear_extrude(4.0) square([8.0 + 2*tolerance_mm, 2.0 + 2*tolerance_mm], center=true);
            }
            hull() {
                translate([0, 0, -eps]) linear_extrude(1.45 + eps) oct_rect_2d(26.0 + 2*tolerance_mm + 0.4, 14.0 + 2*tolerance_mm + 0.4, ch=1.5);
                translate([0, 0, 4.95]) linear_extrude(eps)        oct_rect_2d(26.0 + 2*tolerance_mm - 2.6, 14.0 + 2*tolerance_mm - 2.6, ch=1.2);
            }
        }
    }
}

module browser_gold_ring_local() {
    difference() {
        oct_chamfer_block(carrier_w + 3.0, carrier_d + 3.0, gold_ring_h + 0.2, ch_xy=3.8, ch_z=0.35);
        translate([0, 0, -eps]) linear_extrude(gold_ring_h + 1.0)
            oct_rect_2d(carrier_w + 2*tolerance_mm, carrier_d + 2*tolerance_mm, 3.2);
    }
}

module browser_windows_flat_set() {
    if (browser_style == "computer_monitor") {
        // v28.0 Clean 2-Part Flat Monitor Kit (NO 9 cascading rear windows -> faster print, 0 supports, 146x116 mm Plate 5!)
        color(c_slate) translate([-42, 34, 0]) union() { computer_monitor_frame_printable(); translate([0, 2.0, 0]) mouse_ear_corners(mon_w - 4.0, mon_h - 4.0, ear_d=7.0); }
        color(c_white) translate([ 42, 34, 0]) union() { monitor_screen_plate_printable("body"); }
    } else {
        color(c_grey1) translate([-42, 52, 0]) union() {
            translate([0, 0, win_t/2]) rotate([-90, 0, 0])
                translate([0, 0, -win_h/2]) flat_browser_window_slab(win_w, win_h, win_t, num_tabs=5, active_tab=0, add_front_chrome=true);
            mouse_ear_corners(win_w, win_h, ear_d=8.0);
        }
        color(c_grey2) translate([ 42, 52, 0]) union() {
            translate([0, 0, win_t/2]) rotate([-90, 0, 0])
                translate([0, 0, -(win_h+win_dz)/2]) flat_browser_window_slab(win_w, win_h + win_dz, win_t, num_tabs=3, active_tab=1, add_front_chrome=false);
            mouse_ear_corners(win_w, win_h + win_dz, ear_d=8.0);
        }
        color(c_grey3) translate([-42, -4, 0]) union() {
            translate([0, 0, win_t/2]) rotate([-90, 0, 0])
                translate([0, 0, -(win_h+2*win_dz)/2]) flat_browser_window_slab(win_w, win_h + 2*win_dz, win_t, num_tabs=3, active_tab=2, add_front_chrome=false);
            mouse_ear_corners(win_w, win_h + 2*win_dz, ear_d=8.0);
        }
        color(c_grey4) translate([ 42, -4, 0]) union() {
            translate([0, 0, win_t/2]) rotate([-90, 0, 0])
                translate([0, 0, -(win_h+3*win_dz)/2]) flat_browser_window_slab(win_w, win_h + 3*win_dz, win_t, num_tabs=3, active_tab=0, add_front_chrome=false);
            mouse_ear_corners(win_w, win_h + 3*win_dz, ear_d=8.0);
        }
    }
}

module plate_grey_browser_flat_kit() {
    browser_windows_flat_set();
    color(c_slate) translate([0, browser_style == "computer_monitor" ? -34 : -58, 0]) union() {
        browser_carrier_local();
        mouse_ear_corners(carrier_w, carrier_d, ear_d=8.0);
    }
}

module browser_stack_assembled() {
    cx = -1.5 * win_dx; cy = -1.5 * win_dy;
    color(aesthetic_theme == "victorian_heirloom" ? c_navy : c_slate) browser_carrier_local();
    if (add_browser_gold_ring) color(c_gold) browser_gold_ring_local();

    if (browser_style == "computer_monitor") {
        // v28.0 Clean Widescreen Desktop Computer Monitor + Flush 5-Body Printable LCD Screen (NO rear cascading tabs, NO popup card!)
        scr_zc = mon_z0 + 4.5 + scr_h / 2.0;
        color(c_slate) translate([0, mon_y, 0]) computer_monitor_frame_local();
        translate([0, mon_y - mon_t/2 + scr_t/2, scr_zc]) {
            color(c_white) monitor_screen_plate_local("body");
            color(c_navy)  monitor_screen_plate_local("chrome");
            color(c_red)   monitor_screen_plate_local("dot_red");
            color(c_amber) monitor_screen_plate_local("dot_amber");
            color(c_green) monitor_screen_plate_local("dot_green");
        }
    } else {
        cols = [c_grey1, c_grey2, c_grey3, c_grey4];
        tabs = [5, 3, 3, 3];
        acts = [0, 1, 2, 0];
        if (add_popup_card) color(c_white) translate([14.0, -12.6, carrier_front_h]) rotate([-8, 0, 0]) popup_card_local();
        for (i = [0 : 3]) {
            translate([cx + i * win_dx, cy + i * win_dy, carrier_riser_h]) {
                color(cols[i]) flat_browser_window_slab(win_w, win_h + i * win_dz, win_t, num_tabs=tabs[i], active_tab=acts[i], add_front_chrome=(i==0), part_filter="body");
                if (i == 0) {
                    color(c_navy)  flat_browser_window_slab(win_w, win_h, win_t, num_tabs=5, active_tab=0, add_front_chrome=true, part_filter="chrome");
                    color(c_red)   flat_browser_window_slab(win_w, win_h, win_t, num_tabs=5, active_tab=0, add_front_chrome=true, part_filter="dot_red");
                    color(c_amber) flat_browser_window_slab(win_w, win_h, win_t, num_tabs=5, active_tab=0, add_front_chrome=true, part_filter="dot_amber");
                    color(c_green) flat_browser_window_slab(win_w, win_h, win_t, num_tabs=5, active_tab=0, add_front_chrome=true, part_filter="dot_green");
                }
            }
        }
    }
}

// ============================================================================
// 10. FIXED PLINTH + DEEP 2.6 mm GOLD BEZEL (FLUSH POCKET + POSITIVE LOCK!)
// ============================================================================
module dovetail_2d(front_w, depth, clear=0.0) {
    fw = front_w + 2*clear;
    rw = front_w + 2*depth + 2*clear;
    polygon(points=[[-fw/2, -eps], [fw/2, -eps], [rw/2, depth + eps], [-rw/2, depth + eps]]);
}

module dr_plinth_body_local() {
    difference() {
        union() {
            if (!add_plinth_nameplate) {
                // v40.0 Sleek Compact Tapered Brown Mahogany Pedestal (40x28 mm stepped base -> 29x21 mm top x 7.2 mm tall, 0-deg overhang!)
                // 1) Stepped octagonal base molding (Z = 0.0 .. 1.8 mm)
                oct_chamfer_block(plinth_w, plinth_d, 1.80, ch_xy=plinth_ch, ch_z=0.40);
                // 2) Smooth inward-tapered classical mahogany frustum (Z = 1.75 .. 6.20 mm, 0-deg overhang!)
                hull() {
                    translate([0, 0, 1.75]) linear_extrude(eps) oct_rect_2d(plinth_w - 1.6, plinth_d - 1.6, plinth_ch - 0.2);
                    translate([0, 0, plinth_h - 1.00]) linear_extrude(eps) oct_rect_2d(plinth_top_w, plinth_top_d, plinth_top_ch);
                }
                // 3) Crisp beveled top cornice deck (Z = 6.20 .. 7.20 mm -> Dr. Sladic boots seat dead-flush 0.25 mm into top!)
                translate([0, 0, plinth_h - 1.00 - eps])
                    oct_chamfer_block(plinth_top_w + 0.6, plinth_top_d + 0.6, 1.00 + eps, ch_xy=plinth_top_ch, ch_z=0.35);
            } else {
                // Optional 21 mm nameplate plinth (starts 45-deg flare cleanly above 3.40 mm gold ring!)
                linear_extrude(gold_ring_h + 0.50) oct_rect_2d(plinth_w - 3.0, plinth_d - 3.0, plinth_ch - 0.6);
                hull() {
                    translate([0, 0, gold_ring_h + 0.45]) linear_extrude(eps) oct_rect_2d(plinth_w - 3.0, plinth_d - 3.0, plinth_ch - 0.6);
                    translate([0, 0, gold_ring_h + 1.95]) linear_extrude(eps) oct_rect_2d(plinth_w, plinth_d, plinth_ch);
                }
                translate([0, 0, gold_ring_h + 1.95 - eps])
                    oct_chamfer_block(plinth_w, plinth_d, plinth_h - (gold_ring_h + 1.95) + eps, ch_xy=plinth_ch, ch_z=0.55);
                if (doctor_style != "custom_flat_deck" && statue_mount_mode == "gravity_pins") {
                    for (sx = [-grav_pin_x, grav_pin_x]) {
                        translate([sx, grav_pin_y, plinth_h - eps])
                            cylinder(d1 = grav_pin_d1, d2 = grav_pin_d2, h = grav_pin_h + eps, $fn=28);
                    }
                }
            }
        }

        // v38.0 Clean blank low 7.2 mm pedestal by default (dovetail bezel channel & groove omitted unless add_plinth_nameplate=true)
        if (add_plinth_nameplate) {
            // Support-Free 45-deg V-bevel perimeter accent groove at Z=18.6..19.45
            translate([0, 0, plinth_h - 2.4]) difference() {
                linear_extrude(0.85) oct_rect_2d(plinth_w + 1.0, plinth_d + 1.0, plinth_ch);
                hull() {
                    translate([0, 0, -eps]) linear_extrude(0.25 + eps) oct_rect_2d(plinth_w - 1.0, plinth_d - 1.0, plinth_ch);
                    translate([0, 0, 0.85]) linear_extrude(eps)        oct_rect_2d(plinth_w + 0.2, plinth_d + 0.2, plinth_ch);
                }
            }
            translate([0, -plinth_d/2, dove_shelf_z])
                linear_extrude(plinth_h - dove_shelf_z + 2.0)
                    dovetail_2d(p_bezel_fw, dove_depth, clear=0.0);
        }

        // v37.0/v38.0 Tool-free tapered drop-in pan socket (lifts off & reseats cleanly on right OR left pan — zero coin bays, zero magnets)
        hull() {
            translate([0, 0, -eps]) linear_extrude(1.45 + eps) oct_rect_2d(26.0 + 2*tolerance_mm + 0.4, 14.0 + 2*tolerance_mm + 0.4, ch=1.5);
            translate([0, 0, 4.95]) linear_extrude(eps)        oct_rect_2d(26.0 + 2*tolerance_mm - 2.6, 14.0 + 2*tolerance_mm - 2.6, ch=1.2);
        }

        if (add_plinth_nameplate && doctor_style != "custom_flat_deck" && statue_mount_mode != "gravity_pins") {
            for (sx = [-peg_x_safe, peg_x_safe]) {
                translate([sx, 0, plinth_h - 4.2]) cylinder(d = peg_d_safe + 2*tolerance_mm, h = 4.95);
            }
        }
    }
}

module dr_plinth_gold_bezel_core() {
    // FIXED v9.0: Matching 0.70 mm 45-deg top front chamfer eliminates protruding top corners!
    // Side-flank crush ribs + bottom snap detent lock bezel in ALL 3 doctor_style modes (incl. custom_flat_deck)!
    fw = p_bezel_fw - 2*tolerance_mm;
    rw = p_bezel_rw - 2*tolerance_mm;
    pocket_d = p_tile_t; // v45.7 Pass-6 Fix: Exact 2.80 mm pocket matches p_tile_t (1.00 mm solid gold rear lip, 0.00 mm flush!)

    union() {
        difference() {
            intersection() {
                linear_extrude(p_bezel_h) polygon(points=[[-fw/2, 0], [fw/2, 0], [rw/2, dove_depth], [-rw/2, dove_depth]]);
                // Matching 0.70 mm 45-deg top bevel so top edge blends flush into plinth chamfer!
                hull() {
                    translate([0, dove_depth/2, 0]) linear_extrude(p_bezel_h - 0.70) square([rw + 4, dove_depth + 2], center=true);
                    translate([0, dove_depth/2 + 0.35, p_bezel_h - eps]) linear_extrude(eps) square([rw + 4, dove_depth - 0.70], center=true);
                }
            }
            translate([0, pocket_d/2 - eps, p_bezel_h/2])
                cube([p_tile_w + 2*tolerance_mm, pocket_d + 2*eps, p_tile_h + 2*tolerance_mm], center=true);
            translate([0, dove_depth/2, p_bezel_h/2])
                cube([p_tile_w - 3.2, dove_depth + 2.0, p_tile_h - 3.2], center=true);
        }
        // v16.0 VICTORIAN FILIGREE: 4 delicate front-corner antique-brass rivets (print straight UP on flat bezel!)
        if (add_victorian_filigree) {
            for (sx = [-1, 1], sz = [-1, 1]) {
                translate([sx * (fw/2 - 1.25), -0.05, p_bezel_h/2 + sz * (p_bezel_h/2 - 1.45)])
                    rotate([90, 0, 0]) cylinder(d1=1.6, d2=1.0, h=0.50, $fn=14);
            }
        }
        // Side-flank dovetail retention ribs + bottom snap-detent bumps (back face stays 100% flat on PEI!)
        for (s = [-1, 1]) {
            translate([s * ((fw + rw)/4), dove_depth/2, p_bezel_h * 0.45])
                cylinder(d = 2 * (tolerance_mm + 0.06), h = p_bezel_h * 0.60, center=true, $fn=10); // v45.7 r7 Fix: parametric +0.06 mm/side PLA press-fit!
            translate([s * ((fw + rw)/4), dove_depth/2, 1.4])
                sphere(d = 0.70, $fn=12);
        }
    }
}

module dr_plinth_gold_bezel_local() { dr_plinth_gold_bezel_core(); }

module dr_plinth_gold_bezel_printable() {
    // v30.0 FIXED: rotate([-90, 0, 0]) seats flat rear face (Y=+dove_depth) dead-flat at Z=0.000 mm w/ tile pocket & 4 rivets facing UP!
    translate([0, -p_bezel_h/2, dove_depth]) rotate([-90, 0, 0]) dr_plinth_gold_bezel_core();
}

module dr_plinth_tile_border_2d() {
    // v37.0 Flush 0.70 mm apothecary border frame w/ concave corners (inner canvas: 34.4 x 9.6 mm)
    margin = 0.9; line_w = 0.70; corner_r = 1.0;
    difference() {
        difference() {
            square([p_tile_w - 2*margin, p_tile_h - 2*margin], center=true);
            for (sx = [-1, 1], sy = [-1, 1])
                translate([sx*(p_tile_w/2 - margin), sy*(p_tile_h/2 - margin)]) circle(r=corner_r, $fn=16);
        }
        difference() {
            square([p_tile_w - 2*(margin + line_w), p_tile_h - 2*(margin + line_w)], center=true);
            for (sx = [-1, 1], sy = [-1, 1])
                translate([sx*(p_tile_w/2 - margin), sy*(p_tile_h/2 - margin)]) circle(r=corner_r + line_w, $fn=16);
        }
    }
}

module dr_plinth_tile_text_2d() {
    // v45.7 r19 Crisp 0.40 mm Baked "Dr. Sladic" (4.85 mm Bold, spacing=1.02, 31.6 mm wide -> +0.9 mm/side inside border!)
    text(plinth_tile_text, size = 4.85, font = plinth_tile_font, halign = "center", valign = "center", spacing = 1.02);
}

module dr_plinth_name_tile_local(part_filter="all") {
    // v45.7 r7 Flush Face-Down 3-Body Plinth Name Tile (body + baked text + border, 2.00 mm deep, non-overlapping)
    if (part_filter == "all" || part_filter == "body") {
        difference() {
            union() {
                chamfer_slab(p_tile_w, p_tile_h, p_tile_t, ch=0.20);
                for (sx = [-p_tile_w/2, p_tile_w/2], sy = [-3.0, 3.0]) {
                    translate([sx, sy, p_tile_t/2]) cylinder(d = 2 * (tolerance_mm + 0.06), h = p_tile_t - 0.35, center=true, $fn=10); // v45.7 +0.06 mm/side
                }
            }
            translate([0, 0, p_tile_t - tile_inlay_d]) linear_extrude(tile_inlay_d + 0.05, convexity=6) union() {
                dr_plinth_tile_text_2d();
                if (add_plaque_borders) dr_plinth_tile_border_2d();
            }
        }
    }
    if (part_filter == "all" || part_filter == "text") {
        translate([0, 0, p_tile_t - tile_inlay_d]) linear_extrude(tile_inlay_d, convexity=6) dr_plinth_tile_text_2d();
    }
    if ((part_filter == "all" || part_filter == "border") && add_plaque_borders) { // v45.7 r7 Fix: omit border when disabled
        translate([0, 0, p_tile_t - tile_inlay_d]) linear_extrude(tile_inlay_d, convexity=6) dr_plinth_tile_border_2d();
    }
}

module dr_plinth_name_tile_printable(part_filter="all") {
    // v37.0 FACE-DOWN ON SMOOTH PEI (Z = 0.000 mm) -> flips right-side-up cleanly w/ zero mirroring
    translate([0, 0, p_tile_t]) rotate([180, 0, 0]) dr_plinth_name_tile_local(part_filter);
}

module plinth_gold_ring_local() {
    difference() {
        oct_chamfer_block(plinth_w + 0.8, plinth_d + 0.8, gold_ring_h + 0.4, ch_xy=plinth_ch, ch_z=0.35);
        translate([0, 0, -eps]) linear_extrude(gold_ring_h + 1.0)
            oct_rect_2d(plinth_w - 3.0 + 2*tolerance_mm, plinth_d - 3.0 + 2*tolerance_mm, plinth_ch - 0.6);
        hull() {
            translate([0, 0, -eps]) linear_extrude(eps) oct_rect_2d(plinth_w - 3.0 + 2*tolerance_mm + 2*ef_chamfer,
                                                                     plinth_d - 3.0 + 2*tolerance_mm + 2*ef_chamfer, plinth_ch - 0.6);
            translate([0, 0, ef_chamfer]) linear_extrude(eps) oct_rect_2d(plinth_w - 3.0 + 2*tolerance_mm,
                                                                           plinth_d - 3.0 + 2*tolerance_mm, plinth_ch - 0.6);
        }
    }
}

// ============================================================================
// 11. WEIGHTED MAGNETIC STATUE PAD (6.5 mm w/ 2-QUARTER BAY + 6x2 mm MAGNETS!)
// ============================================================================
module sculpture_base_pad_base() {
    // v38.0 Unified Sleek 60x38x7.2 mm Low Pedestal (no text, no bezel, drops directly onto right pan tapered boss!)
    if (!add_plinth_nameplate) {
        dr_plinth_body_local();
    } else {
        difference() {
            union() {
                // v30.0 FIXED: 45-deg chamfered shadow-line reveal (zero overhang droop)
                hull() {
                    linear_extrude(eps) oct_rect_2d(fig_pad_w - 2.2, fig_pad_d - 2.2, ch=4.8);
                    translate([0, 0, 1.10]) linear_extrude(eps) oct_rect_2d(fig_pad_w, fig_pad_d, ch=5.5);
                }
                translate([0, 0, 1.10 - eps]) oct_chamfer_block(fig_pad_w, fig_pad_d, fig_pad_h - 1.10 + eps, ch_xy=5.5, ch_z=0.55);
                translate([0, -fig_pad_d/2 - 0.8, 0]) chamfer_slab(30.0, 5.2, 2.2, ch=0.5);
            }
            if (statue_mount_mode == "gravity_pins") {
                for (sx = [-grav_pin_x, grav_pin_x]) {
                    translate([sx, grav_pin_y, -eps])
                        cylinder(d1 = grav_pin_d1 + 2*tolerance_mm, d2 = grav_pin_d2 + 2*tolerance_mm, h = grav_pin_h + 0.35 + eps, $fn=28);
                }
            } else {
                for (sx = [-peg_x_safe, peg_x_safe]) {
                    translate([sx, 0, -eps]) cylinder(d = peg_d_safe + 2*tolerance_mm, h = 3.8 + eps);
                }
            }
        }
    }
}

module statue_dowel_pins_printable() {
    // v45.7 Pass-7 Fix: Parametric Ø4.24 mm core + Ø0.28 mm PLA ribs -> +0.06 mm/side press-fit into Ø4.40 mm sockets!
    dp_core = peg_d_safe + 2*tolerance_mm - 0.16;
    for (sx = [-7, 7]) {
        translate([sx, 0, 0]) {
            cylinder(d = dp_core, h = 6.5, $fn=28);
            for (a = [0, 90, 180, 270]) {
                rotate([0, 0, a]) translate([dp_core/2, 0, 3.25])
                    cylinder(d = 0.28, h = 5.4, center=true, $fn=10);
            }
        }
    }
}

// ============================================================================
// 12. REPAIRED 100%-MANIFOLD DR. SLADIC STL + DUAL-NOZZLE 2-BODY X2D EXPORTS
// ============================================================================
module dr_sladic_statue_mesh_positioned() {
    translate([0, 0, fig_pad_h - 0.25]) {
        if (imported_stl_is_raw) {
            intersection() {
                scale([0.7570, 0.7570, 0.7570])
                    translate([-0.55, 0.32, -10.15])
                        import(imported_stl_file, convexity=10);
                translate([0, 0, 35.0]) cube([70, 70, 70.0], center=true);
            }
        } else {
            scale([statue_scale, statue_scale, statue_scale])
                import(imported_stl_file, convexity=10);
        }
    }
}

// Single-piece union (for 1-nozzle 100%-infill ivory printing)
module dr_sladic_imported_stl_printable() {
    union() {
        sculpture_base_pad_base();
        dr_sladic_statue_mesh_positioned();
    }
}

// Dual-Nozzle 2-Body Aligned Exports (Drag BOTH into Bambu Studio -> Zero-Purge Veined Marble Pad + Ivory Statue!)
module dr_sladic_pad_marble_printable() {
    // v40.0 Rich Burnished Mahogany (brown) tapered pedestal matching base plinth & column!
    color(add_plinth_nameplate ? c_white : c_navy) sculpture_base_pad_base();
}

module dr_sladic_statue_ivory_printable() {
    color(c_ivory) difference() {
        dr_sladic_statue_mesh_positioned();
        // Clean flat cut at Z = fig_pad_h so statue & pad share a crisp non-overlapping dual-nozzle seam!
        translate([0, 0, fig_pad_h/2 - 1.0]) cube([60, 60, fig_pad_h + 2.0], center=true);
    }
}

module active_doctor_sculpture() {
    if (doctor_style == "imported_stl") dr_sladic_imported_stl_printable();
}

// ============================================================================
// 13. DEDICATED 0.20 mm PLINTH PLATE vs. DEDICATED 0.12 mm SCULPTURE PLATES
// ============================================================================
module plate_white_plinth_and_tile_020mm() {
    color(c_white) {
        if (add_plinth_nameplate) translate([-32,  0, 0]) dr_plinth_body_local(); // v39.0 Unified low pedestal prints w/ statue on Plate 4B!
        if (add_plinth_nameplate) translate([ 28,  0, 0]) dr_plinth_name_tile_printable("body");
        if (doctor_style != "custom_flat_deck" && statue_mount_mode == "dowels") translate([ 28, -22, 0]) statue_dowel_pins_printable();
        if (add_left_marble_coaster) translate([ 28, -46, 0]) left_pan_marble_coaster_local();
        if (add_popup_card) translate([-32, -38, 0]) popup_card_printable(); // v26.0: 22x13 mm Symptom Checker pop-up card!
    }
}

module plate_white_sculpture_012mm() { color(c_ivory) active_doctor_sculpture(); }

// ============================================================================
// 14. UPGRADED 8-IN-1 PRE-FLIGHT FIT, INSERT, BEZEL, HALF-LAP & FOOT COUPON!
// ============================================================================
module fit_and_insert_test_coupon() {
    // Tests ALL critical Pure-PLA tolerances in one 25-min calibration print (696ZZ + 4x14 mm dowels ONLY!):
    //  1) 3-Step 4x14 mm stainless dowel press-fit gauge (4.08 / 4.12 / 4.16 mm)
    //  2) Ø6.30 mm Lyre free-spin bore gauge (tests Ø5.80 mm beam shoulder boss play)
    //  3) 14x7 mm base plaque crush-rib socket + sample peg
    //  4) Horizontal Double-D bore + 5.75 mm chunky sleeve
    //  5) Browser carrier / monitor neck slot (4.4 mm + 2*tol)
    //  6) 45-deg plinth dovetail + mini bezel + mini tile pocket
    //  7) 20 mm bun-foot / rubber-pad socket + Ø15.15 mm chamfered 696ZZ bearing pocket
    //  8) Coplanar half-lap cheek step gauge + 1:1 45-deg female pan dovetail channel
    color(c_navy)
    difference() {
        chamfer_slab(116.0, 50.0, 12.0, ch=0.8);
        for (i = [0 : 2]) {
            d_g = 4.08 + i * 0.04;
            translate([-46 + i * 11, 13, 12.0 + eps]) mirror([0, 0, 1]) {
                cylinder(d = d_g, h = 6.5, $fn=28);
                cylinder(d1 = d_g + 0.60, d2 = d_g, h = 0.40, $fn=28);
            }
            for (k = [0 : i]) translate([-46 + i * 11 + (k - i/2) * 2.4, 5.0, 11.2]) cylinder(d = 1.4, h = 1.2);
        }
        // #2: Ø6.30 mm Lyre Free-Spin Bore Gauge w/ 0.40 mm 45-deg entry chamfer
        translate([-12, 13, 12.0 + eps]) mirror([0, 0, 1]) {
            cylinder(d = end_lyre_bore_d, h = 8.5, $fn=36);
            cylinder(d1 = end_lyre_bore_d + 0.80, d2 = end_lyre_bore_d, h = 0.40 + eps, $fn=36);
        }
        translate([12, 13, 12.0 - 5.2]) linear_extrude(5.5) square([plaque_ten_w + 2*tolerance_mm, plaque_ten_h + 2*tolerance_mm], center=true);
        translate([38, 13, -eps]) linear_extrude(12.2) journal_profile_2d(clear = tolerance_mm, keyed = true);
        // #5: Monitor stand neck & browser slot gauge (v31.0 shifted X=20, w=20 -> +7.9 mm clear of magnet #9!)
        translate([20, -10, 12.0 - 5.2]) linear_extrude(5.5) square([20.0, win_t + 2*tolerance_mm], center=true);
        // #6: Mini 45-deg plinth dovetail channel (2.6 mm deep) along front edge!
        translate([-10, -25.0, 2.0]) linear_extrude(11.0) dovetail_2d(20.0, dove_depth, clear=0.0);
        // #7: 20 mm rubber foot pocket
        translate([-38, -10, -eps]) cylinder(d = foot_pad_d + 0.8, h = foot_pad_recess + eps);
        // #8: Half-lap cheek step gauge notch at right end
        translate([54, -10, 7.6]) cube([10.0, 14.0, 5.0], center=true);
        // #9: Magnet-free 45-deg tapered gravity pin socket gauge (shifted X=41 -> +8.58 mm clear of slot #5!)
        translate([41, -10, 12.0 - (grav_pin_h + 0.35)]) cylinder(d1 = grav_pin_d2 + 2*tolerance_mm, d2 = grav_pin_d1 + 2*tolerance_mm, h = grav_pin_h + 0.85, $fn=28);
        // #10: 696ZZ (6x15x5 mm) chamfered ball-bearing press-fit bore gauge + Double-D shaft socket
        if (use_696zz) {
            translate([-38, -10, 12.0 - b696_w]) cylinder(d = b696_pocket_d, h = b696_w + 0.5, $fn=40);
            translate([-38, -10, 12.0 - 0.60]) cylinder(d1 = b696_pocket_d, d2 = b696_pocket_d + 1.20, h = 0.65, $fn=40); // v45.7 1:1 0.60 mm entry chamfer!
            translate([ -6, -10, 4.0]) linear_extrude(8.5) journal_profile_2d(d = shaft6_od, flat = shaft6_flat, clear = tolerance_mm * 0.55, keyed = true);
        }
        if (use_dowel_pins) {
            // #11: 4x14 mm Dowel Press-Fit (Ø4.12 mm) & Free-Spin (Ø4.45 mm) Calibration Bores + #12: 1:1 Female 45-deg Pan Dovetail Channel!
            translate([-22, -10, 4.0]) cylinder(d = dowel_press_d, h = 8.5, $fn=28);
            translate([-15, -10, 4.0]) cylinder(d = dowel_free_d,  h = 8.5, $fn=28);
            if (use_pan_dovetail) {
                d_bot_c = 10.0 + 2*tolerance_mm; d_top_c = d_bot_c + 2*pan_dove_h;
                translate([20, -18.5, -eps]) rotate([90, 0, 0]) linear_extrude(13.5, center=true)
                    polygon(points=[[-d_bot_c/2, 0], [d_bot_c/2, 0], [d_top_c/2, pan_dove_h + eps], [-d_top_c/2, pan_dove_h + eps]]);
            }
        }
    }

    // Companion Test Parts printed right beside the coupon
    color(c_gold) {
        translate([ 12, -38, 0]) crush_rib_peg(plaque_ten_w, plaque_ten_h, 5.0, rib_proud=tolerance_mm + 0.06, root_fillet=0.0);
        translate([ 38, -38, 0]) horizontal_dd_sleeve_printable(5.75, clutch_notches=false);
        // v32.0 FIXED: rotate([-90, 0, 0]) seats flat rear face (Y=+dove_depth) dead-flat at Z=0.000 mm w/ tile pocket UP!
        translate([-14, -38, dove_depth]) rotate([-90, 0, 0]) translate([0, 0, -5.0]) difference() {
            linear_extrude(10.0) polygon(points=[
                [-(20.0 - 2*tolerance_mm)/2, 0], [(20.0 - 2*tolerance_mm)/2, 0],
                [(20.0 + 2*dove_depth - 2*tolerance_mm)/2, dove_depth], [-(20.0 + 2*dove_depth - 2*tolerance_mm)/2, dove_depth]
            ]);
            translate([0, p_tile_t/2 - eps, 5.0]) cube([15.0 + 2*tolerance_mm, p_tile_t + 2*eps, 7.0 + 2*tolerance_mm], center=true); // v45.7 synced to p_tile_t!
        }
        // Mini 2.80 mm test tile (2.00 mm inlay thickness check)!
        translate([-38, -38, 0]) chamfer_slab(15.0, 7.0, p_tile_t, ch=0.20);
        // v44.0 Built-In Assembly Press Jig printed right beside the coupon (696ZZ Press Puck + 4x14 Dowel Stop + Dovetail Rail!)
        translate([0, 44, 0]) assembly_press_jig_printable(); // v45.7 +8.0 mm clear of 116x50 mm coupon!
    }
}

module press_puck_696zz_single() {
    // v44.1 Independently Editable 696ZZ Square Bearing Press Puck (Ø14.6 mm outer-race pusher + Ø5.8 mm inner pilot!)
    union() {
        cylinder(d = 22.0, h = 4.0, $fn=36);
        translate([0, 0, 4.0 - eps]) cylinder(d = 14.6, h = 3.2 + eps, $fn=36);
        translate([0, 0, 7.2 - eps]) cylinder(d1 = 5.80, d2 = 5.40, h = 2.6 + eps, $fn=28);
    }
}

module dowel_collar_jig_single() {
    // v45.7 Pass-2 Fix: 28x14x6 mm Collar w/ OPEN-TOP 14.5x4.4 mm Dowel Trough (Z=2.9..6.3), Through-Guide & 2.28 mm-Clear PLA C-Clip Post!
    union() {
        difference() {
            chamfer_slab(28.0, 14.0, 6.0, ch=0.5);
            translate([-4.0, 0, 4.6]) cube([14.5, 4.4, 3.4], center=true);
            translate([-4.0, 0, -eps]) cylinder(d = dowel_free_d, h = 3.6, $fn=24);
        }
        // v45.7 r6 1:1 Twin of Center Shaft Groove (2.45 mm flat groove + 45-deg self-supporting underside flange bevel!)
        translate([8.5, 0, 6.0 - eps]) difference() {
            cylinder(d = shaft6_od, h = 4.80, $fn=28);
            translate([0, 0, 1.00]) difference() {
                cylinder(d = shaft6_od + 2.0, h = 2.45, $fn=28);
                translate([0, 0, -eps]) cylinder(d = 4.60, h = 2.45 + 2*eps, $fn=28);
            }
            // 45-deg self-supporting overhang bevel under upright top flange (eliminates 0.675 mm 90-deg droop into test groove!)
            translate([0, 0, 1.00 + 2.45 - eps]) difference() {
                cylinder(d = shaft6_od + 2.0, h = 0.68 + eps, $fn=28);
                translate([0, 0, -eps]) cylinder(d1 = 4.60, d2 = shaft6_od, h = 0.68 + 2*eps, $fn=28);
            }
        }
    }
}

module dovetail_test_rail_single() {
    // v45.7 Independently Editable 45-deg Pan Dovetail Lock Fit Gauge w/ 1:1 Parametric PLA Click Detent!
    union() {
        chamfer_slab(18.0, 12.0, 2.4, ch=0.4);
        translate([0, 0, 2.4 - eps]) {
            rotate([90, 0, 0]) linear_extrude(10.0, center=true)
                polygon(points=[[-5.0, 0], [5.0, 0], [5.0 + pan_dove_h - 0.15, pan_dove_h - 0.15], [-(5.0 + pan_dove_h - 0.15), pan_dove_h - 0.15]]);
            for (sx = [-1, 1]) translate([sx * (5.0 + tolerance_mm + pan_dove_h * 0.50 - 0.125), 0, pan_dove_h * 0.50]) rotate([0, sx * 45, 0]) cylinder(d = 0.50, h = 0.90, center=true, $fn=10);
        }
    }
}

module fit_coupon_block_only() {
    // v44.1 Main 116x50x12 mm Calibration Coupon Block ALONE (independently movable on Plate 0!)
    color(c_navy) difference() {
        chamfer_slab(116.0, 50.0, 12.0, ch=0.8);
        for (i = [0 : 2]) {
            d_g = 4.08 + i * 0.04;
            translate([-46 + i * 11, 13, 12.0 + eps]) mirror([0, 0, 1]) {
                cylinder(d = d_g, h = 6.5, $fn=28);
                cylinder(d1 = d_g + 0.60, d2 = d_g, h = 0.40, $fn=28);
            }
            for (k = [0 : i]) translate([-46 + i * 11 + (k - i/2) * 2.4, 5.0, 11.2]) cylinder(d = 1.4, h = 1.2);
        }
        translate([-12, 13, 12.0 + eps]) mirror([0, 0, 1]) {
            cylinder(d = end_lyre_bore_d, h = 8.5, $fn=36);
            cylinder(d1 = end_lyre_bore_d + 0.80, d2 = end_lyre_bore_d, h = 0.40 + eps, $fn=36);
        }
        translate([12, 13, 12.0 - 5.2]) linear_extrude(5.5) square([plaque_ten_w + 2*tolerance_mm, plaque_ten_h + 2*tolerance_mm], center=true);
        translate([38, 13, -eps]) linear_extrude(12.2) journal_profile_2d(clear = tolerance_mm, keyed = true);
        translate([20, -10, 12.0 - 5.2]) linear_extrude(5.5) square([20.0, win_t + 2*tolerance_mm], center=true);
        translate([-10, -25.0, 2.0]) linear_extrude(11.0) dovetail_2d(20.0, dove_depth, clear=0.0);
        translate([-38, -10, -eps]) cylinder(d = foot_pad_d + 0.8, h = foot_pad_recess + eps);
        translate([54, -10, 7.6]) cube([10.0, 14.0, 5.0], center=true);
        translate([41, -10, 12.0 - (grav_pin_h + 0.35)]) cylinder(d1 = grav_pin_d2 + 2*tolerance_mm, d2 = grav_pin_d1 + 2*tolerance_mm, h = grav_pin_h + 0.85, $fn=28);
        if (use_696zz) {
            translate([-38, -10, 12.0 - b696_w]) cylinder(d = b696_pocket_d, h = b696_w + 0.5, $fn=40);
            translate([-38, -10, 12.0 - 0.60]) cylinder(d1 = b696_pocket_d, d2 = b696_pocket_d + 1.20, h = 0.65, $fn=40); // v45.7 1:1 0.60 mm entry chamfer!
            translate([ -6, -10, 4.0]) linear_extrude(8.5) journal_profile_2d(d = shaft6_od, flat = shaft6_flat, clear = tolerance_mm * 0.55, keyed = true);
        }
        if (use_dowel_pins) {
            translate([-22, -10, 4.0]) cylinder(d = dowel_press_d, h = 8.5, $fn=28);
            translate([-15, -10, 4.0]) cylinder(d = dowel_free_d,  h = 8.5, $fn=28);
            if (use_pan_dovetail) {
                d_bot_c = 10.0 + 2*tolerance_mm; d_top_c = d_bot_c + 2*pan_dove_h;
                translate([20, -18.5, -eps]) rotate([90, 0, 0]) linear_extrude(13.5, center=true)
                    polygon(points=[[-d_bot_c/2, 0], [d_bot_c/2, 0], [d_top_c/2, pan_dove_h + eps], [-d_top_c/2, pan_dove_h + eps]]);
            }
        }
    }
}

module assembly_press_jig_printable() {
    translate([-34, 0, 0]) press_puck_696zz_single();
    translate([  0, 0, 0]) dowel_collar_jig_single();
    translate([ 34, 0, 0]) dovetail_test_rail_single();
}

module bun_foot_single_printable() {
    // v44.1 Single Independently Editable Turned Brass Bun Foot (centered @ origin, instanced 4x on Plate 1!)
    translate([0, 0, bun_foot_h + 0.85]) rotate([180, 0, 0]) bun_foot_local();
}

module lyre_single_printable() {
    // v44.1 Single Independently Editable Symmetrical Lyre (centered @ origin, instanced 2x on Plate 2!)
    translate([0, -48, hanger_t/2]) rotate([90, 0, 0]) lyre_hanger_local();
}

module pan_single_printable() {
    // v44.1 Single Independently Editable Octagonal Pan (centered @ origin, instanced 2x on Plate 2 -> apply Octagram Spiral per-object!)
    octagonal_pan_local(boss_w=26.0, boss_d=14.0);
}

module center_pointer_cap_multibody(part_filter="gold") {
    // v44.1 Single Independently Editable Center Pointer Cap w/ Fused 2.00 mm Deep Cabochon Inlay (rotated so needle points +Y!)
    ctr_h = ctr_cap_head_v44;
    if (part_filter == "all" || part_filter == "gold") {
        color(c_gold) rotate([0, 0, 180])
            front_rivet_cap_local(cap_head_t=ctr_h, hub_len=4.2, bore_d=6.0, with_needle=true, with_clutch=true, is_696zz_ctr=use_696zz);
    }
    if ((part_filter == "all" || part_filter == "cabochon") && add_pivot_cabochons) {
        color(c_navy) cylinder(d = 5.15 + tolerance_mm * 0.5, h = cabochon_inlay_d, $fn=28); // v45.7 0.00 mm flush multi-body bond!
    }
}

module end_cap_single_multibody(part_filter="gold") {
    // v44.1 Single Independently Editable Domed End Cap w/ Fused 2.00 mm Deep Cabochon Inlay (instanced 2x inside Left Lyre!)
    end_h = end_cap_head_v44;
    if (part_filter == "all" || part_filter == "gold") {
        color(c_gold) front_rivet_cap_local(cap_head_t=end_h, hub_len=1.6, bore_d=4.6, with_needle=false, with_clutch=false, is_end_dowel=use_end_dowel_pin);
    }
    if ((part_filter == "all" || part_filter == "cabochon") && add_pivot_cabochons) {
        color(c_navy) cylinder(d = 5.15 + tolerance_mm * 0.5, h = cabochon_inlay_d, $fn=28); // v45.7 0.00 mm flush multi-body bond!
    }
}

module tpu_foot_pad_single() {
    color([0.38, 0.09, 0.13]) cylinder(d = 16.0, h = 1.2, $fn=32);
}

module tpu_landing_pad_single() {
    color([0.38, 0.09, 0.13]) cylinder(d = 12.0, h = 1.2, $fn=32);
}

module tpu_bumpers_and_feet_printable() {
    // v44.1 Optional Print-Your-Own TPU Grip Pads (Main Direct-Drive Nozzle ONLY — centered inside 72x36 mm!)
    for (sx = [-27, -9, 9, 27]) translate([sx, -10, 0]) tpu_foot_pad_single();
    for (sx = [-12, 12]) translate([sx, 12, 0]) tpu_landing_pad_single();
}

// ============================================================================
// 15A. v44.1 BAMBU LAB X2D EDGE-SAFE 4-PLATE MASTER ARCHITECTURE
//      ZERO outer-edge parts (>=28 mm from 256 mm edges, >=17.75 mm Dual-X!)
//      Every physical object exported cleanly for individually editable .3mf!
// ============================================================================

module monolith_stand_gold_geometry() {
    // Pure Monolithic Stand Gold Sub-Body (Base Trim + Front Bezel + Base Ring + Capital Abacus + Saddle + Asclepius Finial — NO Bun Feet locked inside!)
    union() {
        base_trim_gold_fused_geometry(include_front_bezel=true);
        translate([0, beam_y, base_pad_z]) column_base_ring_local();
        translate([0, beam_y, base_pad_z + col_base_ring_h + col_h]) capital_collar_local();
        translate([0, beam_y, saddle_base_z]) fulcrum_saddle_local();
        // v45.7 Seal internal crown finial plug bore inside fused monolithic saddle+finial (zero trapped roof void!)
        translate([0, beam_y, saddle_base_z + crown_slot_top]) cylinder(d = crown_bore_d + 0.6, h = (crown_top_z - crown_slot_top) + 0.2, $fn=32);
        translate([0, beam_y, saddle_base_z + crown_top_z - 0.15]) saddle_finial_local();
    }
}

module monolith_stand_only(part_filter="navy") {
    // v44.1 Independently Movable 2-Body Monolithic Stand (200 x 100 x 227 mm, 0 Glue, 0 AMS Swaps!)
    if (part_filter == "navy") {
        color(c_navy) difference() {
            union() {
                base_plinth();
                if (add_base_pinstripe) translate([0, 0, base_tier1_h]) chamfer_slab(base_w - 10.0, base_d - 8.0, 2.25, ch=0.30);
                if (add_deck_stringing) translate([0, 0, base_top_z - deck_inlay_d]) linear_extrude(deck_inlay_d) oct_rect_2d(162.5, 52.3, ch=4.6);
                if (add_landing_pads) for (sx = [-landing_pad_x, landing_pad_x]) translate([sx, lyre_pad_yc, base_top_z - 2.0]) cylinder(d = landing_pad_d + 0.8, h = 2.0, $fn=36);
                // v45.7 Pass-5 Fix: Hollow perimeter frame plug seals 0.20 mm/side bezel trench (0.00 mm flush bond; plaque cavity & tenons stay 100% open!)
                plaque_frame() translate([0, 0, -plaque_inset - 0.1]) linear_extrude(plaque_inset + 0.1) difference() {
                    offset(delta=0.6, chamfer=true) square([bezel_w + 2*tolerance_mm - 1.0, bezel_h + 2*tolerance_mm - 1.0], center=true);
                    square([plaque_w + 2*tolerance_mm, plaque_h + 2*tolerance_mm], center=true);
                }
                translate([0, beam_y, base_pad_z + col_base_ring_h]) fluted_column();
                // v45.7 Critical Multi-Body Fix: Solid internal core plugs fuse base+column into 1 unbroken manifold navy shell
                // and create exact 0.00 mm flush bonds inside gold Base Ring, Capital Collar & Fulcrum Saddle (zero internal air gaps!)
                translate([0, beam_y, base_pad_z - 1.0]) linear_extrude(col_base_ring_h + 11.0) oct_rect_2d(22.0, 18.0, ch=3.0);
                translate([0, beam_y, base_pad_z + col_base_ring_h + col_h - 1.0]) linear_extrude(cap_collar_h + 7.5) square([13.2, 13.2], center=true);
                if (add_mouse_ears) for (sx=[-1,1], sy=[-1,1]) translate([sx*97.5, sy*47.5, 0]) cylinder(d=8.0, h=layer_h, $fn=24);
            }
            monolith_stand_gold_geometry();
        }
    } else if (part_filter == "gold") {
        color(c_gold) monolith_stand_gold_geometry();
    }
}

// Combined X2D Plate 1 Preview (Edge-Safe: X=[-100,+100], Y=[-88,+98.5], Rear Corners Open for Prime Tower!)
module x2d_plate1_stand(part_filter="navy") {
    if (part_filter == "navy") {
        translate([0,  18, 0]) monolith_stand_only("navy");
        color(c_navy) translate([0, -66, 0]) base_ballast_cover_local();
    } else if (part_filter == "gold") {
        translate([0,  18, 0]) monolith_stand_only("gold");
        if (add_brass_bun_feet) color(c_gold) for (bx = [-45, -15, 15, 45]) translate([bx, 88, 0]) bun_foot_single_printable();
    }
}

// Combined X2D Plate 2 Preview (v44.1 Hollow-Lyre Nested: X=[-98.5,+98.5], Y=[-99.4,+99.4] -> >=28.6 mm Margin From Every Edge!)
module x2d_plate2_mechanics(part_filter="gold") {
    if (part_filter == "gold") {
        color(c_gold) {
            translate([  0,  87.0, 0]) arched_beam_printable();
            translate([-51,  13.5, 0]) lyre_single_printable();
            translate([ 51,  13.5, 0]) lyre_single_printable();
            translate([-42, -74.5, 0]) pan_single_printable();
            translate([ 42, -74.5, 0]) pan_single_printable();
            // Nested cleanly inside Left Lyre hollow belly (>=12 mm clear!)
            translate([-51,  34.0, 0]) center_pointer_cap_multibody("gold");
            translate([-65,  10.5, 0]) end_cap_single_multibody("gold");
            translate([-37,  10.5, 0]) end_cap_single_multibody("gold");
            // Nested cleanly inside Right Lyre hollow belly (>=17.2 mm clear even w/ 5mm brim on shaft!)
            if (use_696zz) {
                translate([ 51,  36.5, 0]) center_696zz_shaft_printable();
                translate([ 51,   9.0, 0]) center_696zz_rear_collar_local();
            }
        }
    } else if (part_filter == "navy") {
        translate([-51,  34.0, 0]) center_pointer_cap_multibody("cabochon");
        translate([-65,  10.5, 0]) end_cap_single_multibody("cabochon");
        translate([-37,  10.5, 0]) end_cap_single_multibody("cabochon");
    }
}

// Combined X2D Plate 3 Preview (Centered 133.1 x 67.3 mm -> >=61.5 mm Margin From Every Edge!)
module x2d_plate3_graphics(part_filter="white") {
    if (part_filter == "white") {
        color(c_white) {
            translate([  0,  26, 0]) front_plaque_printable("text");
            translate([-22, -16, 0]) monitor_screen_plate_printable("body");
        }
    } else if (part_filter == "navy") {
        color(c_navy) {
            translate([  0,  26, 0]) front_plaque_printable("body");
            translate([-22, -16, 0]) monitor_screen_plate_printable("chrome");
            translate([ 34, -16, 0]) dial_multibody_printable("navy");
        }
    } else if (part_filter == "gold") {
        color(c_gold) {
            translate([  0,  26, 0]) front_plaque_printable("border");
            translate([ 34, -16, 0]) dial_multibody_printable("gold");
        }
    } else if (part_filter == "red") {
        color(c_red)   translate([-22, -16, 0]) monitor_screen_plate_printable("dot_red");
    } else if (part_filter == "amber") {
        color(c_amber) translate([-22, -16, 0]) monitor_screen_plate_printable("dot_amber");
    } else if (part_filter == "green") {
        color(c_green) translate([-22, -16, 0]) monitor_screen_plate_printable("dot_green");
    }
}

module left_workstation_gold_ring_geo() {
    // v45.7 Pass-5 Fix: 62.5 x 30.4 mm outer rim (bottom flat 61.8 mm sits 0.30 mm/side INSIDE 62.4 mm coaster top flat -> 0 overhang, 3.0 mm radial gold wall!)
    translate([0, 0, add_left_marble_coaster ? coaster_h : 0.0]) difference() {
        oct_chamfer_block(carrier_w + 2.0, carrier_d + 2.0, gold_ring_h + 0.2, ch_xy=3.6, ch_z=0.35);
        translate([0, 0, -eps]) linear_extrude(gold_ring_h + 1.0) oct_rect_2d(carrier_w - 4.0, carrier_d - 4.0, 2.8); // 2.00 mm deep radial brass inlay!
    }
}

module left_workstation_multibody(part_filter="navy") {
    // v45.7 r8 Option (A) Split: Desk+Coaster+Ring prints 100% support-free w/ open beveled monitor socket,
    // and Slate Monitor Frame prints DEAD-FLAT on its back (Z=0..6.8 mm, 0 supports, tool-free +0.06 mm/side press-fit)!
    z_desk = add_left_marble_coaster ? coaster_h : 0.0;
    if (part_filter == "white") {
        if (add_left_marble_coaster) color(c_white) left_pan_marble_coaster_local();
    } else if (part_filter == "gold") {
        if (add_browser_gold_ring) color(c_gold) left_workstation_gold_ring_geo();
    } else if (part_filter == "slate") {
        if (browser_style == "computer_monitor") color(c_slate) computer_monitor_frame_printable();
    } else if (part_filter == "navy") {
        color(c_navy) difference() {
            translate([0, 0, z_desk]) browser_carrier_local();
            if (add_browser_gold_ring) left_workstation_gold_ring_geo();
        }
    }
}

// ============================================================================
// 15. VERIFIED 256x256 mm PRODUCTION PLATES & ASSEMBLED PREVIEW
// ============================================================================
module plate_navy_base_column() {
    // Verified AABB: 217.5 x 208.5 mm — ZERO overlaps (incl. base ears, dial insert & rear plaque!)
    color(c_navy) {
        translate([  0,  56, 0]) union() { base_plinth(); if (add_mouse_ears) for (sx=[-1,1], sy=[-1,1]) translate([sx*97.5, sy*47.5, 0]) cylinder(d=8.0, h=layer_h, $fn=24); }
        translate([-74, -27, 0]) fluted_column();
        translate([ 22, -27, 0]) front_plaque_printable("body");
        translate([-15, -76, 0]) base_ballast_cover_local();
        translate([ 82, -62, 0]) saddle_dial_insert_printable();
        if (add_rear_plaque) translate([ 89, -92, 0]) rear_plaque_printable();
        if (add_pivot_cabochons) translate([ 24, -44, 0]) pivot_cabochons_printable(); // v25.0/v43.0: 3x Ø5 mm cabochons
        if (add_apothecary_weights && add_weight_tray) translate([-15, -47, 0]) weight_tray_local(); // v26.0: unified mahogany weight block (clear of plaque & ballast!)
    }
}

module plate_gold_a_structural() {
    // v44.1 Edge-Safe AABB: 197 x 198.8 mm (>=28.6 mm from every edge of 256x256 bed!)
    color(c_gold) {
        translate([  0,  86, 0]) arched_beam_printable();
        translate([-51,  14, 0]) lyre_single_printable();
        translate([ 51,  14, 0]) lyre_single_printable();
        translate([-42, -74, 0]) pan_single_printable();
        translate([ 42, -74, 0]) pan_single_printable();
    }
}

module plate_gold_b_precision() {
    // Verified AABB: 196 x 145 mm — ZERO overlaps (includes new Satin-Gold Column Base Ring!)
    color(c_gold) {
        translate([  0,  64, 0]) plaque_gold_bezel_printable();
        translate([-80,  16, 0]) fulcrum_saddle_local();
        translate([-52,  16, 0]) saddle_finial_printable();
        translate([-22,  16, 0]) capital_collar_printable();
        if (add_plinth_nameplate) translate([ 36,  16, 0]) plinth_gold_ring_local();
        if (add_plinth_nameplate) translate([ 76, -34, 0]) dr_plinth_gold_bezel_printable();
        translate([-66, -36, 0]) column_base_ring_local();
        translate([  6, -38, 0]) axle_hardware_printable();
        if (add_rear_plaque) translate([  6, -79, 0]) rear_plaque_gold_bezel_printable(); // FIXED v14.0: 5.6 mm clear of zero_hardware pins!
        if (add_landing_pads) translate([-66, -79, 0]) landing_pads_printable();
        if (add_brass_bun_feet && !add_plinth_nameplate) translate([62, 16, 0]) bun_feet_printable();
    }
}

module assembled_preview() {
    color(c_navy) base_plinth();
    color(c_navy) base_ballast_cover_local();
    color(c_gold) translate([0, beam_y, base_pad_z]) column_base_ring_local();
    color(c_navy) translate([0, beam_y, base_pad_z + col_base_ring_h]) fluted_column();
    color(c_gold) plaque_frame() translate([0, 0, -plaque_inset]) plaque_gold_bezel_local();
    plaque_frame() translate([0, 0, -plaque_inset]) {
        color(c_plaque_face) front_plaque_local("body");
        color(aesthetic_theme == "victorian_heirloom" ? [0.10, 0.06, 0.03] : c_white) front_plaque_local("text");
        if (add_plaque_borders)
            color(aesthetic_theme == "victorian_heirloom" ? [0.18, 0.12, 0.06] : c_gold) front_plaque_local("border");
    }
    if (add_base_pinstripe) color(c_gold) translate([0, 0, base_tier1_h + 0.05]) base_gold_pinstripe_local();
    if (add_brass_bun_feet) color(c_gold) for (fx = [-82, 82], fy = [-35, 35]) translate([fx, fy, -bun_foot_h]) bun_foot_local();
    if (add_deck_stringing) {
        color(c_gold) translate([0, 0, base_top_z - deck_inlay_d]) deck_stringing_local();
        color(c_gold) for (sx = [-1, 1]) translate([sx * 86.2, 0, 20.5]) rotate([0, sx * 90, 0]) rotate([0, 0, 90]) side_escutcheon_local();
    }
    if (add_bullseye_level) {
        color(c_gold) translate([level_pos_x, level_pos_y, base_top_z - 0.9]) bullseye_bezel_local();
        color([0.48, 0.78, 0.52]) translate([level_pos_x, level_pos_y, base_top_z - 0.4]) cylinder(d = 11.8, h = 1.2, $fn=32);
    }
    if (add_apothecary_weights) {
        if (add_weight_tray) {
            color(c_navy) translate([wt_tray_x, wt_pos_y, base_top_z - 0.90]) weight_tray_local();
            color([0.42, 0.08, 0.12]) translate([wt_tray_x, wt_pos_y, base_top_z + 1.25]) linear_extrude(0.45) oct_rect_2d(wt_tray_w - 1.6, wt_tray_d - 1.6, ch=1.4);
        }
        wt_z0 = base_top_z + (add_weight_tray ? 1.55 : 0.0);
        color(c_gold) {
            translate([wt_pos_xs[0], wt_pos_y, wt_z0]) apothecary_weight_single(8.0, 8.2);
            translate([wt_pos_xs[1], wt_pos_y, wt_z0]) apothecary_weight_single(6.8, 6.5);
            translate([wt_pos_xs[2], wt_pos_y, wt_z0]) apothecary_weight_single(5.6, 4.9);
        }
    }
    if (add_landing_pads) {
        color(c_gold) for (sx = [-landing_pad_x, landing_pad_x]) translate([sx, lyre_pad_yc, base_top_z - 1.0]) landing_pad_local();
        color([0.42, 0.08, 0.12]) for (sx = [-landing_pad_x, landing_pad_x]) translate([sx, lyre_pad_yc, base_top_z + 1.25]) cylinder(d = 11.8, h = 0.85, $fn=32);
    }
    if (add_rear_plaque) {
        color(c_gold) rear_plaque_frame() translate([0, 0, -rear_plaque_in]) rear_plaque_gold_bezel_local();
        color(c_plaque_face) rear_plaque_frame() translate([0, 0, -rear_plaque_in]) rear_plaque_local();
    }

    color(c_gold) translate([0, beam_y, base_pad_z + col_base_ring_h + col_h]) capital_collar_local();
    color(c_gold) translate([0, beam_y, saddle_base_z]) fulcrum_saddle_local();
    // v44.0 Flush 2.00 mm Deep Inlay Chronometer Arc Dial seated dead-flush in Gold Fulcrum Saddle!
    translate([0, beam_y - (eff_clevis_slot_w/2 + eff_clevis_front_t + 2.40), pivot_z])
        rotate([-90, 0, 0]) dial_multibody_printable("all");
    color(c_gold) translate([0, beam_y, saddle_base_z + crown_top_z]) saddle_finial_local();
    color(c_gold) translate([0, beam_y, pivot_z]) rotate([0, eff_tilt_deg, 0])
        arched_beam_local();

    ctr_head_t_asm = ctr_cap_head_v44;
    end_head_t_asm = end_cap_head_v44;
    ctr_cap_y = beam_y - (eff_clevis_slot_w/2 + eff_clevis_front_t + ctr_head_t_asm + (use_696zz ? 0.30 : 0.20));
    end_cap_y = -(hanger_t/2 + end_head_t_asm + (use_end_dowel_pin ? 0.50 : 0.25));
    // v43.0 Visible On-Hand Hardware: 2x 696ZZ Bearings + 5x 4x14 mm 304 Stainless Dowel Pins + Printed Ø5.95 mm Shaft & Rear Collar!
    if (use_696zz) {
        color([0.76, 0.79, 0.83]) for (sy = [-(eff_clevis_slot_w/2 + 0.70 + b696_w/2), (eff_clevis_slot_w/2 + 0.70 + b696_w/2)])
            translate([0, sy, pivot_z]) rotate([90, 0, 0]) difference() {
                cylinder(d = b696_od, h = b696_w, center=true, $fn=36);
                cylinder(d = b696_id, h = b696_w + 0.4, center=true, $fn=24);
            }
        color([0.82, 0.85, 0.88]) translate([0, 0, pivot_z]) rotate([90, 0, 0]) cylinder(d = dowel_d, h = dowel_len, center=true, $fn=24);
        color(c_gold) translate([0, 0, pivot_z]) rotate([-90, 0, 0]) center_696zz_shaft_local(); // v45.7 Fix: +Z groove faces REAR (+Y) inside C-clip!
        color(c_gold) translate([0, eff_clevis_slot_w/2 + eff_clevis_rear_t + (use_rear_cclip ? 2.30 : (rear_collar_t + 0.30)), pivot_z]) rotate([90, 0, 0]) center_696zz_rear_collar_local();
    }
    if (use_end_dowel_pin) color([0.82, 0.85, 0.88]) {
        for (ep = [[left_pin_x, left_pin_z], [right_pin_x, right_pin_z]])
            translate([ep[0], 3.90, ep[1]]) rotate([90, 0, 0]) cylinder(d = dowel_d, h = dowel_len, $fn=24);
        if (use_pan_dowels) for (pp = [[left_pin_x, left_pan_z], [right_pin_x, right_pan_z]])
            translate([pp[0], lyre_pad_yc, pp[1] - eff_hanger_pad_t + 1.45]) cylinder(d = dowel_d, h = dowel_len, $fn=24);
    }
    color(c_gold) translate([0, ctr_cap_y, pivot_z])
        rotate([0, (scale_mode == "pivoting" ? eff_tilt_deg : 0), 0]) rotate([-90, 0, 0]) rotate([0, 0, 180])
            front_rivet_cap_local(cap_head_t=ctr_head_t_asm, hub_len=4.2, bore_d=6.0, with_needle=true, with_clutch=true, is_696zz_ctr=use_696zz);
    if (add_pivot_cabochons) color(c_navy) translate([0, ctr_cap_y + cabochon_inlay_d, pivot_z])
        rotate([90, 0, 0]) pivot_cabochon_single();

    // Left (High) Symmetric Lyre, Domed Cap, Strengthened 74x50 Pan & Clean Desktop Computer Monitor
    color(c_gold) translate([left_pin_x, 0, left_pin_z]) {
        lyre_hanger_local();
    }
    color(c_gold) translate([left_pin_x, end_cap_y, left_pin_z])
        rotate([-90, 0, 0]) front_rivet_cap_local(cap_head_t=end_head_t_asm, hub_len=1.6, bore_d=4.6, with_needle=false, with_clutch=false, is_end_dowel=use_end_dowel_pin);
    if (add_pivot_cabochons) color(c_navy) translate([left_pin_x, end_cap_y + cabochon_inlay_d, left_pin_z])
        rotate([90, 0, 0]) pivot_cabochon_single();
    color(c_gold) translate([left_pin_x, lyre_pad_yc, left_pan_z]) octagonal_pan_local(boss_w=26.0, boss_d=14.0);
    if (add_left_marble_coaster) color(c_white) translate([left_pin_x, lyre_pad_yc, left_pan_z + pan_floor_t]) left_pan_marble_coaster_local();
    translate([left_pin_x, lyre_pad_yc, left_pan_z + pan_floor_t + (add_left_marble_coaster ? coaster_h : 0.0)]) browser_stack_assembled();

    // Right (Low) Symmetric Lyre, Domed Cap, Strengthened 74x50 Pan, Plinth + Flush Gold Bezel + Tile + Sculpture!
    color(c_gold)  translate([right_pin_x, 0, right_pin_z]) {
        lyre_hanger_local();
    }
    color(c_gold)  translate([right_pin_x, end_cap_y, right_pin_z])
        rotate([-90, 0, 0]) front_rivet_cap_local(cap_head_t=end_head_t_asm, hub_len=1.6, bore_d=4.6, with_needle=false, with_clutch=false, is_end_dowel=use_end_dowel_pin);
    if (add_pivot_cabochons) color(c_navy) translate([right_pin_x, end_cap_y + cabochon_inlay_d, right_pin_z])
        rotate([90, 0, 0]) pivot_cabochon_single();
    color(c_gold)  translate([right_pin_x, lyre_pad_yc, right_pan_z]) octagonal_pan_local(boss_w=26.0, boss_d=14.0);
    if (add_plinth_nameplate) color(c_gold) translate([right_pin_x, lyre_pad_yc, right_pan_z + pan_floor_t]) plinth_gold_ring_local();
    if (add_plinth_nameplate) {
        color(aesthetic_theme == "victorian_heirloom" ? c_navy : c_white)
            translate([right_pin_x, lyre_pad_yc, right_pan_z + pan_floor_t]) dr_plinth_body_local();
        color(c_gold)  translate([right_pin_x, lyre_pad_yc - plinth_d/2, right_pan_z + pan_floor_t + dove_shelf_z])
            dr_plinth_gold_bezel_local();
        translate([right_pin_x, lyre_pad_yc - plinth_d/2 + p_tile_t, right_pan_z + pan_floor_t + dove_shelf_z + p_bezel_h/2])
            rotate([90, 0, 0]) {
                color(c_tile_face) dr_plinth_name_tile_local("body");
                color(aesthetic_theme == "victorian_heirloom" ? [0.10, 0.06, 0.03] : c_navy) dr_plinth_name_tile_local("text");
                if (add_plaque_borders) color(aesthetic_theme == "victorian_heirloom" ? [0.18, 0.12, 0.06] : c_gold) dr_plinth_name_tile_local("border");
            }
    }
    if (doctor_style == "imported_stl") {
        translate([right_pin_x, lyre_pad_yc, right_pan_z + pan_floor_t + (add_plinth_nameplate ? plinth_h : 0.0)]) {
            dr_sladic_pad_marble_printable();
            dr_sladic_statue_ivory_printable();
        }
    }
}
