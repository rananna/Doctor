@echo off
setlocal EnableExtensions EnableDelayedExpansion

REM ============================================================================
REM Hardened Batch High-Res OpenSCAD STL Exporter -- Dr. Sladic Scale v43.0
REM Exports 8 Plates + 40 Parts + 5 Win1 + 3 Front Plaque + 3 Plinth Tile + 2 Support-Free Statue STLs (61 Total)!
REM Features: Preset JSON existence check, Issue #4419 hidden CLI overrides, exact VIEW match guard,
REM           Manifold auto-detect, assert() failure detection, atomic staging & export_manifest.txt!
REM Usage:
REM   EXPORT_STLS_WINDOWS.bat
REM   EXPORT_STLS_WINDOWS.bat --dry-run
REM   EXPORT_STLS_WINDOWS.bat --plates-only
REM   EXPORT_STLS_WINDOWS.bat dr_sladic_scale_v43_0_custom.scad --plates-only
REM   EXPORT_STLS_WINDOWS.bat Dr_Sladic_v43_0_Clean_Computer_Screen_Fixed_10deg_PETG
REM ============================================================================

set "SCRIPT_DIR=%~dp0"
set "SCAD_FILE=%SCRIPT_DIR%dr_sladic_scale_v43_0.scad"
set "PRESET_FILE=%SCRIPT_DIR%dr_sladic_scale_v43_0.json"
set "PRESET_NAME=Dr_Sladic_v43_0_Clean_Computer_Screen_FullSwing_PETG"
set "DRY_RUN=0"
set "PLATES_ONLY=0"
set "NO_PRESET=0"
set "CUSTOM_SCAD=0"
set "PRESET_EXPLICIT=0"
set "SCAD_STEM=dr_sladic_scale_v43_0"

:PARSE_ARGS
if "%~1"=="" goto ARGS_DONE
set "ARG=%~1"
if /I "!ARG!"=="--help" goto SHOW_HELP
if /I "!ARG!"=="-h" goto SHOW_HELP
if /I "!ARG!"=="--dry-run" (
    set "DRY_RUN=1"
    shift
    goto PARSE_ARGS
)
if /I "!ARG!"=="--plates-only" (
    set "PLATES_ONLY=1"
    shift
    goto PARSE_ARGS
)
if /I "!ARG!"=="--no-preset" (
    set "NO_PRESET=1"
    shift
    goto PARSE_ARGS
)
if "!ARG:~0,2!"=="--" (
    echo [ERROR] Unknown option: "!ARG!"
    echo [INFO] Run with --help to see supported options.
    exit /b 1
)
if /I "%~x1"==".scad" (
    if not exist "%~1" (
        echo [ERROR] SCAD file not found: "%~1"
        exit /b 1
    )
    set "SCAD_FILE=%~f1"
    set "SCAD_STEM=%~n1"
    set "CUSTOM_SCAD=1"
    shift
    goto PARSE_ARGS
)
if exist "%~1\" (
    echo [ERROR] Expected a .scad file or preset name, but got a directory: "%~1"
    exit /b 1
)
if exist "%~1" (
    set "SCAD_FILE=%~f1"
    set "SCAD_STEM=%~n1"
    set "CUSTOM_SCAD=1"
    shift
    goto PARSE_ARGS
)
set "PRESET_NAME=%~1"
set "PRESET_EXPLICIT=1"
shift
goto PARSE_ARGS

:SHOW_HELP
echo Usage: EXPORT_STLS_WINDOWS.bat [options] [custom.scad] [PresetName]
echo   --plates-only   Export only the 8 core build plates ^(skips 53 individual/multibody STLs^)
echo   --no-preset     Use baked-in SCAD parameters ^(auto-enabled when passing a custom .scad^)
echo   --dry-run       Verify OpenSCAD, preset, and target list without rendering
echo   --help, -h      Show this usage help
exit /b 0

:ARGS_DONE
if "%CUSTOM_SCAD%"=="1" if "%PRESET_EXPLICIT%"=="0" set "NO_PRESET=1"
if "%NO_PRESET%"=="1" (
    set "OUT_DIR=%SCRIPT_DIR%STL_Export_v43_0_%SCAD_STEM%"
) else (
    set "OUT_DIR=%SCRIPT_DIR%STL_Export_v43_0_%PRESET_NAME%"
)
set "STAGE_DIR=%OUT_DIR%\_staging"
set "MANIFEST=%OUT_DIR%\export_manifest.txt"

