#!/usr/bin/env python3
"""
Dr. Sladic Apothecary Scale v45.7 (r19) -- Bambu Studio Edge-Safe Editable 3MF Plate Packer
Zero external dependencies (Python 3 stdlib only).

Merges exported single-part & multi-body STLs into ready-to-slice Bambu Lab X2D .3mf plates:
  1. Unified AMS Extruder Slots across ALL Pure-PLA plates (map once on X2D / AMS 2 Pro):
       Slot 1: Mahogany / Dark Navy   Slot 4: Slate (Monitor)
       Slot 2: Brass / Silk Gold      Slot 5: Red (LCD Dot)
       Slot 3: Ivory / White Marble   Slot 6: Amber (LCD Dot)
                                      Slot 7: Green (LCD Dot)
     Plates 1 & 2 stay strictly on Slots 1-2 (0 AMS swaps on dual-nozzle X2D!).
  2. Every physical object is an independently movable, rotatable, editable <item> with
     explicit compatible slicer metadata (rectilinear for 100% infill, Arachne + thin-wall
     detection on Plate 3 Smooth-PEI graphics, 3-wall coupon parity on Plate 0, 0.16 mm
     support Z-gap on Plate 4, and native Bambu Studio <plate> names).
  3. Hardened STL loader (tolerant of trailing padding, rejects NaN/Inf and empty required
     meshes, normalizes -0.0), deterministic STL indexing, live bed-bounds & Z-floor checks,
     optional sub-part support for Configurator toggles, strict exit codes, and deterministic
     ZIP timestamps.
"""
import math
import json
import os
import re
import struct
import sys
import zipfile
from xml.sax.saxutils import escape

BED_SIZE_X = 256.0
BED_SIZE_Y = 256.0
BED_SIZE_Z = 256.0
DUAL_NOZZLE_X_MIN = 10.25
DUAL_NOZZLE_X_MAX = 245.75
PLATE_GRID_COLS = 3
PLATE_STRIDE_X = BED_SIZE_X * 1.2  # 307.2 mm (Bambu Studio PartPlateList stride)
PLATE_STRIDE_Y = BED_SIZE_Y * 1.2  # 307.2 mm (Row 2 sits at -307.2 mm in Y)
BED_CX = 128.0
BED_CY = 128.0
ZIP_FIXED_TIME = (2027, 1, 1, 0, 0, 0)

# Parts that legitimately render empty if disabled in the HTML Configurator:
OPTIONAL_STLS = {
    "part_center_pointer_cap_cabochon.stl",
    "part_end_cap_single_cabochon.stl",
    "part_front_plaque_border.stl",
    "part_left_workstation_gold.stl",
    "part_left_workstation_white.stl",
    "part_left_workstation_slate.stl",
}

# Intentionally nested pairs inside Plate 2's hollow lyre openings (skip AABB overlap warning):
NESTED_ALLOW_PAIRS = {
    frozenset(("Lyre_Hanger_Left", "Center_Pointer_Cap")),
    frozenset(("Lyre_Hanger_Left", "End_Cap_Left")),
    frozenset(("Lyre_Hanger_Left", "End_Cap_Right")),
    frozenset(("Lyre_Hanger_Right", "Center_696ZZ_Shaft")),
    frozenset(("Lyre_Hanger_Right", "Rear_CClip_Collar")),
}

