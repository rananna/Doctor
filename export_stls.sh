#!/usr/bin/env bash
# ==============================================================================
# Dr. Sladic Apothecary Scale v45.7 (r18) -- Bambu X2D Edge-Safe 3MF & STL Exporter
# ==============================================================================
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SCAD_FILE="${SCRIPT_DIR}/dr_sladic_scale_v45_7.scad"
PRESET_FILE="${SCRIPT_DIR}/dr_sladic_scale_v45_7.json"
PRESET_NAME="Dr_Sladic_v45_7_X2D_4Plate_FullSwing_PLA"
NO_PRESET=0; PRESET_EXPLICIT=0; CUSTOM_SCAD=0; DRY_RUN=0; DO_3MF_ONLY=0; AUTO_MODE=0; RUN_AUDIT=0; AUDIT_ONLY=0; SKIP_CUSTOM=0; CLEAN_OUT=0
if [[ $# -eq 0 ]]; then AUTO_MODE=1; RUN_AUDIT=1; fi
DO_X2D_3MF=1; DO_COMBINED_PLATES=0; DO_MULTIBODY=0; DO_PARTS=0; DO_COUPON_ONLY=0
SINGLE_PLATE=""
SCOPE_LABEL="Bambu X2D Edge-Safe Editable Kit (33 Pure-PLA STLs + 5 Auto-Merged .3mf Plates)"

for arg in "$@"; do
  if [[ "$arg" == "--help" || "$arg" == "-h" ]]; then
    echo "Usage: $0 [--x2d-4plate|--recommended|--plate0..--plate4|--3mf-only|--plates-only|--multibody-only|--parts-only|--coupon-only|--all|--audit|--audit-only|--no-audit|--skip-custom|--clean|--no-preset|--dry-run] [custom.scad|PRESET]"
    exit 0
  elif [[ "$arg" == "--no-preset" ]]; then NO_PRESET=1
  elif [[ "$arg" == "--dry-run" ]]; then DRY_RUN=1
  elif [[ "$arg" == "--3mf-only" ]]; then DO_3MF_ONLY=1
  elif [[ "$arg" == "--audit" ]]; then RUN_AUDIT=1
  elif [[ "$arg" == "--audit-only" ]]; then RUN_AUDIT=1; AUDIT_ONLY=1
  elif [[ "$arg" == "--no-audit" ]]; then RUN_AUDIT=0
  elif [[ "$arg" == "--skip-custom" ]]; then SKIP_CUSTOM=1
  elif [[ "$arg" == "--clean" ]]; then CLEAN_OUT=1
  elif [[ "$arg" == "--x2d-4plate" || "$arg" == "--recommended" ]]; then
    DO_X2D_3MF=1; DO_COMBINED_PLATES=0; DO_MULTIBODY=0; DO_PARTS=0; DO_COUPON_ONLY=0; SINGLE_PLATE=""
    SCOPE_LABEL="Bambu X2D Edge-Safe Editable Kit (33 Pure-PLA STLs + 5 Auto-Merged .3mf Plates)"
  elif [[ "$arg" == "--all" ]]; then
    DO_X2D_3MF=1; DO_COMBINED_PLATES=1; DO_MULTIBODY=1; DO_PARTS=1; DO_COUPON_ONLY=0; SINGLE_PLATE=""
    SCOPE_LABEL="Complete Full Kit (99 Unique STLs + 6 Auto-Merged .3mf Plates)"
  elif [[ "$arg" == "--plates-only" ]]; then
    DO_X2D_3MF=0; DO_COMBINED_PLATES=1; DO_MULTIBODY=0; DO_PARTS=0; DO_COUPON_ONLY=0; SINGLE_PLATE=""
    SCOPE_LABEL="Combined Single-Color Build Plates Only (18 STLs)"
  elif [[ "$arg" == "--multibody-only" ]]; then
    DO_X2D_3MF=0; DO_COMBINED_PLATES=0; DO_MULTIBODY=1; DO_PARTS=0; DO_COUPON_ONLY=0; SINGLE_PLATE=""
    SCOPE_LABEL="Individual Multi-Color Sub-Assemblies Only (21 STLs)"
  elif [[ "$arg" == "--parts-only" ]]; then
    DO_X2D_3MF=0; DO_COMBINED_PLATES=0; DO_MULTIBODY=0; DO_PARTS=1; DO_COUPON_ONLY=0; SINGLE_PLATE=""
    SCOPE_LABEL="Individual Parts Only (40 STLs)"
  elif [[ "$arg" == "--coupon-only" ]]; then
    DO_X2D_3MF=0; DO_COMBINED_PLATES=0; DO_MULTIBODY=0; DO_PARTS=0; DO_COUPON_ONLY=1; SINGLE_PLATE=""
    SCOPE_LABEL="Calibration Coupon & 696ZZ Press Jig Only (5 STLs + Plate0 .3mf)"
  elif [[ "$arg" == "--plate0" || "$arg" == "--plate1" || "$arg" == "--plate2" || "$arg" == "--plate3" || "$arg" == "--plate4" ]]; then
    DO_X2D_3MF=0; DO_COMBINED_PLATES=0; DO_MULTIBODY=0; DO_PARTS=0; DO_COUPON_ONLY=0
    SINGLE_PLATE="${arg#--plate}"
    SCOPE_LABEL="Single Plate ${SINGLE_PLATE} Only"
  elif [[ "$arg" == -* ]]; then
    echo "[ERROR] Unknown option: $arg" >&2; exit 1
  elif [[ "$arg" == *.scad || "$arg" == *.SCAD ]]; then
    if [[ ! -f "$arg" && -f "${SCRIPT_DIR}/${arg}" ]]; then
      SCAD_FILE="${SCRIPT_DIR}/${arg}"
    else
      SCAD_FILE="$arg"
    fi
    if [[ -d "$SCAD_FILE" ]]; then echo "[ERROR] Expected a .scad file, got directory: $SCAD_FILE" >&2; exit 1; fi
    CUSTOM_SCAD=1
  elif [[ -f "$arg" ]]; then
    echo "[ERROR] Positional file '$arg' does not end with .scad" >&2; exit 1
  else
    if [[ "$PRESET_EXPLICIT" == "1" ]]; then echo "[ERROR] Unexpected extra positional argument: $arg" >&2; exit 1; fi
    PRESET_NAME="$arg"; PRESET_EXPLICIT=1
  fi
done

if [[ "$AUTO_MODE" == "1" && "$SKIP_CUSTOM" == "0" ]]; then
  if [[ -f "${SCRIPT_DIR}/dr_sladic_scale_v45_7_custom.scad" ]]; then
    SCAD_FILE="${SCRIPT_DIR}/dr_sladic_scale_v45_7_custom.scad"
    CUSTOM_SCAD=1; NO_PRESET=1
  else
    LATEST_SCAD="$(ls -1t "${SCRIPT_DIR}"/*.scad 2>/dev/null | grep -vi '\.orig\.scad$' | head -n 1 || true)"
    if [[ -n "$LATEST_SCAD" ]]; then
      SCAD_FILE="$LATEST_SCAD"
      if [[ "$SCAD_FILE" != "${SCRIPT_DIR}/dr_sladic_scale_v45_7.scad" ]]; then
        CUSTOM_SCAD=1; NO_PRESET=1
      fi
    fi
  fi
fi
if [[ "$CUSTOM_SCAD" == "1" && "$PRESET_EXPLICIT" == "0" ]]; then NO_PRESET=1; fi
if [[ "$NO_PRESET" == "1" ]]; then
  SCAD_STEM="$(basename "$SCAD_FILE" .scad)"
  OUT_DIR="${SCRIPT_DIR}/STL_Export_v45_7_${SCAD_STEM}"
else
  OUT_DIR="${SCRIPT_DIR}/STL_Export_v45_7_${PRESET_NAME}"
fi
STAGE_DIR="${OUT_DIR}/_staging"
MANIFEST="${OUT_DIR}/export_manifest.txt"

if [[ ! -f "$SCAD_FILE" ]]; then echo "[ERROR] SCAD file not found: $SCAD_FILE" >&2; exit 1; fi
SCAD_DIR="$(cd "$(dirname "$SCAD_FILE")" && pwd)"

PRESET_ARGS=()
PRESET_LABEL="none (baked-in SCAD parameters)"
if [[ "$NO_PRESET" == "1" ]]; then
  echo "[INFO] Using baked-in parameters from ${SCAD_FILE} (skipping JSON preset)."
elif [[ -f "$PRESET_FILE" ]]; then
  if ! grep -Eq "\"${PRESET_NAME}\"[[:space:]]*:" "$PRESET_FILE"; then
    echo "[ERROR] Preset '${PRESET_NAME}' not found in ${PRESET_FILE}!" >&2
    exit 1
  fi
  PRESET_ARGS+=("-p" "$PRESET_FILE" "-P" "$PRESET_NAME")
  PRESET_LABEL="$PRESET_NAME"
else
  if [[ "$PRESET_EXPLICIT" == "1" ]]; then echo "[ERROR] Preset file not found: ${PRESET_FILE}" >&2; exit 1; fi
  echo "[WARN] Preset file not found: ${PRESET_FILE} -- using baked-in SCAD parameters." >&2
  NO_PRESET=1
  SCAD_STEM="$(basename "$SCAD_FILE" .scad)"
  OUT_DIR="${SCRIPT_DIR}/STL_Export_v45_7_${SCAD_STEM}"
  STAGE_DIR="${OUT_DIR}/_staging"
  MANIFEST="${OUT_DIR}/export_manifest.txt"
fi

OPENSCAD_BIN=""
BACKEND_ARGS=()
if [[ "$DO_3MF_ONLY" == "0" && "$AUDIT_ONLY" == "0" ]]; then
  for cand in openscad /Applications/OpenSCAD-Nightly.app/Contents/MacOS/OpenSCAD /Applications/OpenSCAD.app/Contents/MacOS/OpenSCAD /usr/bin/openscad /usr/local/bin/openscad; do
    if command -v "$cand" >/dev/null 2>&1; then OPENSCAD_BIN="$(command -v "$cand")"; break; fi
    if [[ -x "$cand" ]]; then OPENSCAD_BIN="$cand"; break; fi
  done
  if [[ -z "$OPENSCAD_BIN" ]]; then echo "[ERROR] OpenSCAD not found." >&2; exit 1; fi
  if "$OPENSCAD_BIN" --help 2>&1 | grep -qi "manifold"; then BACKEND_ARGS+=("--backend=Manifold"); fi
fi

P0_COUPON_SET=(part_coupon_block_only part_press_puck_696zz part_dowel_collar_jig part_dovetail_test_rail)
P1_STAND_SET=(part_monolith_stand_navy part_monolith_stand_gold part_base_ballast_cover part_bun_foot_single_gold)
P2_MECH_SET=(part_arched_beam part_lyre_single_gold part_pan_single_gold part_center_pointer_cap_gold part_center_pointer_cap_cabochon part_end_cap_single_gold part_end_cap_single_cabochon part_center_696zz_shaft_gold part_rear_cclip_gold)
P3_GFX_SET=(part_front_plaque_body part_front_plaque_text part_front_plaque_border part_win1_body_grey part_win1_chrome_navy part_win1_dot_red part_win1_dot_amber part_win1_dot_green part_dial_body_navy part_dial_ticks_gold)
P4_PAYLOAD_SET=(part_dr_sladic_pad_marble part_dr_sladic_statue_ivory part_left_workstation_navy part_left_workstation_gold part_left_workstation_white part_left_workstation_slate)
P5_TPU_SET=(part_tpu_foot_pad_single part_tpu_landing_pad_single)

FIT_COUPON_ALL=(fit_and_insert_test)
COMBINED_X2D_PLATES=(x2d_plate1_stand_navy x2d_plate1_stand_gold x2d_plate2_mechanics_gold x2d_plate2_mechanics_navy x2d_plate3_graphics_white x2d_plate3_graphics_navy x2d_plate3_graphics_gold x2d_plate3_graphics_red x2d_plate3_graphics_amber x2d_plate3_graphics_green)
SINGLE_COLOR_PLATES=(plate_navy_base_column plate_gold_a_structural plate_gold_b_precision plate_white_plinth_and_tile_020mm plate_white_sculpture_012mm plate_grey_browser_flat_kit plate_gold_c_pinstripe)
WIN1_MULTIBODY=(part_win1_body_grey part_win1_chrome_navy part_win1_dot_red part_win1_dot_amber part_win1_dot_green)
PLAQUE_MULTIBODY=(part_front_plaque_body part_front_plaque_text part_front_plaque_border)
TILE_MULTIBODY=(part_dr_plinth_tile_body part_dr_plinth_tile_text part_dr_plinth_tile_border)
DOC_MULTIBODY=(part_dr_sladic_pad_marble part_dr_sladic_statue_ivory)
BASE_MULTIBODY=(part_base_body_navy part_base_trim_gold)
COL_MULTIBODY=(part_column_shaft_navy part_column_collars_gold)
DIAL_MULTIBODY=(part_dial_body_navy part_dial_ticks_gold)
CAPS_MULTIBODY=(part_pivot_caps_gold part_pivot_cabochons_inlay)
INDIVIDUAL_PARTS=(part_base_only part_base_ballast_cover part_fluted_column part_column_base_ring_gold part_front_plaque part_plaque_gold_bezel part_capital_collar part_fulcrum_saddle part_saddle_dial_insert_navy part_saddle_finial part_arched_beam part_lyre_hangers part_octagonal_pans part_axle_hardware_gold part_rear_cclip_gold part_assembly_press_jig part_browser_carrier part_browser_windows_flat part_dr_plinth_body part_dr_plinth_gold_bezel part_dr_plinth_name_tile part_base_gold_pinstripe part_rear_plaque_navy part_rear_plaque_gold_bezel part_plinth_gold_ring part_dr_sladic_statue_complete part_landing_pads_gold part_left_pan_marble_coaster part_bun_feet_gold part_browser_gold_ring part_apothecary_weights_gold part_deck_stringing_gold part_bullseye_bezel_gold part_side_escutcheons_gold part_pivot_cabochons_navy part_weight_tray_navy part_popup_card_white part_monitor_frame_slate part_monitor_screen_plate part_tpu_bumpers_and_feet)

is_optional_view() {
  case "$1" in
    part_center_pointer_cap_cabochon|part_end_cap_single_cabochon|part_front_plaque_border|part_left_workstation_gold|part_left_workstation_white|part_left_workstation_slate) return 0 ;;
    *) return 1 ;;
  esac
}

