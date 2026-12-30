#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SCAD_FILE="${SCRIPT_DIR}/dr_sladic_scale_v43_0.scad"
PRESET_FILE="${SCRIPT_DIR}/dr_sladic_scale_v43_0.json"
PRESET_NAME="Dr_Sladic_v43_0_Clean_Computer_Screen_FullSwing_PETG"
DRY_RUN=0
PLATES_ONLY=0
NO_PRESET=0
CUSTOM_SCAD=0
PRESET_EXPLICIT=0

for arg in "$@"; do
  if [[ "$arg" == "--help" || "$arg" == "-h" ]]; then
    echo "Usage: ./export_stls.sh [options] [custom.scad] [PresetName]"
    echo "  --plates-only   Export only the 8 core build plates (skips 53 individual/multibody STLs)"
    echo "  --no-preset     Use baked-in SCAD parameters (auto-enabled when passing a custom .scad)"
    echo "  --dry-run       Verify OpenSCAD, preset, and target list without rendering"
    echo "  --help, -h      Show this usage help"
    exit 0
  elif [[ "$arg" == "--dry-run" ]]; then DRY_RUN=1
  elif [[ "$arg" == "--plates-only" ]]; then PLATES_ONLY=1
  elif [[ "$arg" == "--no-preset" ]]; then NO_PRESET=1
  elif [[ "$arg" == --* ]]; then
    echo "[ERROR] Unknown option: ${arg}" >&2
    exit 1
  elif [[ "$arg" == *.scad || -f "$arg" ]]; then
    SCAD_FILE="$arg"; CUSTOM_SCAD=1
  elif [[ -d "$arg" ]]; then
    echo "[ERROR] Expected a .scad file or preset name, got directory: ${arg}" >&2
    exit 1
  else
    PRESET_NAME="$arg"; PRESET_EXPLICIT=1
  fi
done

if [[ "$CUSTOM_SCAD" == "1" && "$PRESET_EXPLICIT" == "0" ]]; then NO_PRESET=1; fi
if [[ "$NO_PRESET" == "1" ]]; then
  SCAD_STEM="$(basename "$SCAD_FILE" .scad)"
  OUT_DIR="${SCRIPT_DIR}/STL_Export_v43_0_${SCAD_STEM}"
else
  OUT_DIR="${SCRIPT_DIR}/STL_Export_v43_0_${PRESET_NAME}"
fi
STAGE_DIR="${OUT_DIR}/_staging"
MANIFEST="${OUT_DIR}/export_manifest.txt"

if [[ ! -f "$SCAD_FILE" ]]; then echo "[ERROR] SCAD file not found: $SCAD_FILE" >&2; exit 1; fi

PRESET_ARGS=()
PRESET_LABEL="none (baked-in SCAD parameters)"
if [[ "$NO_PRESET" == "1" ]]; then
  echo "[INFO] Using baked-in parameters from ${SCAD_FILE} (skipping JSON preset)."
elif [[ -f "$PRESET_FILE" ]]; then
  if ! grep -Fq "\"${PRESET_NAME}\": {" "$PRESET_FILE"; then
    echo "[ERROR] Preset '${PRESET_NAME}' not found in ${PRESET_FILE}!" >&2
    exit 1
  fi
  PRESET_ARGS+=("-p" "$PRESET_FILE" "-P" "$PRESET_NAME")
  PRESET_LABEL="$PRESET_NAME"
fi

if command -v openscad >/dev/null 2>&1; then OPENSCAD="openscad"
elif [[ -x "/Applications/OpenSCAD.app/Contents/MacOS/OpenSCAD" ]]; then OPENSCAD="/Applications/OpenSCAD.app/Contents/MacOS/OpenSCAD"
else echo "[ERROR] OpenSCAD not found." >&2; exit 1; fi

BACKEND_ARGS=()
if "$OPENSCAD" --help 2>&1 | grep -qi "manifold"; then BACKEND_ARGS+=("--backend=Manifold"); fi