# Unified AMS Extruder Slots:
#   1 = Mahogany / Dark Navy   2 = Brass / Silk Gold   3 = Ivory / White Marble
#   4 = Slate                  5 = Red                 6 = Amber                 7 = Green
PLATES = [
    {
        "index": 0,
        "pure_pla": True,
        "filename": "Plate0_Coupon_PressJig_PLA.3mf",
        "plater_name": "Plate 0: Calibration Coupon & 696ZZ Press Jig (PLA)",
        "title": "Plate 0: Pre-Flight Calibration Coupon & 696ZZ Press Jig (4 Editable Objects)",
        "objects": [
            {
                "name": "Calibration_Coupon", "pos": (0.0, +4.0, 0.0),
                "meta": {"wall_loops": "3", "sparse_infill_density": "20%", "sparse_infill_pattern": "gyroid", "elefant_foot_compensation": "0.15"},
                "parts": [("part_coupon_block_only.stl", "Coupon_Block", 1)],
            },
            {"name": "Press_Puck_696ZZ",   "pos": (-34.0, +46.0, 0.0), "parts": [("part_press_puck_696zz.stl",   "Press_Puck",    1)]},
            {"name": "Dowel_Collar_4x14",  "pos": (  0.0, +46.0, 0.0), "parts": [("part_dowel_collar_jig.stl",   "Dowel_Collar",  1)]},
            {"name": "Dovetail_Test_Rail", "pos": (+34.0, +46.0, 0.0), "parts": [("part_dovetail_test_rail.stl", "Dovetail_Rail", 1)]},
        ],
    },
    {
        "index": 1,
        "pure_pla": True,
        "filename": "Plate1_Stand_Lid_Feet_PLA.3mf",
        "plater_name": "Plate 1: Monolithic Stand, Latch Lid & Bun Feet (PLA)",
        "title": "Plate 1 (100% PLA): Monolithic Stand (4 mm Brim) + 26 mm Latch Lid + 4 Bun Feet (6 Editable Objects, 0 AMS Swaps)",
        "objects": [
            {
                "name": "Monolithic_Stand", "pos": (0.0, +18.0, 0.0),
                "meta": {"brim_type": "outer_only", "brim_width": "4", "wall_loops": "3", "sparse_infill_density": "20%", "sparse_infill_pattern": "gyroid"},
                "parts": [
                    ("part_monolith_stand_navy.stl", "Stand_Mahogany", 1),
                    ("part_monolith_stand_gold.stl", "Stand_Brass",    2),
                ],
            },
            {"name": "Ballast_Lid_SnapLatch", "pos": (  0.0, -66.0, 0.0), "parts": [("part_base_ballast_cover.stl",   "Ballast_Lid", 1)]},
            {"name": "Bun_Foot_1",            "pos": (-45.0, +88.0, 0.0), "parts": [("part_bun_foot_single_gold.stl", "Bun_Foot_1",  2)]},
            {"name": "Bun_Foot_2",            "pos": (-15.0, +88.0, 0.0), "parts": [("part_bun_foot_single_gold.stl", "Bun_Foot_2",  2)]},
            {"name": "Bun_Foot_3",            "pos": (+15.0, +88.0, 0.0), "parts": [("part_bun_foot_single_gold.stl", "Bun_Foot_3",  2)]},
            {"name": "Bun_Foot_4",            "pos": (+45.0, +88.0, 0.0), "parts": [("part_bun_foot_single_gold.stl", "Bun_Foot_4",  2)]},
        ],
    },
    {
        "index": 2,
        "pure_pla": True,
        "filename": "Plate2_Mechanics_Nested_PLA.3mf",
        "plater_name": "Plate 2: Brass Mechanics Nested in Hollow Lyres (PLA)",
        "title": "Plate 2 (100% PLA): All Moving Brass Mechanics Nested Inside Hollow Lyres (10 Editable Objects, 4 mm Beam Brim, 0 AMS Swaps)",
        "objects": [
            {
                "name": "Arched_Beam", "pos": (0.0, +87.0, 0.0),
                "meta": {"brim_type": "outer_only", "brim_width": "4", "wall_loops": "4", "sparse_infill_density": "35%", "sparse_infill_pattern": "gyroid"},
                "parts": [("part_arched_beam.stl", "Arched_Beam", 2)],
            },
            {
                "name": "Lyre_Hanger_Left", "pos": (-51.0, +13.5, 0.0),
                "meta": {"wall_loops": "4", "sparse_infill_density": "35%", "sparse_infill_pattern": "gyroid"},
                "parts": [("part_lyre_single_gold.stl", "Lyre_Left", 2)],
            },
            {
                "name": "Lyre_Hanger_Right", "pos": (+51.0, +13.5, 0.0),
                "meta": {"wall_loops": "4", "sparse_infill_density": "35%", "sparse_infill_pattern": "gyroid"},
                "parts": [("part_lyre_single_gold.stl", "Lyre_Right", 2)],
            },
            {
                "name": "Octagonal_Pan_Left", "pos": (-42.0, -74.5, 0.0),
                "meta": {"top_surface_pattern": "octagramspiral", "ironing_type": "no ironing", "top_surface_speed": "45"},
                "parts": [("part_pan_single_gold.stl", "Pan_Left", 2)],
            },
            {
                "name": "Octagonal_Pan_Right", "pos": (+42.0, -74.5, 0.0),
                "meta": {"top_surface_pattern": "octagramspiral", "ironing_type": "no ironing", "top_surface_speed": "45"},
                "parts": [("part_pan_single_gold.stl", "Pan_Right", 2)],
            },
            {
                "name": "Center_Pointer_Cap", "pos": (-51.0, +34.0, 0.0),
                "parts": [
                    ("part_center_pointer_cap_gold.stl",     "Pointer_Cap_Brass",    2),
                    ("part_center_pointer_cap_cabochon.stl", "Pointer_Cap_Cabochon", 1),
                ],
            },
            {
                "name": "End_Cap_Left", "pos": (-65.0, +10.5, 0.0),
                "parts": [
                    ("part_end_cap_single_gold.stl",     "End_Cap_L_Brass",    2),
                    ("part_end_cap_single_cabochon.stl", "End_Cap_L_Cabochon", 1),
                ],
            },
            {
                "name": "End_Cap_Right", "pos": (-37.0, +10.5, 0.0),
                "parts": [
                    ("part_end_cap_single_gold.stl",     "End_Cap_R_Brass",    2),
                    ("part_end_cap_single_cabochon.stl", "End_Cap_R_Cabochon", 1),
                ],
            },
            {
                "name": "Center_696ZZ_Shaft", "pos": (+51.0, +36.5, 0.0),
                "meta": {"brim_type": "outer_only", "brim_width": "5", "wall_loops": "4", "sparse_infill_density": "100%", "sparse_infill_pattern": "zig-zag"},
                "parts": [("part_center_696zz_shaft_gold.stl", "Center_Shaft", 2)],
            },
            {
                "name": "Rear_CClip_Collar", "pos": (+51.0, +9.0, 0.0),
                "meta": {"wall_loops": "4", "sparse_infill_density": "100%", "sparse_infill_pattern": "zig-zag"},
                "parts": [("part_rear_cclip_gold.stl", "Rear_CClip", 2)],
            },
        ],
    },
    {
        "index": 3,
        "pure_pla": True,
        "filename": "Plate3_SmoothPEI_Graphics_PLA.3mf",
        "plater_name": "Plate 3: Textured-PEI Crisp-Text Graphics (PLA, Arachne)",
        "title": "Plate 3: Textured-PEI Face-Down Crisp-Text Graphics (3 Editable Multi-Color Objects, 0.40 mm Tuned)",
        "objects": [
            {
                "name": "Front_Base_Plaque", "pos": (0.0, +26.0, 0.0),
                "meta": {"layer_height": "0.16", "wall_generator": "arachne", "detect_thin_wall": "1", "min_bead_width": "75%", "min_feature_size": "15%", "only_one_wall_first_layer": "1", "outer_wall_line_width": "0.36", "line_width": "0.38", "outer_wall_speed": "50", "elefant_foot_compensation": "0.05"},
                "parts": [
                    ("part_front_plaque_body.stl",   "Plaque_Body_Mahogany", 1),
                    ("part_front_plaque_text.stl",   "Plaque_Text_Ivory",    3),
                    ("part_front_plaque_border.stl", "Plaque_Border_Brass",  2),
                ],
            },
            {
                "name": "Monitor_LCD_Screen", "pos": (-22.0, -16.0, 0.0),
                "meta": {"layer_height": "0.16", "wall_generator": "arachne", "detect_thin_wall": "1", "min_bead_width": "75%", "min_feature_size": "15%", "only_one_wall_first_layer": "1", "outer_wall_line_width": "0.36", "line_width": "0.38", "outer_wall_speed": "50", "elefant_foot_compensation": "0.05"},
                "parts": [
                    ("part_win1_body_grey.stl",   "LCD_Body_White",  3),
                    ("part_win1_chrome_navy.stl", "LCD_Chrome_Dark", 1),
                    ("part_win1_dot_red.stl",     "LCD_Dot_Red",     5),
                    ("part_win1_dot_amber.stl",   "LCD_Dot_Amber",   6),
                    ("part_win1_dot_green.stl",   "LCD_Dot_Green",   7),
                ],
            },
            {
                "name": "Chronometer_Arc_Dial", "pos": (+34.0, -16.0, 0.0),
                "meta": {"layer_height": "0.16", "wall_generator": "arachne", "detect_thin_wall": "1", "min_bead_width": "75%", "min_feature_size": "15%", "only_one_wall_first_layer": "1", "outer_wall_line_width": "0.36", "line_width": "0.38", "outer_wall_speed": "50", "elefant_foot_compensation": "0.05"},
                "parts": [
                    ("part_dial_body_navy.stl",  "Dial_Body_Mahogany", 1),
                    ("part_dial_ticks_gold.stl", "Dial_Ticks_Brass",   2),
                ],
            },
        ],
    },
    {
        "index": 4,
        "pure_pla": True,
        "filename": "Plate4_Payloads_PLA.3mf",
        "plater_name": "Plate 4: Statue (0.16 mm Support) + Support-Free Desk & Flat Monitor (PLA)",
        "title": "Plate 4 (100% PLA, 3 Editable Objects): Statue (100% Infill, 0.16 mm Support) + Support-Free Desk & Flat Monitor (10% Lightning)",
        "objects": [
            {
                "name": "Dr_Sladic_Statue_and_Plinth", "pos": (-38.0, 0.0, 0.0),
                "meta": {
                    "sparse_infill_density": "100%",
                    "sparse_infill_pattern": "zig-zag",
                    "enable_support": "1",
                    "support_type": "tree(auto)",
                    "support_on_build_plate_only": "1",
                    "support_top_z_distance": "0.16",
                    "support_bottom_z_distance": "0.16",
                    "support_interface_top_layers": "2",
                    "support_interface_spacing": "0.2",
                },
                "parts": [
                    ("part_dr_sladic_pad_marble.stl",   "Tapered_Plinth_Mahogany", 1),
                    ("part_dr_sladic_statue_ivory.stl", "Dr_Sladic_Statue_Ivory",  3),
                ],
            },
            {
                "name": "Left_Workstation_Desk", "pos": (+32.0, +27.0, 0.0),
                "meta": {
                    "sparse_infill_density": "10%",
                    "sparse_infill_pattern": "lightning",
                    "wall_loops": "2",
                    "enable_support": "0",
                },
                "parts": [
                    ("part_left_workstation_navy.stl",  "Desk_Mahogany",     1),
                    ("part_left_workstation_white.stl", "Coaster_Marble",    3),
                    ("part_left_workstation_gold.stl",  "Cradle_Ring_Brass", 2),
                ],
            },
            {
                "name": "Monitor_Frame_Flat", "pos": (+32.0, -27.0, 0.0),
                "meta": {
                    "sparse_infill_density": "10%",
                    "sparse_infill_pattern": "lightning",
                    "wall_loops": "2",
                    "enable_support": "0",
                    "wall_generator": "arachne",
                    "detect_thin_wall": "1",
                },
                "parts": [
                    ("part_left_workstation_slate.stl", "Monitor_Slate", 4),
                ],
            },
        ],
    },
    {
        "index": 5,
        "pure_pla": False,
        "filename": "Plate5_Optional_TPU_Pads.3mf",
        "plater_name": "Plate 5: Optional TPU Grip & Landing Pads",
        "title": "Plate 5 (Optional): Print-Your-Own TPU Grip Pads & Landing Cushions (6 Editable Objects, Main Direct-Drive ONLY)",
        "objects": [
            {"name": "TPU_Foot_Pad_1",    "pos": (-27.0, -10.0, 0.0), "parts": [("part_tpu_foot_pad_single.stl",    "Foot_Pad_1",    1)]},
            {"name": "TPU_Foot_Pad_2",    "pos": ( -9.0, -10.0, 0.0), "parts": [("part_tpu_foot_pad_single.stl",    "Foot_Pad_2",    1)]},
            {"name": "TPU_Foot_Pad_3",    "pos": ( +9.0, -10.0, 0.0), "parts": [("part_tpu_foot_pad_single.stl",    "Foot_Pad_3",    1)]},
            {"name": "TPU_Foot_Pad_4",    "pos": (+27.0, -10.0, 0.0), "parts": [("part_tpu_foot_pad_single.stl",    "Foot_Pad_4",    1)]},
            {"name": "TPU_Landing_Pad_1", "pos": (-12.0, +12.0, 0.0), "parts": [("part_tpu_landing_pad_single.stl", "Landing_Pad_1", 1)]},
            {"name": "TPU_Landing_Pad_2", "pos": (+12.0, +12.0, 0.0), "parts": [("part_tpu_landing_pad_single.stl", "Landing_Pad_2", 1)]},
        ],
    },
]


