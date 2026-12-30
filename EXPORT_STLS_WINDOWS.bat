@echo off
setlocal EnableExtensions EnableDelayedExpansion

REM ============================================================================
REM Interactive & Batch High-Res OpenSCAD STL Exporter -- Dr. Sladic Scale v43.0
REM Exports up to 61 STLs: 1 Fit Coupon + 7 Build Plates + 40 Parts + 13 Multi-Color STLs!
REM Features: Interactive menu (when run with no args or --menu), preset switcher,
REM           Issue #4419 hidden CLI overrides, even-quote exact VIEW guard,
REM           Manifold auto-detect, assert() detection, atomic staging & manifest.
REM Usage:
REM   EXPORT_STLS_WINDOWS.bat                       (opens interactive menu)
REM   EXPORT_STLS_WINDOWS.bat --recommended         (8 plates + 13 multi-color = 21 STLs)
REM   EXPORT_STLS_WINDOWS.bat --plates-only         (8 core plates only)
REM   EXPORT_STLS_WINDOWS.bat --multibody-only      (13 multi-color STLs only)
REM   EXPORT_STLS_WINDOWS.bat --parts-only          (40 individual parts only)
REM   EXPORT_STLS_WINDOWS.bat --coupon-only         (1 calibration coupon STL only)
REM   EXPORT_STLS_WINDOWS.bat --all                 (all 61 STLs non-interactively)
REM   EXPORT_STLS_WINDOWS.bat --dry-run [options]   (preview without rendering)
REM   EXPORT_STLS_WINDOWS.bat custom.scad --plates-only
REM ============================================================================

set "SCRIPT_DIR=%~dp0"
set "DEFAULT_SCAD=%SCRIPT_DIR%dr_sladic_scale_v43_0.scad"
set "SCAD_FILE=%DEFAULT_SCAD%"
set "PRESET_FILE=%SCRIPT_DIR%dr_sladic_scale_v43_0.json"
set "PRESET_NAME=Dr_Sladic_v43_0_Clean_Computer_Screen_FullSwing_PETG"
set "SCAD_STEM=dr_sladic_scale_v43_0"

set "DRY_RUN=0"
set "NO_PRESET=0"
set "CUSTOM_SCAD=0"
set "PRESET_EXPLICIT=0"
set "HAS_ARGS=0"
set "FORCE_MENU=0"
set "SCOPE_SET=0"

set "DO_COUPON=1"
set "DO_PLATES=1"
set "DO_PARTS=1"
set "DO_MULTIBODY=1"
set "SCOPE_LABEL=Complete Full Kit (61 STLs)"

set "FIT_COUPON=fit_and_insert_test"
set "BUILD_PLATES=plate_navy_base_column plate_gold_a_structural plate_gold_b_precision plate_white_plinth_and_tile_020mm plate_white_sculpture_012mm plate_gold_c_pinstripe plate_grey_browser_flat_kit"
set "CORE_PLATES=%FIT_COUPON% %BUILD_PLATES%"
set "INDIVIDUAL_PARTS=part_base_only part_base_ballast_cover part_fluted_column part_column_base_ring_gold part_front_plaque part_plaque_gold_bezel part_capital_collar part_fulcrum_saddle part_saddle_dial_insert_navy part_saddle_finial part_arched_beam part_lyre_hangers part_octagonal_pans part_axle_hardware_gold part_browser_carrier part_browser_windows_flat part_dr_plinth_body part_dr_plinth_gold_bezel part_dr_plinth_name_tile part_base_gold_pinstripe part_rear_plaque_navy part_rear_plaque_gold_bezel part_plinth_gold_ring part_dr_sladic_statue_complete part_landing_pads_gold part_left_pan_marble_coaster part_bun_feet_gold part_browser_gold_ring part_apothecary_weights_gold part_deck_stringing_gold part_bullseye_bezel_gold part_side_escutcheons_gold part_pivot_cabochons_navy part_pan_rosettes_gold part_trim_thumbwheels_gold part_rear_acorn_caps_gold part_weight_tray_navy part_popup_card_white part_monitor_frame_slate part_monitor_screen_plate"
set "WIN1_MULTIBODY=part_win1_body_grey part_win1_chrome_navy part_win1_dot_red part_win1_dot_amber part_win1_dot_green"
set "PLAQUE_MULTIBODY=part_front_plaque_body part_front_plaque_text part_front_plaque_border"
set "TILE_MULTIBODY=part_dr_plinth_tile_body part_dr_plinth_tile_text part_dr_plinth_tile_border"
set "DOC_MULTIBODY=part_dr_sladic_pad_marble part_dr_sladic_statue_ivory"