if not exist "%SCAD_FILE%" (
    echo [ERROR] SCAD file not found: "%SCAD_FILE%"
    exit /b 1
)

set "USE_PRESET=0"
if "%NO_PRESET%"=="1" (
    echo [INFO] Using baked-in parameters from "%SCAD_FILE%" ^(skipping JSON preset^).
) else if exist "%PRESET_FILE%" (
    findstr /C:"\"%PRESET_NAME%\": {" "%PRESET_FILE%" >nul 2>&1
    if errorlevel 1 (
        echo [ERROR] Preset "%PRESET_NAME%" not found in "%PRESET_FILE%"^!
        echo [INFO] Available presets:
        echo        - Dr_Sladic_v43_0_Clean_Computer_Screen_FullSwing_PETG
        echo        - Dr_Sladic_v43_0_Clean_Computer_Screen_Fixed_10deg_PETG
        echo        - Dr_Sladic_v43_0_Zero_Hardware_Fixed_PETG
        echo        - Fit_and_Insert_Test_Coupon
        exit /b 1
    )
    set "USE_PRESET=1"
    echo [INFO] Verified preset "%PRESET_NAME%" in dr_sladic_scale_v43_0.json
)

set "OPENSCAD="
for %%P in (
    "C:\Program Files\OpenSCAD (Nightly)\openscad.com"
    "C:\Program Files\OpenSCAD (Nightly)\openscad.exe"
    "openscad.com"
    "openscad.exe"
    "C:\Program Files\OpenSCAD\openscad.com"
    "C:\Program Files\OpenSCAD\openscad.exe"
    "C:\Program Files (x86)\OpenSCAD\openscad.com"
    "C:\Program Files (x86)\OpenSCAD\openscad.exe"
) do (
    if not defined OPENSCAD (
        if "%%~dpP"=="" where "%%~P" >nul 2>&1 && set "OPENSCAD=%%~P"
        if not defined OPENSCAD if exist %%P set "OPENSCAD=%%~P"
    )
)

if not defined OPENSCAD (
    echo [ERROR] OpenSCAD not found. Install OpenSCAD 2021.01+ or Nightly first.
    exit /b 1
)

set "BACKEND_FLAG="
"%OPENSCAD%" --help 2>&1 | findstr /I /C:"manifold" >nul 2>&1
if !ERRORLEVEL!==0 (
    set "BACKEND_FLAG=--backend=Manifold"
    echo [INFO] Detected Manifold CSG backend support ^(fast mode enabled^).
) else (
    echo [INFO] Using standard CGAL backend ^(OpenSCAD 2021.01+^).
)

set "CORE_PLATES=fit_and_insert_test plate_navy_base_column plate_gold_a_structural plate_gold_b_precision plate_white_plinth_and_tile_020mm plate_white_sculpture_012mm plate_gold_c_pinstripe plate_grey_browser_flat_kit"
set "INDIVIDUAL_PARTS=part_base_only part_base_ballast_cover part_fluted_column part_column_base_ring_gold part_front_plaque part_plaque_gold_bezel part_capital_collar part_fulcrum_saddle part_saddle_dial_insert_navy part_saddle_finial part_arched_beam part_lyre_hangers part_octagonal_pans part_axle_hardware_gold part_browser_carrier part_browser_windows_flat part_dr_plinth_body part_dr_plinth_gold_bezel part_dr_plinth_name_tile part_base_gold_pinstripe part_rear_plaque_navy part_rear_plaque_gold_bezel part_plinth_gold_ring part_dr_sladic_statue_complete part_landing_pads_gold part_left_pan_marble_coaster part_bun_feet_gold part_browser_gold_ring part_apothecary_weights_gold part_deck_stringing_gold part_bullseye_bezel_gold part_side_escutcheons_gold part_pivot_cabochons_navy part_pan_rosettes_gold part_trim_thumbwheels_gold part_rear_acorn_caps_gold part_weight_tray_navy part_popup_card_white part_monitor_frame_slate part_monitor_screen_plate"
set "WIN1_MULTIBODY=part_win1_body_grey part_win1_chrome_navy part_win1_dot_red part_win1_dot_amber part_win1_dot_green"
set "PLAQUE_MULTIBODY=part_front_plaque_body part_front_plaque_text part_front_plaque_border"
set "TILE_MULTIBODY=part_dr_plinth_tile_body part_dr_plinth_tile_text part_dr_plinth_tile_border"
set "DOC_MULTIBODY=part_dr_sladic_pad_marble part_dr_sladic_statue_ivory"