def _norm_coord(v):
    if not math.isfinite(v):
        raise ValueError(f"Non-finite vertex coordinate detected: {v!r}")
    r = round(v, 4)
    return 0.0 if r == 0.0 else r


def _is_ascii_stl(raw):
    head = raw[:512].lstrip().lower()
    if not head.startswith(b"solid"):
        return False
    sample = raw[:4096].lower()
    return b"facet" in sample and b"vertex" in sample


def load_stl_indexed(path):
    """Parse binary or ASCII STL into (verts, tris, bbox) with strict numeric hygiene."""
    with open(path, "rb") as f:
        raw = f.read()

    vmap = {}
    verts = []
    tris = []

    def add_v(x, y, z):
        key = (_norm_coord(x), _norm_coord(y), _norm_coord(z))
        idx = vmap.get(key)
        if idx is None:
            idx = len(verts)
            vmap[key] = idx
            verts.append(key)
        return idx

    is_ascii = _is_ascii_stl(raw)
    bin_ok = False
    if not is_ascii and len(raw) >= 84:
        n = struct.unpack("<I", raw[80:84])[0]
        expected = 84 + n * 50
        if expected <= len(raw) <= expected + 1024:
            bin_ok = True

    if bin_ok:
        n = struct.unpack("<I", raw[80:84])[0]
        off = 84
        unpack_tri = struct.Struct("<12fH").unpack_from
        for _ in range(n):
            d = unpack_tri(raw, off)
            off += 50
            i0 = add_v(d[3], d[4], d[5])
            i1 = add_v(d[6], d[7], d[8])
            i2 = add_v(d[9], d[10], d[11])
            if i0 != i1 and i1 != i2 and i2 != i0:
                tris.append((i0, i1, i2))
    else:
        txt = raw.decode("utf-8", errors="ignore")
        nums = re.findall(
            r"vertex\s+([-+]?\d*\.?\d+(?:[eE][-+]?\d+)?)\s+"
            r"([-+]?\d*\.?\d+(?:[eE][-+]?\d+)?)\s+"
            r"([-+]?\d*\.?\d+(?:[eE][-+]?\d+)?)",
            txt,
            flags=re.IGNORECASE,
        )
        for i in range(0, len(nums) - 2, 3):
            i0 = add_v(float(nums[i][0]),     float(nums[i][1]),     float(nums[i][2]))
            i1 = add_v(float(nums[i + 1][0]), float(nums[i + 1][1]), float(nums[i + 1][2]))
            i2 = add_v(float(nums[i + 2][0]), float(nums[i + 2][1]), float(nums[i + 2][2]))
            if i0 != i1 and i1 != i2 and i2 != i0:
                tris.append((i0, i1, i2))

    if not tris:
        return [], [], None

    xs = [p[0] for p in verts]
    ys = [p[1] for p in verts]
    zs = [p[2] for p in verts]
    bbox = (min(xs), max(xs), min(ys), max(ys), min(zs), max(zs))
    return verts, tris, bbox