:PARSE_ARGS
if "%~1"=="" goto ARGS_DONE
set "HAS_ARGS=1"
set "ARG=%~1"
if /I "!ARG!"=="--help" goto SHOW_HELP
if /I "!ARG!"=="-h" goto SHOW_HELP
if /I "!ARG!"=="--menu" (
    set "FORCE_MENU=1"
    shift
    goto PARSE_ARGS
)
if /I "!ARG!"=="--dry-run" (
    set "DRY_RUN=1"
    shift
    goto PARSE_ARGS
)
if /I "!ARG!"=="--all" (
    set "DO_COUPON=1"
    set "DO_PLATES=1"
    set "DO_PARTS=1"
    set "DO_MULTIBODY=1"
    set "SCOPE_SET=1"
    set "SCOPE_LABEL=Complete Full Kit (61 STLs)"
    shift
    goto PARSE_ARGS
)
if /I "!ARG!"=="--recommended" (
    set "DO_COUPON=1"
    set "DO_PLATES=1"
    set "DO_PARTS=0"
    set "DO_MULTIBODY=1"
    set "SCOPE_SET=1"
    set "SCOPE_LABEL=Recommended Print Kit: 8 Plates + 4 Multi-Color Folders (21 STLs)"
    shift
    goto PARSE_ARGS
)
if /I "!ARG!"=="--plates-only" (
    set "DO_COUPON=1"
    set "DO_PLATES=1"
    set "DO_PARTS=0"
    set "DO_MULTIBODY=0"
    set "SCOPE_SET=1"
    set "SCOPE_LABEL=Core Build Plates Only (8 STLs)"
    shift
    goto PARSE_ARGS
)
if /I "!ARG!"=="--multibody-only" (
    set "DO_COUPON=0"
    set "DO_PLATES=0"
    set "DO_PARTS=0"
    set "DO_MULTIBODY=1"
    set "SCOPE_SET=1"
    set "SCOPE_LABEL=Multi-Color / Dual-Nozzle Folders Only (13 STLs)"
    shift
    goto PARSE_ARGS
)
if /I "!ARG!"=="--parts-only" (
    set "DO_COUPON=0"
    set "DO_PLATES=0"
    set "DO_PARTS=1"
    set "DO_MULTIBODY=0"
    set "SCOPE_SET=1"
    set "SCOPE_LABEL=Individual Parts Only (40 STLs)"
    shift
    goto PARSE_ARGS
)
if /I "!ARG!"=="--coupon-only" (
    set "DO_COUPON=1"
    set "DO_PLATES=0"
    set "DO_PARTS=0"
    set "DO_MULTIBODY=0"
    set "SCOPE_SET=1"
    set "SCOPE_LABEL=Fit & Insert Calibration Coupon Only (1 STL)"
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
echo   ^(no arguments^)   Launch interactive menu to choose what to export
echo   --menu           Launch interactive menu ^(even when passing custom.scad/PresetName^)
echo   --recommended    Export 8 core plates + 4 multi-color folders ^(21 STLs^)
echo   --plates-only    Export only the 8 core build plates ^(fit coupon + 7 plates^)
echo   --multibody-only Export only the 4 multi-color/dual-nozzle folders ^(13 STLs^)
echo   --parts-only     Export only the 40 individual parts in individual_parts\
echo   --coupon-only    Export only fit_and_insert_test.stl ^(1 STL^)
echo   --all            Export all 61 STLs non-interactively
echo   --no-preset      Use baked-in SCAD parameters ^(auto-enabled for custom .scad^)
echo   --dry-run        Verify OpenSCAD, preset, and target list without rendering
echo   --help, -h       Show this usage help
exit /b 0

:ARGS_DONE
set "INTERACTIVE=0"
if "%HAS_ARGS%"=="0" set "INTERACTIVE=1"
if "%FORCE_MENU%"=="1" set "INTERACTIVE=1"

if "%CUSTOM_SCAD%"=="1" if "%PRESET_EXPLICIT%"=="0" set "NO_PRESET=1"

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
        if /I "%%~nxP"=="%%~P" where "%%~P" >nul 2>&1 && set "OPENSCAD=%%~P"
        if not defined OPENSCAD if exist %%P set "OPENSCAD=%%~P"
    )
)