CORE_PLATES=(fit_and_insert_test plate_navy_base_column plate_gold_a_structural plate_gold_b_precision plate_white_plinth_and_tile_020mm plate_white_sculpture_012mm plate_gold_c_pinstripe plate_grey_browser_flat_kit)
INDIVIDUAL_PARTS=(part_base_only part_base_ballast_cover part_fluted_column part_column_base_ring_gold part_front_plaque part_plaque_gold_bezel part_capital_collar part_fulcrum_saddle part_saddle_dial_insert_navy part_saddle_finial part_arched_beam part_lyre_hangers part_octagonal_pans part_axle_hardware_gold part_browser_carrier part_browser_windows_flat part_dr_plinth_body part_dr_plinth_gold_bezel part_dr_plinth_name_tile part_base_gold_pinstripe part_rear_plaque_navy part_rear_plaque_gold_bezel part_plinth_gold_ring part_dr_sladic_statue_complete part_landing_pads_gold part_left_pan_marble_coaster part_bun_feet_gold part_browser_gold_ring part_apothecary_weights_gold part_deck_stringing_gold part_bullseye_bezel_gold part_side_escutcheons_gold part_pivot_cabochons_navy part_pan_rosettes_gold part_trim_thumbwheels_gold part_rear_acorn_caps_gold part_weight_tray_navy part_popup_card_white part_monitor_frame_slate part_monitor_screen_plate)
WIN1_MULTIBODY=(part_win1_body_grey part_win1_chrome_navy part_win1_dot_red part_win1_dot_amber part_win1_dot_green)
PLAQUE_MULTIBODY=(part_front_plaque_body part_front_plaque_text part_front_plaque_border)
TILE_MULTIBODY=(part_dr_plinth_tile_body part_dr_plinth_tile_text part_dr_plinth_tile_border)
DOC_MULTIBODY=(part_dr_sladic_pad_marble part_dr_sladic_statue_ivory)

if [[ "$DRY_RUN" -eq 1 ]]; then
  echo "[DRY-RUN] OpenSCAD   : $OPENSCAD ${BACKEND_ARGS[*]:-}"
  echo "[DRY-RUN] SCAD       : $SCAD_FILE"
  echo "[DRY-RUN] Preset     : $PRESET_LABEL"
  echo "[DRY-RUN] PlatesOnly : $PLATES_ONLY"
  echo "[DRY-RUN] Out Dir    : $OUT_DIR"
  echo "[DRY-RUN] Plates     : ${CORE_PLATES[*]}"
  if [[ "$PLATES_ONLY" == "0" ]]; then
    echo "[DRY-RUN] Win1 Multi : ${WIN1_MULTIBODY[*]}"
    echo "[DRY-RUN] Plaque Mlt : ${PLAQUE_MULTIBODY[*]}"
    echo "[DRY-RUN] Tile Multi : ${TILE_MULTIBODY[*]}"
    echo "[DRY-RUN] Doc Multi  : ${DOC_MULTIBODY[*]}"
  fi
  exit 0
fi

rm -rf "$STAGE_DIR"
mkdir -p "$STAGE_DIR" "$OUT_DIR"
if [[ "$PLATES_ONLY" == "0" ]]; then
  mkdir -p "${STAGE_DIR}/individual_parts" "${STAGE_DIR}/win1_multibody" "${STAGE_DIR}/front_plaque_multibody" "${STAGE_DIR}/plinth_tile_multibody" "${STAGE_DIR}/dr_sladic_multibody"
  mkdir -p "${OUT_DIR}/individual_parts" "${OUT_DIR}/win1_multibody" "${OUT_DIR}/front_plaque_multibody" "${OUT_DIR}/plinth_tile_multibody" "${OUT_DIR}/dr_sladic_multibody"
fi
{
  echo "Dr. Sladic Zero-Defect Heirloom Scale v43.0 -- STL Export Manifest"
  echo "Date    : $(date '+%Y-%m-%d %H:%M:%S')"
  echo "SCAD    : ${SCAD_FILE}"
  echo "Preset  : ${PRESET_LABEL}"
  echo "Mode    : PlatesOnly=${PLATES_ONLY}"
  echo "Engine  : ${OPENSCAD} ${BACKEND_ARGS[*]:-}"
  echo "--------------------------------------------------------------------------"
} > "$MANIFEST"