def index_stls(root_dir):
    """Build a deterministic filename -> path map, preferring STL_Plates/ if root is a parent dir."""
    found = {}
    for dirpath, dirnames, files in os.walk(root_dir):
        dirnames.sort()
        files.sort()
        rel = os.path.relpath(dirpath, root_dir).replace("\\", "/")
        in_plates = rel == "." or rel.startswith("Plate") or "STL_Plates" in rel.split("/")
        for fn in files:
            if not fn.lower().endswith(".stl"):
                continue
            full = os.path.join(dirpath, fn)
            if fn not in found or (in_plates and "STL_Plates" not in found[fn].replace("\\", "/")):
                found[fn] = full
    return found


def format_mesh_xml(verts, tris):
    v_lines = [f'          <vertex x="{x:.4f}" y="{y:.4f}" z="{z:.4f}"/>' for x, y, z in verts]
    t_lines = [f'          <triangle v1="{a}" v2="{b}" v3="{c}"/>' for a, b, c in tris]
    return (
        "      <mesh>\n"
        "        <vertices>\n" + "\n".join(v_lines) + "\n        </vertices>\n"
        "        <triangles>\n" + "\n".join(t_lines) + "\n        </triangles>\n"
        "      </mesh>"
    )


def _write_deterministic_zip_entry(zf, arcname, data_bytes):
    zi = zipfile.ZipInfo(arcname, date_time=ZIP_FIXED_TIME)
    zi.compress_type = zipfile.ZIP_DEFLATED
    zi.external_attr = 0o644 << 16
    zf.writestr(zi, data_bytes, compresslevel=6)



def _safe_plater_name(name):
    cleaned = re.sub(r'[<>:"/\\|?*(),&]+', " ", str(name))
    cleaned = re.sub(r"\s+", " ", cleaned).strip()
    return cleaned[:64] or "Plate"