if not defined OPENSCAD (
    echo [ERROR] OpenSCAD not found. Install OpenSCAD 2021.01+ or Nightly first.
    if "%INTERACTIVE%"=="1" pause
    exit /b 1
)

set "BACKEND_FLAG="
"%OPENSCAD%" --help 2>&1 | findstr /I /C:"manifold" >nul 2>&1
if !ERRORLEVEL!==0 (
    set "BACKEND_FLAG=--backend=Manifold"
    set "ENGINE_DESC=Manifold CSG (fast mode)"
) else (
    set "ENGINE_DESC=Standard CGAL (OpenSCAD 2021.01+)"
)

if "%INTERACTIVE%"=="1" goto MAIN_MENU
goto VALIDATE_AND_RUN

:MAIN_MENU
call :REFRESH_PRESET_LABEL
echo.
echo ==========================================================================
echo  DR. SLADIC APOTHECARY SCALE v43.0 -- INTERACTIVE STL EXPORTER
echo ==========================================================================
echo  SCAD   : %SCAD_FILE%
echo  Preset : !PRESET_LABEL!
echo  Engine : %OPENSCAD% (!ENGINE_DESC!)
echo --------------------------------------------------------------------------
echo  Choose what to export:
echo    [1] Recommended Print Kit: 8 Core Plates + 4 Multi-Color Folders ^(21 STLs^)
echo    [2] Core Build Plates Only ^(8 STLs: Fit Coupon + 7 Build Plates^)
echo    [3] Multi-Color / Dual-Nozzle Folders Only ^(13 STLs: LCD, Plaque, Tile, Statue^)
echo    [4] Individual Parts Only ^(40 STLs in individual_parts\^)
echo    [5] Fit ^& Insert Calibration Coupon Only ^(1 STL: fit_and_insert_test.stl^)
echo    [6] Complete Full Kit -- Everything ^(61 STLs^)
echo    [7] Change Preset or Select a Custom .scad File
echo    [8] Dry-Run Preview ^(verify settings ^& list files without rendering^)
echo    [0] Exit
echo --------------------------------------------------------------------------
set "CHOICE="
set /p "CHOICE=Enter your choice [0-8]: "
if "!CHOICE!"=="0" exit /b 0
if "!CHOICE!"=="1" (
    set "DRY_RUN=0"
    set "DO_COUPON=1"
    set "DO_PLATES=1"
    set "DO_PARTS=0"
    set "DO_MULTIBODY=1"
    set "SCOPE_LABEL=Recommended Print Kit: 8 Plates + 4 Multi-Color Folders (21 STLs)"
    goto VALIDATE_AND_RUN
)
if "!CHOICE!"=="2" (
    set "DRY_RUN=0"
    set "DO_COUPON=1"
    set "DO_PLATES=1"
    set "DO_PARTS=0"
    set "DO_MULTIBODY=0"
    set "SCOPE_LABEL=Core Build Plates Only (8 STLs)"
    goto VALIDATE_AND_RUN
)
if "!CHOICE!"=="3" (
    set "DRY_RUN=0"
    set "DO_COUPON=0"
    set "DO_PLATES=0"
    set "DO_PARTS=0"
    set "DO_MULTIBODY=1"
    set "SCOPE_LABEL=Multi-Color / Dual-Nozzle Folders Only (13 STLs)"
    goto VALIDATE_AND_RUN
)
if "!CHOICE!"=="4" (
    set "DRY_RUN=0"
    set "DO_COUPON=0"
    set "DO_PLATES=0"
    set "DO_PARTS=1"
    set "DO_MULTIBODY=0"
    set "SCOPE_LABEL=Individual Parts Only (40 STLs)"
    goto VALIDATE_AND_RUN
)
if "!CHOICE!"=="5" (
    set "DRY_RUN=0"
    set "DO_COUPON=1"
    set "DO_PLATES=0"
    set "DO_PARTS=0"
    set "DO_MULTIBODY=0"
    set "SCOPE_LABEL=Fit & Insert Calibration Coupon Only (1 STL)"
    goto VALIDATE_AND_RUN
)
if "!CHOICE!"=="6" (
    set "DRY_RUN=0"
    set "DO_COUPON=1"
    set "DO_PLATES=1"
    set "DO_PARTS=1"
    set "DO_MULTIBODY=1"
    set "SCOPE_LABEL=Complete Full Kit (61 STLs)"
    goto VALIDATE_AND_RUN
)
if "!CHOICE!"=="7" goto PRESET_MENU
if "!CHOICE!"=="8" (
    set "DRY_RUN=1"
    set "DO_COUPON=1"
    set "DO_PLATES=1"
    set "DO_PARTS=1"
    set "DO_MULTIBODY=1"
    set "SCOPE_LABEL=Dry-Run Preview (All 61 STLs)"
    goto VALIDATE_AND_RUN
)
echo [WARN] Invalid choice "!CHOICE!". Please enter a number from 0 to 8.
goto MAIN_MENU

