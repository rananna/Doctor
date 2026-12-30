#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SCAD_FILE="${SCRIPT_DIR}/dr_sladic_scale_v43_0.scad"
PRESET_FILE="${SCRIPT_DIR}/dr_sladic_scale_v43_0.json"
PRESET_NAME="Dr_Sladic_v43_0_Clean_Computer_Screen_FullSwing_PETG"
DRY_RUN=0
PLATES_ONLY=0

for arg in "$@"; do
  if [[ "$arg" == "--dry-run" ]]; then DRY_RUN=1
  elif [[ "$arg" == "--plates-only" ]]; then PLATES_ONLY=1
  elif [[ -f "$arg" ]]; then SCAD_FILE="$arg"
  else PRESET_NAME="$arg"
  fi
done

OUT_DIR="${SCRIPT_DIR}/STL_Export_v43_0_${PRESET_NAME}"
STAGE_DIR="${OUT_DIR}/_staging"
MANIFEST="${OUT_DIR}/export_manifest.txt"

if [[ ! -f "$SCAD_FILE" ]]; then echo "[ERROR] SCAD file not found: $SCAD_FILE" >&2; exit 1; fi

PRESET_ARGS=()
if [[ -f "$PRESET_FILE" ]]; then
  if ! grep -Fq "\"${PRESET_NAME}\"" "$PRESET_FILE"; then
    echo "[ERROR] Preset '${PRESET_NAME}' not found in ${PRESET_FILE}!" >&2
    exit 1
  fi
  PRESET_ARGS+=("-p" "$PRESET_FILE" "-P" "$PRESET_NAME")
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
  echo "[DRY-RUN] Preset     : $PRESET_NAME"
  echo "[DRY-RUN] Plates     : ${CORE_PLATES[*]}"
  echo "[DRY-RUN] Win1 Multi : ${WIN1_MULTIBODY[*]}"
  echo "[DRY-RUN] Plaque Mlt : ${PLAQUE_MULTIBODY[*]}"
  echo "[DRY-RUN] Tile Multi : ${TILE_MULTIBODY[*]}"
  exit 0
fi

rm -rf "$STAGE_DIR"
mkdir -p "${STAGE_DIR}/individual_parts" "${STAGE_DIR}/win1_multibody" "${STAGE_DIR}/front_plaque_multibody" "${STAGE_DIR}/plinth_tile_multibody" "${STAGE_DIR}/dr_sladic_multibody" "${OUT_DIR}/individual_parts" "${OUT_DIR}/win1_multibody" "${OUT_DIR}/front_plaque_multibody" "${OUT_DIR}/plinth_tile_multibody" "${OUT_DIR}/dr_sladic_multibody"
echo "Dr. Sladic Zero-Defect Heirloom Scale v43.0 — STL Export Manifest" > "$MANIFEST"

render_one() {
  local mode="$1" dest="$2" logf="${STAGE_DIR}/_last_render.log"
  echo "[RENDER] ${mode}.stl ..."
  "$OPENSCAD" "${BACKEND_ARGS[@]}" "${PRESET_ARGS[@]}" -o "$dest" -D "cli_view_mode=\"${mode}\"" -D 'cli_render_quality="export"' "$SCAD_FILE" >"$logf" 2>&1
  if grep -qi "ASSERT FAIL" "$logf"; then
    echo "[ASSERT FAIL] ${mode} tripped an OpenSCAD engineering guard!" >&2
    cat "$logf" >&2
    exit 1
  fi
  if ! grep -Fq "VIEW: ${mode}" "$logf"; then
    echo "[FAIL] ${mode} rendered the wrong view (expected VIEW: ${mode})!" >&2
    cat "$logf" >&2
    exit 1
  fi
  if [[ ! -f "$dest" ]]; then echo "[FAIL] ${dest} was not created!" >&2; exit 1; fi
  local sz; sz=$(wc -c < "$dest")
  if [[ "$sz" -lt 200 ]]; then echo "[FAIL] ${dest} too small" >&2; exit 1; fi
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
fi
rmdir "${STAGE_DIR}/individual_parts" "${STAGE_DIR}/win1_multibody" "${STAGE_DIR}/front_plaque_multibody" "${STAGE_DIR}/plinth_tile_multibody" "${STAGE_DIR}/dr_sladic_multibody" "${STAGE_DIR}"
echo "[SUCCESS] All 61 STLs saved to ${OUT_DIR}/"