def build_plate_3mf(stl_index, out_dir, plate_spec, mesh_cache, xml_cache):
    missing_req = []
    active_objects = []

    for obj in plate_spec["objects"]:
        kept_parts = []
        for stl_fn, part_name, ext_id in obj["parts"]:
            fp = stl_index.get(stl_fn)
            if not fp:
                if stl_fn in OPTIONAL_STLS:
                    print(f"[INFO] {plate_spec['filename']}: optional sub-part '{stl_fn}' omitted (not present)")
                    continue
                missing_req.append(stl_fn)
                continue
            if stl_fn not in mesh_cache:
                try:
                    mesh_cache[stl_fn] = load_stl_indexed(fp)
                except ValueError as exc:
                    print(f"[ERROR] {plate_spec['filename']}: invalid STL '{stl_fn}' ({exc})")
                    return False
            verts, tris, bbox = mesh_cache[stl_fn]
            if not tris:
                if stl_fn in OPTIONAL_STLS:
                    print(f"[INFO] {plate_spec['filename']}: optional sub-part '{stl_fn}' omitted (empty mesh)")
                    continue
                print(f"[ERROR] {plate_spec['filename']}: required STL '{stl_fn}' has 0 triangles!")
                return False
            if stl_fn not in xml_cache:
                xml_cache[stl_fn] = format_mesh_xml(verts, tris)
            kept_parts.append((stl_fn, part_name, ext_id))
        if kept_parts:
            active_objects.append((obj, kept_parts))

    if missing_req:
        uniq = sorted(set(missing_req))
        preview = ", ".join(uniq[:4]) + (" ..." if len(uniq) > 4 else "")
        print(f"[SKIP] {plate_spec['filename']} (missing {len(uniq)} required STL(s): {preview})")
        return False

    if not active_objects:
        print(f"[ERROR] {plate_spec['filename']}: no active objects to pack!")
        return False

    next_id = 1
    obj_xml = []
    build_xml = []
    cfg_xml = ['<?xml version="1.0" encoding="UTF-8"?>', "<config>"]
    plate_instances = []
    placed_bounds = []

    for obj, parts in active_objects:
        ox, oy, oz = obj["pos"]
        tx, ty, tz = BED_CX + ox, BED_CY + oy, oz
        meta = obj.get("meta", {})
        brim = float(meta.get("brim_width", "0") or 0.0)

        bxs0, bxs1, bys0, bys1, bzs0, bzs1 = [], [], [], [], [], []
        for stl_fn, _, _ in parts:
            _, _, bb = mesh_cache[stl_fn]
            bxs0.append(bb[0] + tx); bxs1.append(bb[1] + tx)
            bys0.append(bb[2] + ty); bys1.append(bb[3] + ty)
            bzs0.append(bb[4] + tz); bzs1.append(bb[5] + tz)
        min_x, max_x = min(bxs0), max(bxs1)
        min_y, max_y = min(bys0), max(bys1)
        min_z, max_z = min(bzs0), max(bzs1)

        if abs(min_z) > 0.05:
            print(f"[WARN] {plate_spec['filename']} :: {obj['name']} min_z={min_z:.3f} mm (not flush at Z=0)")
        if (min_x - brim) < 0.0 or (max_x + brim) > BED_SIZE_X or (min_y - brim) < 0.0 or (max_y + brim) > BED_SIZE_Y or max_z > BED_SIZE_Z:
            print(
                f"[WARN] {plate_spec['filename']} :: {obj['name']} exceeds 256x256x256 X2D bed "
                f"(X=[{min_x-brim:.1f},{max_x+brim:.1f}], Y=[{min_y-brim:.1f},{max_y+brim:.1f}], Z=[{min_z:.1f},{max_z:.1f}] incl. {brim:.0f} mm brim)"
            )
        placed_bounds.append((obj["name"], min_x - brim, max_x + brim, min_y - brim, max_y + brim))

        if len(parts) == 1:
            stl_fn, _, ext_id = parts[0]
            oid = next_id; next_id += 1
            obj_xml.append(
                f'    <object id="{oid}" type="model" name="{escape(obj["name"])}">\n'
                f'{xml_cache[stl_fn]}\n'
                f'    </object>'
            )
            build_xml.append(
                f'    <item objectid="{oid}" transform="1 0 0 0 1 0 0 0 1 {tx:.4f} {ty:.4f} {tz:.4f}" printable="1"/>'
            )
            cfg_xml.append(f'  <object id="{oid}">')
            cfg_xml.append(f'    <metadata key="name" value="{escape(obj["name"])}"/>')
            cfg_xml.append(f'    <metadata key="extruder" value="{ext_id}"/>')
            for mk, mv in meta.items():
                cfg_xml.append(f'    <metadata key="{escape(mk)}" value="{escape(str(mv))}"/>')
            cfg_xml.append("  </object>")
            plate_instances.append(oid)
        else:
            child_entries = []
            for stl_fn, part_name, ext_id in parts:
                cid = next_id; next_id += 1
                obj_xml.append(
                    f'    <object id="{cid}" type="model" name="{escape(part_name)}">\n'
                    f'{xml_cache[stl_fn]}\n'
                    f'    </object>'
                )
                child_entries.append((cid, part_name, ext_id))

            pid = next_id; next_id += 1
            comp_lines = [
                f'        <component objectid="{cid}" transform="1 0 0 0 1 0 0 0 1 0 0 0"/>'
                for cid, _, _ in child_entries
            ]
            obj_xml.append(
                f'    <object id="{pid}" type="model" name="{escape(obj["name"])}">\n'
                f'      <components>\n' + "\n".join(comp_lines) + "\n      </components>\n"
                f'    </object>'
            )
            build_xml.append(
                f'    <item objectid="{pid}" transform="1 0 0 0 1 0 0 0 1 {tx:.4f} {ty:.4f} {tz:.4f}" printable="1"/>'
            )
            cfg_xml.append(f'  <object id="{pid}">')
            cfg_xml.append(f'    <metadata key="name" value="{escape(obj["name"])}"/>')
            cfg_xml.append(f'    <metadata key="extruder" value="{child_entries[0][2]}"/>')
            for mk, mv in meta.items():
                cfg_xml.append(f'    <metadata key="{escape(mk)}" value="{escape(str(mv))}"/>')
            for cid, part_name, ext_id in child_entries:
                cfg_xml.append(f'    <part id="{cid}" subtype="normal_part">')
                cfg_xml.append(f'      <metadata key="name" value="{escape(part_name)}"/>')
                cfg_xml.append(f'      <metadata key="extruder" value="{ext_id}"/>')
                cfg_xml.append("    </part>")
            cfg_xml.append("  </object>")
            plate_instances.append(pid)

    for i in range(len(placed_bounds)):
        n1, x1a, x1b, y1a, y1b = placed_bounds[i]
        for j in range(i + 1, len(placed_bounds)):
            n2, x2a, x2b, y2a, y2b = placed_bounds[j]
            if frozenset((n1, n2)) in NESTED_ALLOW_PAIRS:
                continue
            if x1a < x2b and x1b > x2a and y1a < y2b and y1b > y2a:
                print(f"[WARN] {plate_spec['filename']}: AABB overlap between {n1} and {n2} (check custom dimensions/brims)")

    cfg_xml.append("  <plate>")
    cfg_xml.append('    <metadata key="plater_id" value="1"/>')
    cfg_xml.append(f'    <metadata key="plater_name" value="{escape(_safe_plater_name(plate_spec["plater_name"]))}"/>')
    cfg_xml.append('    <metadata key="locked" value="false"/>')
    cfg_xml.append('    <metadata key="bed_type" value="textured_plate"/>')
    for idx_i, oid in enumerate(plate_instances, 1):
        cfg_xml.append("    <model_instance>")
        cfg_xml.append(f'      <metadata key="object_id" value="{oid}"/>')
        cfg_xml.append('      <metadata key="instance_id" value="0"/>')
        cfg_xml.append(f'      <metadata key="identify_id" value="{idx_i}"/>')
        cfg_xml.append("    </model_instance>")
    cfg_xml.append("  </plate>")
    cfg_xml.append("</config>\n")

    model_xml = (
        '<?xml version="1.0" encoding="UTF-8"?>\n'
        '<model unit="millimeter" xml:lang="en-US" xmlns="http://schemas.microsoft.com/3dmanufacturing/core/2015/02">\n'
        f'  <metadata name="Title">{escape(plate_spec["title"])}</metadata>\n'
        '  <metadata name="Application">Dr. Sladic Scale v45.7 (r19) Bambu X2D 3MF Packer</metadata>\n'
        '  <resources>\n' + "\n".join(obj_xml) + "\n  </resources>\n"
        '  <build>\n' + "\n".join(build_xml) + "\n  </build>\n"
        "</model>\n"
    )

    content_types = (
        '<?xml version="1.0" encoding="UTF-8"?>\n'
        '<Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types">\n'
        '  <Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/>\n'
        '  <Default Extension="model" ContentType="application/vnd.ms-package.3dmanufacturing-3dmodel+xml"/>\n'
        '  <Default Extension="config" ContentType="text/xml"/>\n'
        "</Types>\n"
    )
    rels_xml = (
        '<?xml version="1.0" encoding="UTF-8"?>\n'
        '<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">\n'
        '  <Relationship Target="/3D/3dmodel.model" Id="rel-1" Type="http://schemas.microsoft.com/3dmanufacturing/2013/01/3dmodel"/>\n'
        "</Relationships>\n"
    )

    os.makedirs(out_dir, exist_ok=True)
    out_path = os.path.join(out_dir, plate_spec["filename"])
    with zipfile.ZipFile(out_path, "w", zipfile.ZIP_DEFLATED, compresslevel=6) as zf:
        _write_deterministic_zip_entry(zf, "[Content_Types].xml", content_types.encode("utf-8"))
        _write_deterministic_zip_entry(zf, "_rels/.rels", rels_xml.encode("utf-8"))
        _write_deterministic_zip_entry(zf, "3D/3dmodel.model", model_xml.encode("utf-8"))
        _write_deterministic_zip_entry(zf, "Metadata/model_settings.config", "\n".join(cfg_xml).encode("utf-8"))

    sz = os.path.getsize(out_path)
    print(f"[3MF PASS] {plate_spec['filename']} ({len(active_objects)} editable objects, {sz:,d} bytes)")
    return True