if "%USE_PRESET%"=="1" (
    set "PRESET_LABEL=%PRESET_NAME%"
) else (
    set "PRESET_LABEL=none ^(baked-in SCAD parameters^)"
)

if "%DRY_RUN%"=="1" (
    echo [DRY-RUN] OpenSCAD   : "%OPENSCAD%" %BACKEND_FLAG%
    echo [DRY-RUN] SCAD       : "%SCAD_FILE%"
    echo [DRY-RUN] Preset     : !PRESET_LABEL! ^(UsePreset=%USE_PRESET%^)
    echo [DRY-RUN] PlatesOnly : %PLATES_ONLY%
    echo [DRY-RUN] Out Dir    : "%OUT_DIR%"
    echo [DRY-RUN] Plates     : %CORE_PLATES%
    if "%PLATES_ONLY%"=="0" (
        echo [DRY-RUN] Parts      : %INDIVIDUAL_PARTS%
        echo [DRY-RUN] Win1 Multi : %WIN1_MULTIBODY%
        echo [DRY-RUN] Plaque Mlt : %PLAQUE_MULTIBODY%
        echo [DRY-RUN] Tile Multi : %TILE_MULTIBODY%
        echo [DRY-RUN] Doc Multi  : %DOC_MULTIBODY%
    )
    exit /b 0
)

if not exist "%OUT_DIR%" mkdir "%OUT_DIR%"
if exist "%STAGE_DIR%" rmdir /s /q "%STAGE_DIR%"
mkdir "%STAGE_DIR%"
if "%PLATES_ONLY%"=="0" (
    mkdir "%STAGE_DIR%\individual_parts"
    mkdir "%STAGE_DIR%\win1_multibody"
    mkdir "%STAGE_DIR%\front_plaque_multibody"
    mkdir "%STAGE_DIR%\plinth_tile_multibody"
    mkdir "%STAGE_DIR%\dr_sladic_multibody"
)

echo Dr. Sladic Zero-Defect Heirloom Scale v43.0 -- STL Export Manifest > "%MANIFEST%"
echo Date    : %DATE% %TIME% >> "%MANIFEST%"
echo SCAD    : %SCAD_FILE% >> "%MANIFEST%"
echo Preset  : !PRESET_LABEL! >> "%MANIFEST%"
echo Mode    : PlatesOnly=%PLATES_ONLY% >> "%MANIFEST%"
echo Engine  : %OPENSCAD% %BACKEND_FLAG% >> "%MANIFEST%"
echo -------------------------------------------------------------------------- >> "%MANIFEST%"

set "FAIL_COUNT=0"
set "PASS_COUNT=0"

for %%M in (%CORE_PLATES%) do call :RENDER_ONE "%%M" "%STAGE_DIR%\%%M.stl" "%%M.stl"
if "%PLATES_ONLY%"=="0" (
    for %%M in (%INDIVIDUAL_PARTS%) do call :RENDER_ONE "%%M" "%STAGE_DIR%\individual_parts\%%M.stl" "individual_parts\%%M.stl"
    for %%M in (%WIN1_MULTIBODY%) do call :RENDER_ONE "%%M" "%STAGE_DIR%\win1_multibody\%%M.stl" "win1_multibody\%%M.stl"
    for %%M in (%PLAQUE_MULTIBODY%) do call :RENDER_ONE "%%M" "%STAGE_DIR%\front_plaque_multibody\%%M.stl" "front_plaque_multibody\%%M.stl"
    for %%M in (%TILE_MULTIBODY%) do call :RENDER_ONE "%%M" "%STAGE_DIR%\plinth_tile_multibody\%%M.stl" "plinth_tile_multibody\%%M.stl"
    for %%M in (%DOC_MULTIBODY%) do call :RENDER_ONE "%%M" "%STAGE_DIR%\dr_sladic_multibody\%%M.stl" "dr_sladic_multibody\%%M.stl"
)

if !FAIL_COUNT! GTR 0 (
    echo [ERROR] !FAIL_COUNT! export^(s^) failed ^(!PASS_COUNT! passed^). Staging preserved at "%STAGE_DIR%".
    exit /b 1
)