:PRESET_MENU
echo.
echo --------------------------------------------------------------------------
echo  Select Build Preset or Custom .scad:
echo    [1] Dr_Sladic_v43_0_Clean_Computer_Screen_FullSwing_PETG  ^(Default Pivoting^)
echo    [2] Dr_Sladic_v43_0_Clean_Computer_Screen_Fixed_10deg_PETG ^(Fixed 10 deg^)
echo    [3] Dr_Sladic_v43_0_Zero_Hardware_Fixed_PETG               ^(Zero Metal^)
echo    [4] Fit_and_Insert_Test_Coupon                             ^(Fit Gauge^)
echo    [5] Use a Custom Configured .scad File ^(baked-in parameters^)
echo    [0] Back to Main Menu
echo --------------------------------------------------------------------------
set "PCHOICE="
set /p "PCHOICE=Choose preset [0-5]: "
if "!PCHOICE!"=="0" goto MAIN_MENU
if "!PCHOICE!"=="1" (
    set "SCAD_FILE=%DEFAULT_SCAD%"
    set "SCAD_STEM=dr_sladic_scale_v43_0"
    set "PRESET_NAME=Dr_Sladic_v43_0_Clean_Computer_Screen_FullSwing_PETG"
    set "NO_PRESET=0"
    set "CUSTOM_SCAD=0"
    goto MAIN_MENU
)
if "!PCHOICE!"=="2" (
    set "SCAD_FILE=%DEFAULT_SCAD%"
    set "SCAD_STEM=dr_sladic_scale_v43_0"
    set "PRESET_NAME=Dr_Sladic_v43_0_Clean_Computer_Screen_Fixed_10deg_PETG"
    set "NO_PRESET=0"
    set "CUSTOM_SCAD=0"
    goto MAIN_MENU
)
if "!PCHOICE!"=="3" (
    set "SCAD_FILE=%DEFAULT_SCAD%"
    set "SCAD_STEM=dr_sladic_scale_v43_0"
    set "PRESET_NAME=Dr_Sladic_v43_0_Zero_Hardware_Fixed_PETG"
    set "NO_PRESET=0"
    set "CUSTOM_SCAD=0"
    goto MAIN_MENU
)
if "!PCHOICE!"=="4" (
    set "SCAD_FILE=%DEFAULT_SCAD%"
    set "SCAD_STEM=dr_sladic_scale_v43_0"
    set "PRESET_NAME=Fit_and_Insert_Test_Coupon"
    set "NO_PRESET=0"
    set "CUSTOM_SCAD=0"
    goto MAIN_MENU
)
if "!PCHOICE!"=="5" goto PRESET_CUSTOM
echo [WARN] Invalid choice "!PCHOICE!".
goto PRESET_MENU