def _detect_x2d_filament_preset():
    """Detect exact installed Bambu PLA Basic preset name for Bambu Lab X2D 0.4 nozzle,
    falling back to the official Bambu Studio 2.8+ name if profiles are not locally installed.
    """
    candidates = [
        "Bambu PLA Basic @BBL X2D 0.4 nozzle",
        "Bambu PLA Basic @BBL X2D",
    ]
    search_roots = []
    appdata = os.environ.get("APPDATA")
    if appdata:
        search_roots.append(os.path.join(appdata, "BambuStudio", "system", "BBL", "filament"))
    for pf_var in ("ProgramFiles", "ProgramFiles(x86)"):
        pf = os.environ.get(pf_var)
        if pf:
            search_roots.append(os.path.join(pf, "Bambu Studio", "resources", "profiles", "BBL", "filament"))
    search_roots.extend([
        os.path.expanduser("~/Library/Application Support/BambuStudio/system/BBL/filament"),
        "/Applications/BambuStudio.app/Contents/Resources/profiles/BBL/filament",
        os.path.expanduser("~/.config/BambuStudio/system/BBL/filament"),
    ])
    for root in search_roots:
        if os.path.isdir(root):
            for name in candidates:
                if os.path.isfile(os.path.join(root, name + ".json")):
                    return name
    return candidates[0]