if [[ "$DRY_RUN" == "1" ]]; then
  echo "[DRY-RUN] OpenSCAD   : ${OPENSCAD_BIN} ${BACKEND_ARGS[*]:-}"
  echo "[DRY-RUN] SCAD       : ${SCAD_FILE}"
  echo "[DRY-RUN] Preset     : ${PRESET_LABEL}"
  echo "[DRY-RUN] Scope      : ${SCOPE_LABEL}"
  echo "[DRY-RUN] Out Dir    : ${OUT_DIR}"
  [[ "$DO_X2D_3MF" == "1" ]] && echo "[DRY-RUN] Editable3MF: 33 Pure-PLA STLs -> build_bambu_3mf.py (5 Pure-PLA edge-safe editable .3mf plates)"
  exit 0
fi

if [[ "$RUN_AUDIT" == "1" && "$DRY_RUN" == "0" && "$DO_3MF_ONLY" == "0" && -z "${DR_SLADIC_IN_AUDIT:-}" && -f "${SCRIPT_DIR}/audit_scale_kit.py" ]]; then
  if command -v python3 >/dev/null 2>&1; then
    echo "[AUDIT] Running 200-check kit audit (python3)..."
    (cd "$SCRIPT_DIR" && DR_SLADIC_IN_AUDIT=1 python3 audit_scale_kit.py) || exit $?
  elif command -v python >/dev/null 2>&1; then
    echo "[AUDIT] Running 200-check kit audit (python)..."
    (cd "$SCRIPT_DIR" && DR_SLADIC_IN_AUDIT=1 python audit_scale_kit.py) || exit $?
  else
    echo "[WARN] Python 3 not found on PATH -- skipping audit_scale_kit.py pre-flight."
  fi