:PRESET_CUSTOM
set "CUSTOM_IN="
set /p "CUSTOM_IN=Enter path or filename of custom .scad (e.g. dr_sladic_scale_v43_0_custom.scad): "
if not defined CUSTOM_IN goto PRESET_MENU
set "CUSTOM_IN=!CUSTOM_IN:"=!"
if not defined CUSTOM_IN goto PRESET_MENU
if not exist "!CUSTOM_IN!" (
    if exist "%SCRIPT_DIR%!CUSTOM_IN!" set "CUSTOM_IN=%SCRIPT_DIR%!CUSTOM_IN!"
)
if exist "!CUSTOM_IN!\" (
    echo [ERROR] Expected a .scad file, but got a directory: "!CUSTOM_IN!"
    goto PRESET_MENU
)
if not exist "!CUSTOM_IN!" (
    echo [ERROR] File not found: "!CUSTOM_IN!"
    goto PRESET_MENU
)
for %%F in ("!CUSTOM_IN!") do (
    set "SCAD_FILE=%%~fF"
    set "SCAD_STEM=%%~nF"
)
set "NO_PRESET=1"
set "CUSTOM_SCAD=1"
set "PRESET_EXPLICIT=0"
goto MAIN_MENU

:REFRESH_PRESET_LABEL
if "%NO_PRESET%"=="1" (
    set "PRESET_LABEL=none (baked-in SCAD parameters)"
) else (
    set "PRESET_LABEL=%PRESET_NAME%"
)
exit /b 0

:VALIDATE_AND_RUN
if "%NO_PRESET%"=="1" (
    set "OUT_DIR=%SCRIPT_DIR%STL_Export_v43_0_%SCAD_STEM%"
) else (
    set "OUT_DIR=%SCRIPT_DIR%STL_Export_v43_0_%PRESET_NAME%"
)
set "STAGE_DIR=%OUT_DIR%\_staging"
set "MANIFEST=%OUT_DIR%\export_manifest.txt"

if not exist "%SCAD_FILE%" (
    echo [ERROR] SCAD file not found: "%SCAD_FILE%"
    if "%INTERACTIVE%"=="1" goto POST_RUN_PROMPT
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
        if "%INTERACTIVE%"=="1" goto POST_RUN_PROMPT
        exit /b 1
    )
    set "USE_PRESET=1"
    echo [INFO] Verified preset "%PRESET_NAME%" in dr_sladic_scale_v43_0.json
) else (
    if "%PRESET_EXPLICIT%"=="1" (
        echo [ERROR] Preset file not found: "%PRESET_FILE%"
        if "%INTERACTIVE%"=="1" goto POST_RUN_PROMPT
        exit /b 1
    )
    echo [WARN] Preset file not found: "%PRESET_FILE%" -- using baked-in SCAD parameters.
    set "NO_PRESET=1"
    set "OUT_DIR=%SCRIPT_DIR%STL_Export_v43_0_%SCAD_STEM%"
    set "STAGE_DIR=!OUT_DIR!\_staging"
    set "MANIFEST=!OUT_DIR!\export_manifest.txt"
)
call :REFRESH_PRESET_LABEL
echo [INFO] Engine : !ENGINE_DESC!
echo [INFO] Scope  : !SCOPE_LABEL!