def build_all_plates_3mf(stl_index, out_dir, plate_specs, mesh_cache, xml_cache):
    """Build a single native Bambu Studio multi-plate project (All_Plates_X2D_PLA.3mf)
    containing all 5 Pure-PLA plates cleanly separated on Bambu Studio's 3-column
    PartPlateList grid (stride 307.2 mm in +X, -307.2 mm in Y), with valid Bambu Lab X2D
    256x256x256 machine/process/filament settings, per-plate bed_type, per-object overrides,
    lowercase Bambu Studio infill enums ("zig-zag", "gyroid", "lightning"), and live fit checks.
    """
    pla_specs = [pl for pl in plate_specs if pl.get("pure_pla")]
    if len(pla_specs) < 2:
        return False

    obj_xml = []
    build_xml = []
    cfg_xml = ['<?xml version="1.0" encoding="UTF-8"?>', "<config>"]
    plates_cfg = []
    next_id = 1
    global_identify_id = 0
    total_objs = 0
    fit_ok_all = True

    for pl_idx, plate_spec in enumerate(pla_specs, 1):
        plate_instances = []
        is_plate3 = (plate_spec["index"] == 3)
        is_plate4 = (plate_spec["index"] == 4)

        # Bambu Studio PartPlateList multi-plate canvas coordinates:
        # Row 0 (Plates 1..3): Y = 0,       X = 0, 307.2, 614.4
        # Row 1 (Plates 4..5): Y = -307.2,  X = 0, 307.2
        plate_col = (pl_idx - 1) % PLATE_GRID_COLS
        plate_row = (pl_idx - 1) // PLATE_GRID_COLS
        plate_origin_x = plate_col * PLATE_STRIDE_X
        plate_origin_y = -plate_row * PLATE_STRIDE_Y

        pl_min_x, pl_max_x = 9999.0, -9999.0
        pl_min_y, pl_max_y = 9999.0, -9999.0
        pl_max_z = 0.0
        pl_extruders = set()

        for obj in plate_spec["objects"]:
            parts = []
            missing_req = False
            for stl_fn, part_name, ext_id in obj["parts"]:
                p = stl_index.get(stl_fn.lower())
                if not p:
                    if stl_fn in OPTIONAL_STLS:
                        continue
                    missing_req = True
                    break
                if stl_fn not in mesh_cache:
                    verts, tris, bb = load_stl_indexed(p)
                    mesh_cache[stl_fn] = (verts, tris, bb)
                    xml_cache[stl_fn] = build_mesh_xml(verts, tris)
                parts.append((stl_fn, part_name, ext_id))
                pl_extruders.add(ext_id)
            if missing_req or not parts:
                return False

            local_tx = BED_CX + obj["pos"][0]
            local_ty = BED_CY + obj["pos"][1]
            tx = plate_origin_x + local_tx
            ty = plate_origin_y + local_ty
            tz = obj["pos"][2]

            meta = dict(obj.get("meta") or {})
            if is_plate4 and "layer_height" not in meta:
                meta["layer_height"] = "0.12"
            if plate_spec["index"] in (0, 1, 2, 3) and "enable_support" not in meta:
                meta["enable_support"] = "0"
            brim = float(meta.get("brim_width", "0") or 0.0)

            # Live local-plate bounding box & X2D fit check (including brim)
            bxs0, bxs1, bys0, bys1, bzs0, bzs1 = [], [], [], [], [], []
            for stl_fn, _, _ in parts:
                _, _, bb = mesh_cache[stl_fn]
                bxs0.append(bb[0] + local_tx); bxs1.append(bb[1] + local_tx)
                bys0.append(bb[2] + local_ty); bys1.append(bb[3] + local_ty)
                bzs0.append(bb[4] + tz);       bzs1.append(bb[5] + tz)
            omin_x, omax_x = min(bxs0) - brim, max(bxs1) + brim
            omin_y, omax_y = min(bys0) - brim, max(bys1) + brim
            omax_z = max(bzs1)
            pl_min_x = min(pl_min_x, omin_x); pl_max_x = max(pl_max_x, omax_x)
            pl_min_y = min(pl_min_y, omin_y); pl_max_y = max(pl_max_y, omax_y)
            pl_max_z = max(pl_max_z, omax_z)

            if omin_x < 0.0 or omax_x > BED_SIZE_X or omin_y < 0.0 or omax_y > BED_SIZE_Y or omax_z > BED_SIZE_Z:
                fit_ok_all = False
                print(
                    f"[WARN] All_Plates P{pl_idx} :: {obj['name']} exceeds 256x256x256 X2D plate "
                    f"(X=[{omin_x:.1f},{omax_x:.1f}], Y=[{omin_y:.1f},{omax_y:.1f}], Z<= {omax_z:.1f} incl. {brim:.0f} mm brim)"
                )

            if len(parts) == 1:
                stl_fn, _, ext_id = parts[0]
                oid = next_id; next_id += 1
                obj_xml.append(
                    f'    <object id="{oid}" type="model" name="{escape(obj["name"])}">\n'
                    f'{xml_cache[stl_fn]}\n'
                    f'    </object>'
                )
                build_xml.append(
                    f'    <item objectid="{oid}" transform="1 0 0 0 1 0 0 0 1 {tx:.4f} {ty:.4f} {tz:.4f}" printable="1"/>'
                )
                cfg_xml.append(f'  <object id="{oid}">')
                cfg_xml.append(f'    <metadata key="name" value="{escape(obj["name"])}"/>')
                cfg_xml.append(f'    <metadata key="extruder" value="{ext_id}"/>')
                for mk, mv in meta.items():
                    cfg_xml.append(f'    <metadata key="{escape(mk)}" value="{escape(str(mv))}"/>')
                cfg_xml.append("  </object>")
                plate_instances.append(oid)
            else:
                child_entries = []
                for stl_fn, part_name, ext_id in parts:
                    cid = next_id; next_id += 1
                    obj_xml.append(
                        f'    <object id="{cid}" type="model" name="{escape(part_name)}">\n'
                        f'{xml_cache[stl_fn]}\n'
                        f'    </object>'
                    )
                    child_entries.append((cid, part_name, ext_id))

                pid = next_id; next_id += 1
                comp_lines = [
                    f'        <component objectid="{cid}" transform="1 0 0 0 1 0 0 0 1 0 0 0"/>'
                    for cid, _, _ in child_entries
                ]
                obj_xml.append(
                    f'    <object id="{pid}" type="model" name="{escape(obj["name"])}">\n'
                    f'      <components>\n' + "\n".join(comp_lines) + "\n      </components>\n"
                    f'    </object>'
                )
                build_xml.append(
                    f'    <item objectid="{pid}" transform="1 0 0 0 1 0 0 0 1 {tx:.4f} {ty:.4f} {tz:.4f}" printable="1"/>'
                )
                cfg_xml.append(f'  <object id="{pid}">')
                cfg_xml.append(f'    <metadata key="name" value="{escape(obj["name"])}"/>')
                cfg_xml.append(f'    <metadata key="extruder" value="{child_entries[0][2]}"/>')
                for mk, mv in meta.items():
                    cfg_xml.append(f'    <metadata key="{escape(mk)}" value="{escape(str(mv))}"/>')
                for cid, part_name, ext_id in child_entries:
                    cfg_xml.append(f'    <part id="{cid}" subtype="normal_part">')
                    cfg_xml.append(f'      <metadata key="name" value="{escape(part_name)}"/>')
                    cfg_xml.append(f'      <metadata key="extruder" value="{ext_id}"/>')
                    cfg_xml.append("    </part>")
                cfg_xml.append("  </object>")
                plate_instances.append(pid)
            total_objs += 1

        # Verify X2D dual-nozzle envelope (235.5 mm X span) when plate uses >=2 extruders
        if len(pl_extruders) >= 2 and (pl_min_x < DUAL_NOZZLE_X_MIN or pl_max_x > DUAL_NOZZLE_X_MAX):
            fit_ok_all = False
            print(
                f"[WARN] All_Plates P{pl_idx}: X=[{pl_min_x:.1f},{pl_max_x:.1f}] exceeds X2D dual-nozzle zone "
                f"[{DUAL_NOZZLE_X_MIN:.2f}..{DUAL_NOZZLE_X_MAX:.2f}] mm"
            )
        else:
            ml = pl_min_x
            mr = BED_SIZE_X - pl_max_x
            mf = pl_min_y
            mb = BED_SIZE_Y - pl_max_y
            print(
                f"[FIT OK]   Plate {pl_idx} ({plate_spec['filename']}): "
                f"edges L={ml:.1f} R={mr:.1f} F={mf:.1f} B={mb:.1f} mm, max_Z={pl_max_z:.1f}/256 mm"
            )

        bed_key = "textured_plate"  # v45.7 r19: All 5 plates unified on Textured PEI Plate
        p_blk = [
            "  <plate>",
            f'    <metadata key="plater_id" value="{pl_idx}"/>',
            f'    <metadata key="plater_name" value="{escape(_safe_plater_name(plate_spec["plater_name"]))}"/>',
            '    <metadata key="locked" value="false"/>',
            f'    <metadata key="bed_type" value="{bed_key}"/>',
            '    <metadata key="print_sequence" value="by layer"/>',
        ]
        for oid in plate_instances:
            global_identify_id += 1
            p_blk.append("    <model_instance>")
            p_blk.append(f'      <metadata key="object_id" value="{oid}"/>')
            p_blk.append('      <metadata key="instance_id" value="0"/>')
            p_blk.append(f'      <metadata key="identify_id" value="{global_identify_id}"/>')
            p_blk.append("    </model_instance>")
        p_blk.append("  </plate>")
        plates_cfg.extend(p_blk)

    cfg_xml.extend(plates_cfg)
    cfg_xml.append("</config>\n")

    # Bambu Studio 2.8.2+ compatible X2D project_settings.config:
    # Intentionally omits partial per-nozzle arrays (nozzle_diameter / extruder_colour) so
    # Plater::check_project_config() never trips on multi-nozzle extruder_type count checks;
    # Bambu Studio inherits X2D dual-nozzle hardware cleanly from printer_settings_id while
    # preserving the 256x256x256 bed, 5 separate plates, and 12-slot Pure-PLA overrides.
    n_slots = 12
    fil_preset_id = _detect_x2d_filament_preset()
    project_settings = {
        "from": "project",
        "printer_model": "Bambu Lab X2D",
        "printer_settings_id": "Bambu Lab X2D 0.4 nozzle",
        "printer_variant": "0.4",
        "print_settings_id": "0.20mm Standard @BBL X2D",
        "printable_area": ["0x0", "256x0", "256x256", "0x256"],
        "printable_height": "256",
        "layer_height": "0.2",
        "initial_layer_print_height": "0.2",
        "curr_bed_type": "Textured PEI Plate",
        "enable_support": "0",
        "support_type": "tree(auto)",
        "support_on_build_plate_only": "1",
        "support_top_z_distance": "0.16",
        "support_bottom_z_distance": "0.16",
        "support_interface_top_layers": "2",
        "support_interface_spacing": "0.2",
        "sparse_infill_density": "20%",
        "sparse_infill_pattern": "gyroid",
        "wall_loops": "3",
        "filament_settings_id": [fil_preset_id] * n_slots,
        "filament_type": ["PLA"] * n_slots,
        "filament_colour": ["#5C2B1B", "#B89347", "#F2EFE9", "#4B5563", "#E54C42", "#F0BA33", "#38C26B"] + ["#E5E7EB"] * (n_slots - 7),
        "nozzle_temperature": ["220"] * n_slots,
        "nozzle_temperature_initial_layer": ["220"] * n_slots,
        "textured_plate_temp": ["55"] * n_slots,
        "textured_plate_temp_initial_layer": ["55"] * n_slots,
        "hot_plate_temp": ["55"] * n_slots,
        "hot_plate_temp_initial_layer": ["55"] * n_slots,
        "chamber_temperature": ["0"] * n_slots,
        "activate_chamber_temp_control": ["0"] * n_slots,
    }

    model_xml = (
        '<?xml version="1.0" encoding="UTF-8"?>\n'
        '<model unit="millimeter" xml:lang="en-US" xmlns="http://schemas.microsoft.com/3dmanufacturing/core/2015/02" '
        'xmlns:BambuStudio="http://schemas.bambulab.com/package/2021">\n'
        '  <metadata name="Title">Dr. Sladic Scale v45.7 (r19) — All 5 Pure-PLA Plates (Bambu X2D)</metadata>\n'
        '  <metadata name="Application">BambuStudio-02.00.00.00</metadata>\n'
        '  <metadata name="BambuStudio:3mfVersion">1</metadata>\n'
        '  <resources>\n' + "\n".join(obj_xml) + "\n  </resources>\n"
        '  <build>\n' + "\n".join(build_xml) + "\n  </build>\n"
        "</model>\n"
    )
    content_types = (
        '<?xml version="1.0" encoding="UTF-8"?>\n'
        '<Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types">\n'
        '  <Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/>\n'
        '  <Default Extension="model" ContentType="application/vnd.ms-package.3dmanufacturing-3dmodel+xml"/>\n'
        '  <Default Extension="config" ContentType="text/xml"/>\n'
        "</Types>\n"
    )
    rels_xml = (
        '<?xml version="1.0" encoding="UTF-8"?>\n'
        '<Relationships xmlns="http://schemas.microsoft.com/package/2006/relationships">\n'
        '  <Relationship Target="/3D/3dmodel.model" Id="rel-1" Type="http://schemas.microsoft.com/3dmanufacturing/2013/01/3dmodel"/>\n'
        "</Relationships>\n"
    )

    os.makedirs(out_dir, exist_ok=True)
    out_path = os.path.join(out_dir, "All_Plates_X2D_PLA.3mf")
    with zipfile.ZipFile(out_path, "w", zipfile.ZIP_DEFLATED, compresslevel=6) as zf:
        _write_deterministic_zip_entry(zf, "[Content_Types].xml", content_types.encode("utf-8"))
        _write_deterministic_zip_entry(zf, "_rels/.rels", rels_xml.encode("utf-8"))
        _write_deterministic_zip_entry(zf, "3D/3dmodel.model", model_xml.encode("utf-8"))
        _write_deterministic_zip_entry(zf, "Metadata/model_settings.config", "\n".join(cfg_xml).encode("utf-8"))
        _write_deterministic_zip_entry(zf, "Metadata/project_settings.config", (json.dumps(project_settings, indent=2) + "\n").encode("utf-8"))

    sz = os.path.getsize(out_path)
    fit_tag = "all 5 plates fit X2D 256x256x256" if fit_ok_all else "CHECK BED WARNINGS ABOVE"
    print(f"[3MF PASS] All_Plates_X2D_PLA.3mf ({len(pla_specs)} plates, {total_objs} editable objects, {fit_tag}, {sz:,d} bytes)")
    return True