PASS_COUNT=0

render_one() {
  local mode="$1" dest="$2" logf="${STAGE_DIR}/_last_render.log"
  echo "[RENDER] ${mode}.stl ..."
  set +e
  "$OPENSCAD" ${BACKEND_ARGS[@]+"${BACKEND_ARGS[@]}"} ${PRESET_ARGS[@]+"${PRESET_ARGS[@]}"} -o "$dest" -D "cli_view_mode=\"${mode}\"" -D 'cli_render_quality="export"' "$SCAD_FILE" >"$logf" 2>&1
  local rc=$?
  set -e
  if grep -qi "ASSERT FAIL" "$logf"; then
    echo "[ASSERT FAIL] ${mode} tripped an OpenSCAD engineering guard!" >&2
    cat "$logf" >&2
    exit 1
  fi
  if [[ "$rc" -ne 0 ]]; then
    echo "[FAIL] ${mode}.stl exited with code ${rc}" >&2
    cat "$logf" >&2
    exit 1
  fi
  if ! grep -Fq "VIEW: ${mode}\"" "$logf"; then
    echo "[FAIL] ${mode} rendered the wrong view (expected VIEW: ${mode})!" >&2
    cat "$logf" >&2
    exit 1
  fi
  if [[ ! -f "$dest" ]]; then echo "[FAIL] ${dest} was not created!" >&2; exit 1; fi
  local sz; sz=$(wc -c < "$dest" | tr -d '[:space:]')
  if [[ "$sz" -lt 200 ]]; then echo "[FAIL] ${dest} too small" >&2; exit 1; fi
  PASS_COUNT=$((PASS_COUNT + 1))
  echo "[PASS] ${mode}.stl : ${sz} bytes" | tee -a "$MANIFEST"
}

for M in "${CORE_PLATES[@]}"; do render_one "$M" "${STAGE_DIR}/${M}.stl"; done
if [[ "$PLATES_ONLY" == "0" ]]; then
  for M in "${INDIVIDUAL_PARTS[@]}"; do render_one "$M" "${STAGE_DIR}/individual_parts/${M}.stl"; done
  for M in "${WIN1_MULTIBODY[@]}"; do render_one "$M" "${STAGE_DIR}/win1_multibody/${M}.stl"; done
  for M in "${PLAQUE_MULTIBODY[@]}"; do render_one "$M" "${STAGE_DIR}/front_plaque_multibody/${M}.stl"; done
  for M in "${TILE_MULTIBODY[@]}"; do render_one "$M" "${STAGE_DIR}/plinth_tile_multibody/${M}.stl"; done
  for M in "${DOC_MULTIBODY[@]}"; do render_one "$M" "${STAGE_DIR}/dr_sladic_multibody/${M}.stl"; done
fi

rm -f "${STAGE_DIR}/_last_render.log"
mv -f "${STAGE_DIR}"/*.stl "${OUT_DIR}/"
if [[ "$PLATES_ONLY" == "0" ]]; then
  mv -f "${STAGE_DIR}/individual_parts"/*.stl "${OUT_DIR}/individual_parts/"
  mv -f "${STAGE_DIR}/win1_multibody"/*.stl "${OUT_DIR}/win1_multibody/"
  mv -f "${STAGE_DIR}/front_plaque_multibody"/*.stl "${OUT_DIR}/front_plaque_multibody/"
  mv -f "${STAGE_DIR}/plinth_tile_multibody"/*.stl "${OUT_DIR}/plinth_tile_multibody/"
  mv -f "${STAGE_DIR}/dr_sladic_multibody"/*.stl "${OUT_DIR}/dr_sladic_multibody/"
  rmdir "${STAGE_DIR}/individual_parts" "${STAGE_DIR}/win1_multibody" "${STAGE_DIR}/front_plaque_multibody" "${STAGE_DIR}/plinth_tile_multibody" "${STAGE_DIR}/dr_sladic_multibody"
fi
rmdir "${STAGE_DIR}"
echo "[SUCCESS] All ${PASS_COUNT} STLs saved to ${OUT_DIR}/"