if "%DRY_RUN%"=="1" (
    echo [DRY-RUN] OpenSCAD   : "%OPENSCAD%" %BACKEND_FLAG%
    echo [DRY-RUN] SCAD       : "%SCAD_FILE%"
    echo [DRY-RUN] Preset     : !PRESET_LABEL! ^(UsePreset=%USE_PRESET%^)
    echo [DRY-RUN] Scope      : Coupon=%DO_COUPON% Plates=%DO_PLATES% MultiBody=%DO_MULTIBODY% Parts=%DO_PARTS%
    echo [DRY-RUN] Out Dir    : "%OUT_DIR%"
    if "%DO_COUPON%"=="1" echo [DRY-RUN] Fit Coupon : %FIT_COUPON%
    if "%DO_PLATES%"=="1" echo [DRY-RUN] Plates     : %BUILD_PLATES%
    if "%DO_MULTIBODY%"=="1" (
        echo [DRY-RUN] Win1 Multi : %WIN1_MULTIBODY%
        echo [DRY-RUN] Plaque Mlt : %PLAQUE_MULTIBODY%
        echo [DRY-RUN] Tile Multi : %TILE_MULTIBODY%
        echo [DRY-RUN] Doc Multi  : %DOC_MULTIBODY%
    )
    if "%DO_PARTS%"=="1" echo [DRY-RUN] Parts      : %INDIVIDUAL_PARTS%
    if "%INTERACTIVE%"=="1" goto POST_RUN_PROMPT
    exit /b 0
)

if not exist "%OUT_DIR%" mkdir "%OUT_DIR%"
if exist "%STAGE_DIR%" rmdir /s /q "%STAGE_DIR%"
mkdir "%STAGE_DIR%"
if "%DO_PARTS%"=="1" mkdir "%STAGE_DIR%\individual_parts"
if "%DO_MULTIBODY%"=="1" (
    mkdir "%STAGE_DIR%\win1_multibody"
    mkdir "%STAGE_DIR%\front_plaque_multibody"
    mkdir "%STAGE_DIR%\plinth_tile_multibody"
    mkdir "%STAGE_DIR%\dr_sladic_multibody"
)

echo Dr. Sladic Zero-Defect Heirloom Scale v43.0 -- STL Export Manifest > "%MANIFEST%"
echo Date    : %DATE% %TIME% >> "%MANIFEST%"
echo SCAD    : %SCAD_FILE% >> "%MANIFEST%"
echo Preset  : !PRESET_LABEL! >> "%MANIFEST%"
echo Scope   : !SCOPE_LABEL! >> "%MANIFEST%"
echo Engine  : %OPENSCAD% %BACKEND_FLAG% >> "%MANIFEST%"
echo -------------------------------------------------------------------------- >> "%MANIFEST%"

set "FAIL_COUNT=0"
set "PASS_COUNT=0"

if "%DO_COUPON%"=="1" (
    for %%M in (%FIT_COUPON%) do call :RENDER_ONE "%%M" "%STAGE_DIR%\%%M.stl" "%%M.stl"
)
if "%DO_PLATES%"=="1" (
    for %%M in (%BUILD_PLATES%) do call :RENDER_ONE "%%M" "%STAGE_DIR%\%%M.stl" "%%M.stl"
)
if "%DO_MULTIBODY%"=="1" (
    for %%M in (%WIN1_MULTIBODY%) do call :RENDER_ONE "%%M" "%STAGE_DIR%\win1_multibody\%%M.stl" "win1_multibody\%%M.stl"
    for %%M in (%PLAQUE_MULTIBODY%) do call :RENDER_ONE "%%M" "%STAGE_DIR%\front_plaque_multibody\%%M.stl" "front_plaque_multibody\%%M.stl"
    for %%M in (%TILE_MULTIBODY%) do call :RENDER_ONE "%%M" "%STAGE_DIR%\plinth_tile_multibody\%%M.stl" "plinth_tile_multibody\%%M.stl"
    for %%M in (%DOC_MULTIBODY%) do call :RENDER_ONE "%%M" "%STAGE_DIR%\dr_sladic_multibody\%%M.stl" "dr_sladic_multibody\%%M.stl"
)
if "%DO_PARTS%"=="1" (
    for %%M in (%INDIVIDUAL_PARTS%) do call :RENDER_ONE "%%M" "%STAGE_DIR%\individual_parts\%%M.stl" "individual_parts\%%M.stl"
)