def parse_args(argv):
    pos = []
    pure_pla = False
    allow_partial = False
    plate_filter = set()
    i = 0
    while i < len(argv):
        a = argv[i]
        if a in ("-h", "--help"):
            print("Usage: python build_bambu_3mf.py <STL_Plates_Folder> [Output_3MF_Folder] [--pure-pla] [--plate 0..5] [--allow-partial]")
            sys.exit(0)
        elif a == "--pure-pla":
            pure_pla = True
        elif a == "--allow-partial":
            allow_partial = True
        elif a == "--plate":
            if i + 1 >= len(argv):
                print("[ERROR] --plate requires a plate index (0-5) or comma list (e.g. 0,1,2)")
                sys.exit(1)
            i += 1
            for tok in argv[i].split(","):
                tok = tok.strip()
                if not tok.isdigit() or not (0 <= int(tok) <= 5):
                    print(f"[ERROR] Invalid plate index: {tok!r} (expected 0-5)")
                    sys.exit(1)
                plate_filter.add(int(tok))
        elif a.startswith("--plate="):
            for tok in a.split("=", 1)[1].split(","):
                tok = tok.strip()
                if not tok.isdigit() or not (0 <= int(tok) <= 5):
                    print(f"[ERROR] Invalid plate index: {tok!r} (expected 0-5)")
                    sys.exit(1)
                plate_filter.add(int(tok))
        elif a.startswith("-"):
            print(f"[ERROR] Unknown option: {a}")
            sys.exit(1)
        else:
            pos.append(a)
        i += 1

    if not pos:
        print("Usage: python build_bambu_3mf.py <STL_Plates_Folder> [Output_3MF_Folder] [--pure-pla] [--plate 0..5] [--allow-partial]")
        sys.exit(1)
    stl_root = os.path.abspath(pos[0])
    out_dir = os.path.abspath(pos[1]) if len(pos) >= 2 else os.path.join(stl_root, "Bambu_X2D_3MF_Plates")
    return stl_root, out_dir, pure_pla, sorted(plate_filter), allow_partial


def main():
    stl_root, out_dir, pure_pla, plate_filter, allow_partial = parse_args(sys.argv[1:])
    if not os.path.isdir(stl_root):
        print(f"[ERROR] STL folder not found: {stl_root}")
        sys.exit(1)

    if plate_filter:
        selected = [pl for pl in PLATES if pl["index"] in plate_filter]
    elif pure_pla:
        selected = [pl for pl in PLATES if pl["pure_pla"]]
    else:
        selected = list(PLATES)

    stl_index = index_stls(stl_root)
    mesh_cache = {}
    xml_cache = {}

    built = 0
    for pl in selected:
        if build_plate_3mf(stl_index, out_dir, pl, mesh_cache, xml_cache):
            built += 1

    if not plate_filter and built >= 5:
        build_all_plates_3mf(stl_index, out_dir, selected, mesh_cache, xml_cache)

    total = len(selected)
    print(f"[3MF DONE] Built {built} / {total} edge-safe editable Bambu Studio .3mf plates in: {out_dir}")
    if built > 0:
        slot_names = {
            1: "Mahogany/Navy",
            2: "Brass/Gold",
            3: "Ivory/Marble",
            4: "Slate",
            5: "Red",
            6: "Amber",
            7: "Green",
        }
        used_slots = sorted({ext for pl in selected for obj in pl["objects"] for _, _, ext in obj["parts"] if ext in slot_names})
        legend = ", ".join(f"Slot {s}={slot_names[s]}" for s in used_slots)
        print(f"[AMS MAP]  Unified Extruder Slots: {legend}")
    if allow_partial:
        sys.exit(0 if built > 0 else 1)
    sys.exit(0 if built == total and total > 0 else 1)


if __name__ == "__main__":
    main()