fi
if [[ "$AUDIT_ONLY" == "1" ]]; then exit 0; fi

PASS=0; FAIL=0; SKIP_OPT=0; RENDER_IDX=0

if [[ "$DO_3MF_ONLY" == "0" ]]; then
  if [[ "$DO_X2D_3MF" == "1" || "$SINGLE_PLATE" == "4" || "$DO_COMBINED_PLATES" == "1" || "$DO_MULTIBODY" == "1" || "$DO_PARTS" == "1" ]]; then
    if [[ ! -f "${SCAD_DIR}/dr_sladic_statue_v44.stl" ]]; then
      echo "[ERROR] Missing required mesh '${SCAD_DIR}/dr_sladic_statue_v44.stl' beside SCAD file!" >&2
      exit 1
    fi
  fi

  if [[ "$CLEAN_OUT" == "1" ]]; then rm -rf "$OUT_DIR"; fi
  rm -rf "$STAGE_DIR"
  mkdir -p "$OUT_DIR" "$STAGE_DIR"
  if [[ "$DO_X2D_3MF" == "1" ]]; then
    for d in Plate0_Coupon_PressJig Plate1_Stand_Lid_Feet Plate2_Mechanics_Nested Plate3_SmoothPEI_Graphics Plate4_Payloads_DualNozzle; do
      mkdir -p "${STAGE_DIR}/STL_Plates/${d}"
    done
    [[ "$DO_PARTS" == "1" ]] && mkdir -p "${STAGE_DIR}/STL_Plates/Plate5_Optional_TPU_Pads"
  fi
  [[ "$SINGLE_PLATE" == "0" ]] && mkdir -p "${STAGE_DIR}/STL_Plates/Plate0_Coupon_PressJig"
  [[ "$SINGLE_PLATE" == "1" ]] && mkdir -p "${STAGE_DIR}/STL_Plates/Plate1_Stand_Lid_Feet"
  [[ "$SINGLE_PLATE" == "2" ]] && mkdir -p "${STAGE_DIR}/STL_Plates/Plate2_Mechanics_Nested"
  [[ "$SINGLE_PLATE" == "3" ]] && mkdir -p "${STAGE_DIR}/STL_Plates/Plate3_SmoothPEI_Graphics"
  [[ "$SINGLE_PLATE" == "4" ]] && mkdir -p "${STAGE_DIR}/STL_Plates/Plate4_Payloads_DualNozzle"
  [[ "$DO_COUPON_ONLY" == "1" ]] && mkdir -p "${STAGE_DIR}/STL_Plates/Plate0_Coupon_PressJig"
  [[ "$DO_COMBINED_PLATES" == "1" ]] && mkdir -p "${STAGE_DIR}/combined_plates"
  [[ "$DO_PARTS" == "1" ]] && mkdir -p "${STAGE_DIR}/individual_parts"
  if [[ "$DO_MULTIBODY" == "1" ]]; then
    for d in win1_multibody front_plaque_multibody plinth_tile_multibody dr_sladic_multibody base_multibody column_multibody dial_multibody pivot_caps_multibody; do
      mkdir -p "${STAGE_DIR}/${d}"
    done
  fi

  {
    echo "Dr. Sladic Scale v45.7 (r18) STL & 3MF Export Manifest"
    echo "Date    : $(date -u '+%Y-%m-%d %H:%M:%S UTC')"
    echo "SCAD    : ${SCAD_FILE}"
    echo "Preset  : ${PRESET_LABEL}"
    echo "Scope   : ${SCOPE_LABEL}"
    echo "Engine  : ${OPENSCAD_BIN} ${BACKEND_ARGS[*]:-}"
    if [[ "$NO_PRESET" == "1" ]]; then
      grep -E '^(tolerance_mm|scale_mode|fastening_mode|pan_mount_mode)[[:space:]]*=' "$SCAD_FILE" || true
    fi
    echo ""
  } > "$MANIFEST"

  render_one() {
    local mode="$1" dest="$2" label="$3" logf="${STAGE_DIR}/_last_render.log" rc=0
    RENDER_IDX=$((RENDER_IDX + 1))

    local pdir cand
    for pdir in Plate0_Coupon_PressJig Plate1_Stand_Lid_Feet Plate2_Mechanics_Nested Plate3_SmoothPEI_Graphics Plate4_Payloads_DualNozzle Plate5_Optional_TPU_Pads; do
      cand="${STAGE_DIR}/STL_Plates/${pdir}/${mode}.stl"
      if [[ -f "$cand" && "$cand" != "$dest" ]]; then
        cp -f "$cand" "$dest"
        local csz; csz=$(wc -c < "$dest" | tr -d '[:space:]')
        PASS=$((PASS + 1))
        echo "[REUSE #${RENDER_IDX}] ${label} (${csz} bytes, copied from staged plate)"
        echo "[REUSE] ${label} : ${csz} bytes" >> "$MANIFEST"
        return
      fi
    done

    echo "[RENDER #${RENDER_IDX}] ${label} ..."
    if ! "$OPENSCAD_BIN" ${BACKEND_ARGS[@]+"${BACKEND_ARGS[@]}"} ${PRESET_ARGS[@]+"${PRESET_ARGS[@]}"} -o "$dest" -D "cli_view_mode=\"${mode}\"" -D "cli_render_quality=\"export\"" "$SCAD_FILE" >"$logf" 2>&1; then
      rc=$?
    fi
    if grep -qi "ASSERT FAIL" "$logf"; then cp -f "$logf" "${STAGE_DIR}/_fail_${mode}.log" 2>/dev/null || true; echo "[ASSERT FAIL] ${label}"; cat "$logf"; FAIL=$((FAIL + 1)); return; fi
    if [[ "$rc" -ne 0 ]]; then cp -f "$logf" "${STAGE_DIR}/_fail_${mode}.log" 2>/dev/null || true; echo "[FAIL] ${label} (exit ${rc})"; cat "$logf"; FAIL=$((FAIL + 1)); return; fi
    if ! grep -Fq "\" VIEW: ${mode}\"" "$logf"; then cp -f "$logf" "${STAGE_DIR}/_fail_${mode}.log" 2>/dev/null || true; echo "[FAIL] ${label} wrong view (expected VIEW: ${mode})"; cat "$logf"; FAIL=$((FAIL + 1)); return; fi
    if [[ ! -f "$dest" ]]; then
      if is_optional_view "$mode"; then
        SKIP_OPT=$((SKIP_OPT + 1))
        echo "[SKIP-OPT] ${label} (disabled in SCAD config)"
        echo "[SKIP-OPT] ${label} : disabled in SCAD config" >> "$MANIFEST"
        return
      fi
      cp -f "$logf" "${STAGE_DIR}/_fail_${mode}.log" 2>/dev/null || true
      echo "[FAIL] ${label} not created"; FAIL=$((FAIL + 1)); return
    fi
    local sz; sz=$(wc -c < "$dest" | tr -d '[:space:]')
    if [[ "$sz" -lt 200 ]]; then
      if is_optional_view "$mode"; then
        rm -f "$dest"
        SKIP_OPT=$((SKIP_OPT + 1))
        echo "[SKIP-OPT] ${label} (empty optional sub-part disabled in SCAD config)"
        echo "[SKIP-OPT] ${label} : disabled in SCAD config" >> "$MANIFEST"
        return
      fi
      cp -f "$logf" "${STAGE_DIR}/_fail_${mode}.log" 2>/dev/null || true
      echo "[FAIL] ${label} empty (${sz} B)"; FAIL=$((FAIL + 1))
    else
      PASS=$((PASS + 1))
      echo "[PASS] ${label} (${sz} bytes)"
      echo "[PASS] ${label} : ${sz} bytes" >> "$MANIFEST"
    fi
  }

  if [[ "$DO_X2D_3MF" == "1" ]]; then
    for m in "${P0_COUPON_SET[@]}"; do render_one "$m" "${STAGE_DIR}/STL_Plates/Plate0_Coupon_PressJig/${m}.stl" "STL_Plates/Plate0_Coupon_PressJig/${m}.stl"; done
    for m in "${P1_STAND_SET[@]}"; do render_one "$m" "${STAGE_DIR}/STL_Plates/Plate1_Stand_Lid_Feet/${m}.stl" "STL_Plates/Plate1_Stand_Lid_Feet/${m}.stl"; done
    for m in "${P2_MECH_SET[@]}"; do render_one "$m" "${STAGE_DIR}/STL_Plates/Plate2_Mechanics_Nested/${m}.stl" "STL_Plates/Plate2_Mechanics_Nested/${m}.stl"; done
    for m in "${P3_GFX_SET[@]}"; do render_one "$m" "${STAGE_DIR}/STL_Plates/Plate3_SmoothPEI_Graphics/${m}.stl" "STL_Plates/Plate3_SmoothPEI_Graphics/${m}.stl"; done
    for m in "${P4_PAYLOAD_SET[@]}"; do render_one "$m" "${STAGE_DIR}/STL_Plates/Plate4_Payloads_DualNozzle/${m}.stl" "STL_Plates/Plate4_Payloads_DualNozzle/${m}.stl"; done
    if [[ "$DO_PARTS" == "1" ]]; then for m in "${P5_TPU_SET[@]}"; do render_one "$m" "${STAGE_DIR}/STL_Plates/Plate5_Optional_TPU_Pads/${m}.stl" "STL_Plates/Plate5_Optional_TPU_Pads/${m}.stl"; done; fi
  fi
  [[ "$SINGLE_PLATE" == "0" ]] && for m in "${P0_COUPON_SET[@]}"; do render_one "$m" "${STAGE_DIR}/STL_Plates/Plate0_Coupon_PressJig/${m}.stl" "STL_Plates/Plate0_Coupon_PressJig/${m}.stl"; done
  [[ "$SINGLE_PLATE" == "1" ]] && for m in "${P1_STAND_SET[@]}"; do render_one "$m" "${STAGE_DIR}/STL_Plates/Plate1_Stand_Lid_Feet/${m}.stl" "STL_Plates/Plate1_Stand_Lid_Feet/${m}.stl"; done
  [[ "$SINGLE_PLATE" == "2" ]] && for m in "${P2_MECH_SET[@]}"; do render_one "$m" "${STAGE_DIR}/STL_Plates/Plate2_Mechanics_Nested/${m}.stl" "STL_Plates/Plate2_Mechanics_Nested/${m}.stl"; done
  [[ "$SINGLE_PLATE" == "3" ]] && for m in "${P3_GFX_SET[@]}"; do render_one "$m" "${STAGE_DIR}/STL_Plates/Plate3_SmoothPEI_Graphics/${m}.stl" "STL_Plates/Plate3_SmoothPEI_Graphics/${m}.stl"; done
  [[ "$SINGLE_PLATE" == "4" ]] && for m in "${P4_PAYLOAD_SET[@]}"; do render_one "$m" "${STAGE_DIR}/STL_Plates/Plate4_Payloads_DualNozzle/${m}.stl" "STL_Plates/Plate4_Payloads_DualNozzle/${m}.stl"; done
  if [[ "$DO_COUPON_ONLY" == "1" ]]; then
    for m in "${FIT_COUPON_ALL[@]}"; do render_one "$m" "${STAGE_DIR}/${m}.stl" "${m}.stl"; done
    for m in "${P0_COUPON_SET[@]}"; do render_one "$m" "${STAGE_DIR}/STL_Plates/Plate0_Coupon_PressJig/${m}.stl" "STL_Plates/Plate0_Coupon_PressJig/${m}.stl"; done
  fi
  if [[ "$DO_COMBINED_PLATES" == "1" ]]; then
    if [[ "$DO_COUPON_ONLY" == "0" ]]; then
      for m in "${FIT_COUPON_ALL[@]}"; do render_one "$m" "${STAGE_DIR}/${m}.stl" "${m}.stl"; done
    fi
    for m in "${COMBINED_X2D_PLATES[@]}"; do render_one "$m" "${STAGE_DIR}/combined_plates/${m}.stl" "combined_plates/${m}.stl"; done
    for m in "${SINGLE_COLOR_PLATES[@]}"; do render_one "$m" "${STAGE_DIR}/combined_plates/${m}.stl" "combined_plates/${m}.stl"; done
  fi
  if [[ "$DO_MULTIBODY" == "1" ]]; then
    for m in "${WIN1_MULTIBODY[@]}"; do render_one "$m" "${STAGE_DIR}/win1_multibody/${m}.stl" "win1_multibody/${m}.stl"; done
    for m in "${PLAQUE_MULTIBODY[@]}"; do render_one "$m" "${STAGE_DIR}/front_plaque_multibody/${m}.stl" "front_plaque_multibody/${m}.stl"; done
    for m in "${TILE_MULTIBODY[@]}"; do render_one "$m" "${STAGE_DIR}/plinth_tile_multibody/${m}.stl" "plinth_tile_multibody/${m}.stl"; done
    for m in "${DOC_MULTIBODY[@]}"; do render_one "$m" "${STAGE_DIR}/dr_sladic_multibody/${m}.stl" "dr_sladic_multibody/${m}.stl"; done
    for m in "${BASE_MULTIBODY[@]}"; do render_one "$m" "${STAGE_DIR}/base_multibody/${m}.stl" "base_multibody/${m}.stl"; done
    for m in "${COL_MULTIBODY[@]}"; do render_one "$m" "${STAGE_DIR}/column_multibody/${m}.stl" "column_multibody/${m}.stl"; done
    for m in "${DIAL_MULTIBODY[@]}"; do render_one "$m" "${STAGE_DIR}/dial_multibody/${m}.stl" "dial_multibody/${m}.stl"; done
    for m in "${CAPS_MULTIBODY[@]}"; do render_one "$m" "${STAGE_DIR}/pivot_caps_multibody/${m}.stl" "pivot_caps_multibody/${m}.stl"; done
  fi
  if [[ "$DO_PARTS" == "1" ]]; then for m in "${INDIVIDUAL_PARTS[@]}"; do render_one "$m" "${STAGE_DIR}/individual_parts/${m}.stl" "individual_parts/${m}.stl"; done; fi

  if [[ "$FAIL" -gt 0 ]]; then echo "[ERROR] ${FAIL} failed (${PASS} passed). Per-part logs kept at ${STAGE_DIR}" >&2; exit 1; fi
  if ls "${STAGE_DIR}"/*.stl >/dev/null 2>&1; then cp -f "${STAGE_DIR}"/*.stl "${OUT_DIR}/"; fi
  if [[ "$DO_X2D_3MF" == "1" ]]; then
    for d in Plate0_Coupon_PressJig Plate1_Stand_Lid_Feet Plate2_Mechanics_Nested Plate3_SmoothPEI_Graphics Plate4_Payloads_DualNozzle; do
      mkdir -p "${OUT_DIR}/STL_Plates/${d}"
      if ls "${STAGE_DIR}/STL_Plates/${d}"/*.stl >/dev/null 2>&1; then cp -f "${STAGE_DIR}/STL_Plates/${d}"/*.stl "${OUT_DIR}/STL_Plates/${d}/"; fi
    done
    if [[ "$DO_PARTS" == "1" ]]; then
      mkdir -p "${OUT_DIR}/STL_Plates/Plate5_Optional_TPU_Pads"
      if ls "${STAGE_DIR}/STL_Plates/Plate5_Optional_TPU_Pads"/*.stl >/dev/null 2>&1; then cp -f "${STAGE_DIR}/STL_Plates/Plate5_Optional_TPU_Pads"/*.stl "${OUT_DIR}/STL_Plates/Plate5_Optional_TPU_Pads/"; fi
    fi
  fi
  if [[ -n "$SINGLE_PLATE" ]]; then
    case "$SINGLE_PLATE" in
      0) spdir="Plate0_Coupon_PressJig" ;;
      1) spdir="Plate1_Stand_Lid_Feet" ;;
      2) spdir="Plate2_Mechanics_Nested" ;;
      3) spdir="Plate3_SmoothPEI_Graphics" ;;
      4) spdir="Plate4_Payloads_DualNozzle" ;;
    esac
    mkdir -p "${OUT_DIR}/STL_Plates/${spdir}"
    if ls "${STAGE_DIR}/STL_Plates/${spdir}"/*.stl >/dev/null 2>&1; then cp -f "${STAGE_DIR}/STL_Plates/${spdir}"/*.stl "${OUT_DIR}/STL_Plates/${spdir}/"; fi
  fi
  if [[ "$DO_COUPON_ONLY" == "1" ]]; then
    mkdir -p "${OUT_DIR}/STL_Plates/Plate0_Coupon_PressJig"
    cp -f "${STAGE_DIR}/STL_Plates/Plate0_Coupon_PressJig"/*.stl "${OUT_DIR}/STL_Plates/Plate0_Coupon_PressJig/"
  fi
  if [[ "$DO_COMBINED_PLATES" == "1" ]]; then mkdir -p "${OUT_DIR}/combined_plates"; cp -f "${STAGE_DIR}/combined_plates"/*.stl "${OUT_DIR}/combined_plates/"; fi
  if [[ "$DO_PARTS" == "1" ]]; then mkdir -p "${OUT_DIR}/individual_parts"; cp -f "${STAGE_DIR}/individual_parts"/*.stl "${OUT_DIR}/individual_parts/"; fi
  if [[ "$DO_MULTIBODY" == "1" ]]; then
    for d in win1_multibody front_plaque_multibody plinth_tile_multibody dr_sladic_multibody base_multibody column_multibody dial_multibody pivot_caps_multibody; do
      mkdir -p "${OUT_DIR}/${d}"
      if ls "${STAGE_DIR}/${d}"/*.stl >/dev/null 2>&1; then cp -f "${STAGE_DIR}/${d}"/*.stl "${OUT_DIR}/${d}/"; fi
    done
  fi
  rm -rf "$STAGE_DIR"
fi

PACK_ARGS=()
PACK_3MF=0
if [[ "$DO_X2D_3MF" == "1" ]]; then
  PACK_3MF=1
  [[ "$DO_PARTS" == "0" ]] && PACK_ARGS+=("--pure-pla")
fi
if [[ "$DO_COUPON_ONLY" == "1" ]]; then
  PACK_3MF=1
  PACK_ARGS=("--plate" "0")
fi
if [[ -n "$SINGLE_PLATE" ]]; then
  PACK_3MF=1
  PACK_ARGS=("--plate" "$SINGLE_PLATE")
fi
if [[ "$DO_3MF_ONLY" == "1" ]]; then
  PACK_3MF=1
  [[ ${#PACK_ARGS[@]} -eq 0 ]] && PACK_ARGS=("--pure-pla")
fi

if [[ "$PACK_3MF" == "1" && -f "${SCRIPT_DIR}/build_bambu_3mf.py" ]]; then
  if command -v python3 >/dev/null 2>&1; then
    python3 "${SCRIPT_DIR}/build_bambu_3mf.py" "${OUT_DIR}/STL_Plates" "${OUT_DIR}/Bambu_X2D_3MF_Plates" ${PACK_ARGS[@]+"${PACK_ARGS[@]}"} || { echo "[ERROR] build_bambu_3mf.py failed!" >&2; exit 1; }
  elif command -v python >/dev/null 2>&1; then
    python "${SCRIPT_DIR}/build_bambu_3mf.py" "${OUT_DIR}/STL_Plates" "${OUT_DIR}/Bambu_X2D_3MF_Plates" ${PACK_ARGS[@]+"${PACK_ARGS[@]}"} || { echo "[ERROR] build_bambu_3mf.py failed!" >&2; exit 1; }
  else
    echo "[INFO] Python not found on PATH -- raw editable STLs are ready in ${OUT_DIR}/STL_Plates"
  fi
fi

if [[ "$DO_3MF_ONLY" == "1" ]]; then
  echo "[SUCCESS] 3MF repack complete in: ${OUT_DIR}/Bambu_X2D_3MF_Plates"
else
  echo "[SUCCESS] All ${PASS} STLs saved to: ${OUT_DIR}"
fi