if !FAIL_COUNT! GTR 0 (
    echo [ERROR] !FAIL_COUNT! export^(s^) failed ^(!PASS_COUNT! passed^). Staging preserved at "%STAGE_DIR%".
    if "%INTERACTIVE%"=="1" goto POST_RUN_PROMPT
    exit /b 1
)

set "COPY_ERR=0"
set "HAS_ROOT_STL=0"
if "%DO_COUPON%"=="1" set "HAS_ROOT_STL=1"
if "%DO_PLATES%"=="1" set "HAS_ROOT_STL=1"
if "!HAS_ROOT_STL!"=="1" (
    xcopy /Y /Q "%STAGE_DIR%\*.stl" "%OUT_DIR%\" >nul || set "COPY_ERR=1"
)
if "%DO_PARTS%"=="1" (
    if not exist "%OUT_DIR%\individual_parts" mkdir "%OUT_DIR%\individual_parts"
    xcopy /Y /Q "%STAGE_DIR%\individual_parts\*.stl" "%OUT_DIR%\individual_parts\" >nul || set "COPY_ERR=1"
)
if "%DO_MULTIBODY%"=="1" (
    if not exist "%OUT_DIR%\win1_multibody" mkdir "%OUT_DIR%\win1_multibody"
    if not exist "%OUT_DIR%\front_plaque_multibody" mkdir "%OUT_DIR%\front_plaque_multibody"
    if not exist "%OUT_DIR%\plinth_tile_multibody" mkdir "%OUT_DIR%\plinth_tile_multibody"
    if not exist "%OUT_DIR%\dr_sladic_multibody" mkdir "%OUT_DIR%\dr_sladic_multibody"
    xcopy /Y /Q "%STAGE_DIR%\win1_multibody\*.stl" "%OUT_DIR%\win1_multibody\" >nul || set "COPY_ERR=1"
    xcopy /Y /Q "%STAGE_DIR%\front_plaque_multibody\*.stl" "%OUT_DIR%\front_plaque_multibody\" >nul || set "COPY_ERR=1"
    xcopy /Y /Q "%STAGE_DIR%\plinth_tile_multibody\*.stl" "%OUT_DIR%\plinth_tile_multibody\" >nul || set "COPY_ERR=1"
    xcopy /Y /Q "%STAGE_DIR%\dr_sladic_multibody\*.stl" "%OUT_DIR%\dr_sladic_multibody\" >nul || set "COPY_ERR=1"
)
if "!COPY_ERR!"=="1" (
    echo [ERROR] Could not copy one or more STLs into "%OUT_DIR%" ^(close locked files in slicer^). Staging preserved at "%STAGE_DIR%".
    if "%INTERACTIVE%"=="1" goto POST_RUN_PROMPT
    exit /b 1
)
rmdir /s /q "%STAGE_DIR%"

echo.
echo [SUCCESS] All !PASS_COUNT! STLs verified and saved to: "%OUT_DIR%"
if "%INTERACTIVE%"=="1" goto POST_RUN_PROMPT
exit /b 0

:POST_RUN_PROMPT
echo.
set "AGAIN="
set /p "AGAIN=Return to main menu? [Y/N] (Enter to exit): "
if /I "!AGAIN!"=="Y" goto MAIN_MENU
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
findstr /L /C:"\" VIEW: !R_MODE!\"" "!R_LOG!" >nul 2>&1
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