set "COPY_ERR=0"
xcopy /Y /Q "%STAGE_DIR%\*.stl" "%OUT_DIR%\" >nul || set "COPY_ERR=1"
if "%PLATES_ONLY%"=="0" (
    if not exist "%OUT_DIR%\individual_parts" mkdir "%OUT_DIR%\individual_parts"
    if not exist "%OUT_DIR%\win1_multibody" mkdir "%OUT_DIR%\win1_multibody"
    if not exist "%OUT_DIR%\front_plaque_multibody" mkdir "%OUT_DIR%\front_plaque_multibody"
    if not exist "%OUT_DIR%\plinth_tile_multibody" mkdir "%OUT_DIR%\plinth_tile_multibody"
    if not exist "%OUT_DIR%\dr_sladic_multibody" mkdir "%OUT_DIR%\dr_sladic_multibody"
    xcopy /Y /Q "%STAGE_DIR%\individual_parts\*.stl" "%OUT_DIR%\individual_parts\" >nul || set "COPY_ERR=1"
    xcopy /Y /Q "%STAGE_DIR%\win1_multibody\*.stl" "%OUT_DIR%\win1_multibody\" >nul || set "COPY_ERR=1"
    xcopy /Y /Q "%STAGE_DIR%\front_plaque_multibody\*.stl" "%OUT_DIR%\front_plaque_multibody\" >nul || set "COPY_ERR=1"
    xcopy /Y /Q "%STAGE_DIR%\plinth_tile_multibody\*.stl" "%OUT_DIR%\plinth_tile_multibody\" >nul || set "COPY_ERR=1"
    xcopy /Y /Q "%STAGE_DIR%\dr_sladic_multibody\*.stl" "%OUT_DIR%\dr_sladic_multibody\" >nul || set "COPY_ERR=1"
)
if "!COPY_ERR!"=="1" (
    echo [ERROR] Could not copy one or more STLs into "%OUT_DIR%" ^(close locked files in slicer^). Staging preserved at "%STAGE_DIR%".
    exit /b 1
)
rmdir /s /q "%STAGE_DIR%"

echo [SUCCESS] All !PASS_COUNT! STLs verified and saved to: "%OUT_DIR%"
exit /b 0

:RENDER_ONE
set "R_MODE=%~1"
set "R_DEST=%~2"
set "R_LABEL=%~3"
set "R_LOG=%STAGE_DIR%\_last_render.log"
echo [RENDER] !R_LABEL! ...
if "%USE_PRESET%"=="1" (
    "%OPENSCAD%" %BACKEND_FLAG% -p "%PRESET_FILE%" -P "%PRESET_NAME%" -o "!R_DEST!" -D "cli_view_mode=\"!R_MODE!\"" -D "cli_render_quality=\"export\"" "%SCAD_FILE%" >"!R_LOG!" 2>&1
) else (
    "%OPENSCAD%" %BACKEND_FLAG% -o "!R_DEST!" -D "cli_view_mode=\"!R_MODE!\"" -D "cli_render_quality=\"export\"" "%SCAD_FILE%" >"!R_LOG!" 2>&1
)
set "R_ERR=!ERRORLEVEL!"
findstr /I /C:"ASSERT FAIL" "!R_LOG!" >nul 2>&1
if !ERRORLEVEL!==0 (
    echo [ASSERT FAIL] !R_LABEL! tripped an OpenSCAD engineering guard^!
    type "!R_LOG!"
    set /a FAIL_COUNT+=1
    exit /b 0
)
if !R_ERR! NEQ 0 (
    echo [FAIL] !R_LABEL! exited with code !R_ERR!
    type "!R_LOG!"
    set /a FAIL_COUNT+=1
    exit /b 0
)
findstr /C:"VIEW: !R_MODE!\"" "!R_LOG!" >nul 2>&1
if !ERRORLEVEL! NEQ 0 (
    echo [FAIL] !R_LABEL! rendered the wrong view ^(expected VIEW: !R_MODE!^)^!
    type "!R_LOG!"
    set /a FAIL_COUNT+=1
    exit /b 0
)
if not exist "!R_DEST!" (
    echo [FAIL] !R_LABEL! was not created by OpenSCAD^!
    set /a FAIL_COUNT+=1
    exit /b 0
)
set "FSIZE=0"
for %%F in ("!R_DEST!") do set "FSIZE=%%~zF"
if !FSIZE! LSS 200 (
    echo [FAIL] !R_LABEL! produced an empty STL ^(!FSIZE! bytes^)
    set /a FAIL_COUNT+=1
) else (
    set /a PASS_COUNT+=1
    echo [PASS] !R_LABEL! ^(!FSIZE! bytes^)
    echo [PASS] !R_LABEL! : !FSIZE! bytes >> "%MANIFEST%"
)
exit /b 0
