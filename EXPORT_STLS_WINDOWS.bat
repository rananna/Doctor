@echo off
setlocal EnableExtensions EnableDelayedExpansion

REM ============================================================================
REM Dr. Sladic Apothecary Scale v45.7 (r19) -- Bambu X2D Edge-Safe 3MF & STL Exporter
REM Pure ASCII CRLF, Nightly Manifold auto-detect, exact VIEW & assert() guards
REM Auto-packs edge-safe individually editable Bambu Studio .3mf plates!
REM ============================================================================
set "SCRIPT_DIR=%~dp0"
set "DEFAULT_SCAD=%SCRIPT_DIR%dr_sladic_scale_v45_7.scad"
set "SCAD_FILE=%DEFAULT_SCAD%"
set "PRESET_FILE=%SCRIPT_DIR%dr_sladic_scale_v45_7.json"
set "PRESET_NAME=Dr_Sladic_v45_7_X2D_4Plate_FullSwing_PLA"
set "NO_PRESET=0"
set "PRESET_EXPLICIT=0"
set "CUSTOM_SCAD=0"
set "DRY_RUN=0"
set "INTERACTIVE=0"
set "DO_X2D_3MF=1"
set "DO_COMBINED_PLATES=0"
set "DO_MULTIBODY=0"
set "DO_PARTS=0"
set "DO_COUPON_ONLY=0"
set "DO_3MF_ONLY=0"
set "AUTO_MODE=0"
set "RUN_AUDIT=0"
set "AUDIT_ONLY=0"
set "SKIP_CUSTOM=0"
set "CLEAN_OUT=0"
set "SINGLE_PLATE="
set "SCOPE_SET=0"
set "SCOPE_LABEL=Bambu X2D Edge-Safe Editable Kit (33 Pure-PLA STLs + 5 Auto-Merged .3mf Plates)"

REM Detect File Explorer launch (double-click or drag-and-drop) without pipes
set "ERR_LOG=%SCRIPT_DIR%EXPORT_LAST_ERROR.log"
set "RUN_LOG=%SCRIPT_DIR%EXPORT_LAST_RUN.log"
set "NO_PAUSE=0"
set "FROM_EXPLORER=0"
if defined CMDCMDLINE (
    set "CMDLINE_CHK=!CMDCMDLINE:/c=!"
    if /I not "!CMDLINE_CHK!"=="!CMDCMDLINE!" set "FROM_EXPLORER=1"
)
if not defined DR_SLADIC_IN_AUDIT (
    >"%RUN_LOG%" echo [%DATE% %TIME%] [START] %~nx0 %*
)

if "%~1"=="" (
    set "AUTO_MODE=1"
    set "RUN_AUDIT=1"
)

:PARSE_ARGS
if "%~1"=="" goto ARGS_DONE
set "ARG=%~1"
if /I "!ARG!"=="--help" goto SHOW_HELP
if /I "!ARG!"=="-h" goto SHOW_HELP
if /I "!ARG!"=="/?" goto SHOW_HELP
if /I "!ARG!"=="--menu" (
    set "INTERACTIVE=1"
    shift
    goto PARSE_ARGS
)
if /I "!ARG!"=="--no-preset" (
    set "NO_PRESET=1"
    shift
    goto PARSE_ARGS
)
if /I "!ARG!"=="--dry-run" (
    set "DRY_RUN=1"
    shift
    goto PARSE_ARGS
)
if /I "!ARG!"=="--3mf-only" (
    set "DO_3MF_ONLY=1"
    shift
    goto PARSE_ARGS
)
if /I "!ARG!"=="--audit" (
    set "RUN_AUDIT=1"
    shift
    goto PARSE_ARGS
)
if /I "!ARG!"=="--audit-only" (
    set "RUN_AUDIT=1"
    set "AUDIT_ONLY=1"
    shift
    goto PARSE_ARGS
)
if /I "!ARG!"=="--no-audit" (
    set "RUN_AUDIT=0"
    shift
    goto PARSE_ARGS
)
if /I "!ARG!"=="--no-pause" (
    set "NO_PAUSE=1"
    shift
    goto PARSE_ARGS
)
if /I "!ARG!"=="--skip-custom" (
    set "SKIP_CUSTOM=1"
    shift
    goto PARSE_ARGS
)
if /I "!ARG!"=="--clean" (
    set "CLEAN_OUT=1"
    shift
    goto PARSE_ARGS
)
if /I "!ARG!"=="--x2d-4plate" (
    set "DO_X2D_3MF=1"
    set "DO_COMBINED_PLATES=0"
    set "DO_MULTIBODY=0"
    set "DO_PARTS=0"
    set "DO_COUPON_ONLY=0"
    set "SINGLE_PLATE="
    set "SCOPE_SET=1"
    set "SCOPE_LABEL=Bambu X2D Edge-Safe Editable Kit (33 Pure-PLA STLs + 5 Auto-Merged .3mf Plates)"
    shift
    goto PARSE_ARGS
)
if /I "!ARG!"=="--recommended" (
    set "DO_X2D_3MF=1"
    set "DO_COMBINED_PLATES=0"
    set "DO_MULTIBODY=0"
    set "DO_PARTS=0"
    set "DO_COUPON_ONLY=0"
    set "SINGLE_PLATE="
    set "SCOPE_SET=1"
    set "SCOPE_LABEL=Bambu X2D Edge-Safe Editable Kit (33 Pure-PLA STLs + 5 Auto-Merged .3mf Plates)"
    shift
    goto PARSE_ARGS
)
if /I "!ARG!"=="--all" (
    set "DO_X2D_3MF=1"
    set "DO_COMBINED_PLATES=1"
    set "DO_MULTIBODY=1"
    set "DO_PARTS=1"
    set "DO_COUPON_ONLY=0"
    set "SINGLE_PLATE="
    set "SCOPE_SET=1"
    set "SCOPE_LABEL=Complete Full Kit (99 Unique STLs + 6 Auto-Merged .3mf Plates)"
    shift
    goto PARSE_ARGS
)
if /I "!ARG!"=="--plates-only" (
    set "DO_X2D_3MF=0"
    set "DO_COMBINED_PLATES=1"
    set "DO_MULTIBODY=0"
    set "DO_PARTS=0"
    set "DO_COUPON_ONLY=0"
    set "SINGLE_PLATE="
    set "SCOPE_SET=1"
    set "SCOPE_LABEL=Combined Single-Color Build Plates Only (18 STLs)"
    shift
    goto PARSE_ARGS
)
if /I "!ARG!"=="--multibody-only" (
    set "DO_X2D_3MF=0"
    set "DO_COMBINED_PLATES=0"
    set "DO_MULTIBODY=1"
    set "DO_PARTS=0"
    set "DO_COUPON_ONLY=0"
    set "SINGLE_PLATE="
    set "SCOPE_SET=1"
    set "SCOPE_LABEL=Individual Multi-Color Sub-Assemblies Only (21 STLs)"
    shift
    goto PARSE_ARGS
)
if /I "!ARG!"=="--parts-only" (
    set "DO_X2D_3MF=0"
    set "DO_COMBINED_PLATES=0"
    set "DO_MULTIBODY=0"
    set "DO_PARTS=1"
    set "DO_COUPON_ONLY=0"
    set "SINGLE_PLATE="
    set "SCOPE_SET=1"
    set "SCOPE_LABEL=Individual Parts Only (40 STLs)"
    shift
    goto PARSE_ARGS
)
if /I "!ARG!"=="--coupon-only" (
    set "DO_X2D_3MF=0"
    set "DO_COMBINED_PLATES=0"
    set "DO_MULTIBODY=0"
    set "DO_PARTS=0"
    set "DO_COUPON_ONLY=1"
    set "SINGLE_PLATE="
    set "SCOPE_SET=1"
    set "SCOPE_LABEL=Calibration Coupon & 696ZZ Press Jig Only (5 STLs + Plate0 .3mf)"
    shift
    goto PARSE_ARGS
)
if /I "!ARG!"=="--plate0" (
    set "DO_X2D_3MF=0"
    set "DO_COMBINED_PLATES=0"
    set "DO_MULTIBODY=0"
    set "DO_PARTS=0"
    set "DO_COUPON_ONLY=0"
    set "SINGLE_PLATE=0"
    set "SCOPE_SET=1"
    set "SCOPE_LABEL=Single Plate 0 Only (4 STLs + Plate0_Coupon_PressJig_PLA.3mf)"
    shift
    goto PARSE_ARGS
)
if /I "!ARG!"=="--plate1" (
    set "DO_X2D_3MF=0"
    set "DO_COMBINED_PLATES=0"
    set "DO_MULTIBODY=0"
    set "DO_PARTS=0"
    set "DO_COUPON_ONLY=0"
    set "SINGLE_PLATE=1"
    set "SCOPE_SET=1"
    set "SCOPE_LABEL=Single Plate 1 Only (4 STLs + Plate1_Stand_Lid_Feet_PLA.3mf)"
    shift
    goto PARSE_ARGS
)
if /I "!ARG!"=="--plate2" (
    set "DO_X2D_3MF=0"
    set "DO_COMBINED_PLATES=0"
    set "DO_MULTIBODY=0"
    set "DO_PARTS=0"
    set "DO_COUPON_ONLY=0"
    set "SINGLE_PLATE=2"
    set "SCOPE_SET=1"
    set "SCOPE_LABEL=Single Plate 2 Only (9 STLs + Plate2_Mechanics_Nested_PLA.3mf)"
    shift
    goto PARSE_ARGS
)
if /I "!ARG!"=="--plate3" (
    set "DO_X2D_3MF=0"
    set "DO_COMBINED_PLATES=0"
    set "DO_MULTIBODY=0"
    set "DO_PARTS=0"
    set "DO_COUPON_ONLY=0"
    set "SINGLE_PLATE=3"
    set "SCOPE_SET=1"
    set "SCOPE_LABEL=Single Plate 3 Only (10 STLs + Plate3_SmoothPEI_Graphics_PLA.3mf)"
    shift
    goto PARSE_ARGS
)
if /I "!ARG!"=="--plate4" (
    set "DO_X2D_3MF=0"
    set "DO_COMBINED_PLATES=0"
    set "DO_MULTIBODY=0"
    set "DO_PARTS=0"
    set "DO_COUPON_ONLY=0"
    set "SINGLE_PLATE=4"
    set "SCOPE_SET=1"
    set "SCOPE_LABEL=Single Plate 4 Only (6 STLs + Plate4_Payloads_PLA.3mf)"
    shift
    goto PARSE_ARGS
)
if "!ARG:~0,1!"=="-" (
    set "FATAL_MSG=Unknown option: !ARG! -- run %~nx0 --help for valid options"
    set "FATAL_RC=1"
    goto FATAL_EXIT
)
if /I "!ARG:~-5!"==".scad" (
    set "CAND_SCAD=%~1"
    if not exist "!CAND_SCAD!" (
        if exist "%SCRIPT_DIR%!CAND_SCAD!" set "CAND_SCAD=%SCRIPT_DIR%!CAND_SCAD!"
    )
    if exist "!CAND_SCAD!\" (
        set "FATAL_MSG=Expected a .scad file, but got a directory: !CAND_SCAD!"
        set "FATAL_RC=1"
        goto FATAL_EXIT
    )
    for %%F in ("!CAND_SCAD!") do (
        set "SCAD_FILE=%%~fF"
        set "SCAD_STEM=%%~nF"
    )
    set "CUSTOM_SCAD=1"
    shift
    goto PARSE_ARGS
)
if exist "!ARG!" (
    set "FATAL_MSG=Positional file !ARG! does not end with .scad"
    set "FATAL_RC=1"
    goto FATAL_EXIT
)
if "%PRESET_EXPLICIT%"=="1" (
    set "FATAL_MSG=Unexpected extra positional argument: !ARG!"
    set "FATAL_RC=1"
    goto FATAL_EXIT
)
set "PRESET_NAME=%~1"
set "PRESET_EXPLICIT=1"
shift
goto PARSE_ARGS

:SHOW_HELP
echo.
echo Dr. Sladic Apothecary Scale v45.7 (r19) -- Bambu X2D Edge-Safe 3MF ^& STL Exporter
echo.
echo Usage:
echo   %~nx0                                        Auto: 202-check audit + newest/custom .scad + 5 Pure-PLA .3mf
echo   %~nx0 --menu                                 Opens interactive menu
echo   %~nx0 --audit / --audit-only / --no-audit    Control pre-flight kit audit ^(auto on zero-arg run^)
echo   %~nx0 --skip-custom / --clean                Ignore custom .scad auto-pick / prune prior export folder
echo   %~nx0 --x2d-4plate                           Edge-Safe Editable Kit (33 Pure-PLA STLs + 5 .3mf Plates)
echo   %~nx0 --plate0 .. --plate4                   Render and pack a single X2D Pure-PLA plate only
echo   %~nx0 --3mf-only                             Repack existing STL_Plates into .3mf without OpenSCAD
echo   %~nx0 --plates-only                          Combined Single-Color Build Plates (18 STLs)
echo   %~nx0 --multibody-only                       Individual Multi-Color Sub-Assemblies (21 STLs)
echo   %~nx0 --parts-only                           Individual Parts Only (40 STLs)
echo   %~nx0 --coupon-only                          Calibration Coupon + Press Jig (5 STLs + Plate0 .3mf)
echo   %~nx0 --all                                  Complete Full Kit (99 Unique STLs + 6 .3mf Plates)
echo   %~nx0 dr_sladic_scale_v45_7_custom.scad      Render custom .scad (auto-skips JSON, works from any CWD)
echo   %~nx0 --no-preset                            Skip JSON preset and use baked-in .scad values
echo   %~nx0 --dry-run                              Preview export plan without rendering
echo.
exit /b 0

:ARGS_DONE
if "%SCOPE_SET%"=="0" (
    set "DO_X2D_3MF=1"
    set "DO_COMBINED_PLATES=0"
    set "DO_MULTIBODY=0"
    set "DO_PARTS=0"
    set "DO_COUPON_ONLY=0"
    set "SINGLE_PLATE="
)
if "%CUSTOM_SCAD%"=="1" if "%PRESET_EXPLICIT%"=="0" set "NO_PRESET=1"
set "TRY_AUTO_CUSTOM=%AUTO_MODE%"
if "%DO_3MF_ONLY%"=="1" if "%CUSTOM_SCAD%"=="0" if "%PRESET_EXPLICIT%"=="0" set "TRY_AUTO_CUSTOM=1"
if "!TRY_AUTO_CUSTOM!"=="1" if "%SKIP_CUSTOM%"=="0" (
    if exist "%SCRIPT_DIR%dr_sladic_scale_v45_7_custom.scad" (
        set "SCAD_FILE=%SCRIPT_DIR%dr_sladic_scale_v45_7_custom.scad"
        set "SCAD_STEM=dr_sladic_scale_v45_7_custom"
        set "CUSTOM_SCAD=1"
        set "NO_PRESET=1"
    ) else (
        set "LATEST_SCAD="
        for /f "delims=" %%L in ('dir /b /o-d "%SCRIPT_DIR%*.scad" 2^>nul') do (
            if not defined LATEST_SCAD (
                set "CAND_NAME=%%~nxL"
                if /I not "!CAND_NAME:~-10!"==".orig.scad" set "LATEST_SCAD=%SCRIPT_DIR%!CAND_NAME!"
            )
        )
        if defined LATEST_SCAD (
            for %%F in ("!LATEST_SCAD!") do (
                set "SCAD_FILE=%%~fF"
                set "SCAD_STEM=%%~nF"
            )
            if /I not "!SCAD_FILE!"=="%DEFAULT_SCAD%" (
                set "CUSTOM_SCAD=1"
                set "NO_PRESET=1"
            )
        )
    )
)
if not defined SCAD_STEM set "SCAD_STEM=dr_sladic_scale_v45_7"

REM --- All 99 Unique Printable View Modes (100% Parity w/ SCAD & export_stls.sh!) ---
set "P0_COUPON_SET=part_coupon_block_only part_press_puck_696zz part_dowel_collar_jig part_dovetail_test_rail"
set "P1_STAND_SET=part_monolith_stand_navy part_monolith_stand_gold part_base_ballast_cover part_bun_foot_single_gold"
set "P2_MECH_SET=part_arched_beam part_lyre_single_gold part_pan_single_gold part_center_pointer_cap_gold part_center_pointer_cap_cabochon part_end_cap_single_gold part_end_cap_single_cabochon part_center_696zz_shaft_gold part_rear_cclip_gold"
set "P3_GFX_SET=part_front_plaque_body part_front_plaque_text part_front_plaque_border part_win1_body_grey part_win1_chrome_navy part_win1_dot_red part_win1_dot_amber part_win1_dot_green part_dial_body_navy part_dial_ticks_gold"
set "P4_PAYLOAD_SET=part_dr_sladic_pad_marble part_dr_sladic_statue_ivory part_left_workstation_navy part_left_workstation_gold part_left_workstation_white part_left_workstation_slate"
set "P5_TPU_SET=part_tpu_foot_pad_single part_tpu_landing_pad_single"

set "FIT_COUPON_ALL=fit_and_insert_test"
set "COMBINED_X2D_PLATES=x2d_plate1_stand_navy x2d_plate1_stand_gold x2d_plate2_mechanics_gold x2d_plate2_mechanics_navy x2d_plate3_graphics_white x2d_plate3_graphics_navy x2d_plate3_graphics_gold x2d_plate3_graphics_red x2d_plate3_graphics_amber x2d_plate3_graphics_green"
set "SINGLE_COLOR_PLATES=plate_navy_base_column plate_gold_a_structural plate_gold_b_precision plate_white_plinth_and_tile_020mm plate_white_sculpture_012mm plate_grey_browser_flat_kit plate_gold_c_pinstripe"
set "WIN1_MULTIBODY=part_win1_body_grey part_win1_chrome_navy part_win1_dot_red part_win1_dot_amber part_win1_dot_green"
set "PLAQUE_MULTIBODY=part_front_plaque_body part_front_plaque_text part_front_plaque_border"
set "TILE_MULTIBODY=part_dr_plinth_tile_body part_dr_plinth_tile_text part_dr_plinth_tile_border"
set "DOC_MULTIBODY=part_dr_sladic_pad_marble part_dr_sladic_statue_ivory"
set "BASE_MULTIBODY=part_base_body_navy part_base_trim_gold"
set "COL_MULTIBODY=part_column_shaft_navy part_column_collars_gold"
set "DIAL_MULTIBODY=part_dial_body_navy part_dial_ticks_gold"
set "CAPS_MULTIBODY=part_pivot_caps_gold part_pivot_cabochons_inlay"
set "INDIVIDUAL_PARTS=part_base_only part_base_ballast_cover part_fluted_column part_column_base_ring_gold part_front_plaque part_plaque_gold_bezel part_capital_collar part_fulcrum_saddle part_saddle_dial_insert_navy part_saddle_finial part_arched_beam part_lyre_hangers part_octagonal_pans part_axle_hardware_gold part_rear_cclip_gold part_assembly_press_jig part_browser_carrier part_browser_windows_flat part_dr_plinth_body part_dr_plinth_gold_bezel part_dr_plinth_name_tile part_base_gold_pinstripe part_rear_plaque_navy part_rear_plaque_gold_bezel part_plinth_gold_ring part_dr_sladic_statue_complete part_landing_pads_gold part_left_pan_marble_coaster part_bun_feet_gold part_browser_gold_ring part_apothecary_weights_gold part_deck_stringing_gold part_bullseye_bezel_gold part_side_escutcheons_gold part_pivot_cabochons_navy part_weight_tray_navy part_popup_card_white part_monitor_frame_slate part_monitor_screen_plate part_tpu_bumpers_and_feet"

REM Optional cosmetic sub-parts that may legally render empty if toggled off in custom .scad
set "OPTIONAL_VIEWS= part_center_pointer_cap_cabochon part_end_cap_single_cabochon part_front_plaque_border part_left_workstation_gold part_left_workstation_white part_left_workstation_slate "

REM --- Locate OpenSCAD (prioritize OpenSCAD Nightly for fast Manifold CSG!) ---
set "OPENSCAD="
set "BACKEND_FLAG="
set "ENGINE_DESC=3MF Repack Only (OpenSCAD skipped)"
if "%DO_3MF_ONLY%"=="0" if "%AUDIT_ONLY%"=="0" (
    for %%P in (
        "C:\Program Files\OpenSCAD (Nightly)\openscad.com"
        "C:\Program Files\OpenSCAD (Nightly)\openscad.exe"
        "%LOCALAPPDATA%\Programs\OpenSCAD (Nightly)\openscad.com"
        "%LOCALAPPDATA%\Programs\OpenSCAD (Nightly)\openscad.exe"
        "openscad.com"
        "openscad.exe"
        "C:\Program Files\OpenSCAD\openscad.com"
        "C:\Program Files\OpenSCAD\openscad.exe"
        "%LOCALAPPDATA%\Programs\OpenSCAD\openscad.com"
        "%LOCALAPPDATA%\Programs\OpenSCAD\openscad.exe"
        "C:\Program Files (x86)\OpenSCAD\openscad.com"
        "C:\Program Files (x86)\OpenSCAD\openscad.exe"
    ) do (
        if not defined OPENSCAD (
            if /I "%%~nxP"=="%%~P" where "%%~P" >nul 2>&1 && set "OPENSCAD=%%~P"
            if not defined OPENSCAD if exist %%P set "OPENSCAD=%%~P"
        )
    )

    if not defined OPENSCAD (
        set "FATAL_MSG=OpenSCAD not found. Install OpenSCAD Nightly or 2021.01+ first."
        set "FATAL_RC=1"
        goto FATAL_EXIT
    )

    "!OPENSCAD!" --help 2>&1 | findstr /I /C:"manifold" >nul 2>&1
    if !ERRORLEVEL!==0 (
        set "BACKEND_FLAG=--backend=Manifold"
        set "ENGINE_DESC=Manifold CSG (fast mode)"
    ) else (
        set "ENGINE_DESC=Standard CGAL (OpenSCAD 2021.01+)"
    )
)

if "%INTERACTIVE%"=="1" goto MAIN_MENU
if "%RUN_AUDIT%"=="1" if "%DRY_RUN%"=="0" if "%DO_3MF_ONLY%"=="0" if not defined DR_SLADIC_IN_AUDIT (
    if exist "%SCRIPT_DIR%audit_scale_kit.py" (
        set "AUD_PY="
        py -3 -c "import sys" >nul 2>&1 && set "AUD_PY=py -3"
        if not defined AUD_PY (
            python -c "import sys" >nul 2>&1 && set "AUD_PY=python"
        )
        if defined AUD_PY (
            echo [AUDIT] Running Windows-native 202-check kit audit ^(!AUD_PY!^)...
            set "DR_SLADIC_IN_AUDIT=1"
            pushd "%SCRIPT_DIR%"
            !AUD_PY! "audit_scale_kit.py"
            set "AUD_RC=!ERRORLEVEL!"
            popd
            set "DR_SLADIC_IN_AUDIT="
            if !AUD_RC! NEQ 0 (
                echo [WARN] audit_scale_kit.py reported failures ^(exit code !AUD_RC!^) -- continuing export ^(non-fatal^).
                >>"%ERR_LOG%" echo [%DATE% %TIME%] [WARN] audit_scale_kit.py exited with code !AUD_RC!
                if "%AUDIT_ONLY%"=="1" (
                    set "FATAL_MSG=audit_scale_kit.py failed with exit code !AUD_RC! in --audit-only mode."
                    set "FATAL_RC=!AUD_RC!"
                    goto FATAL_EXIT
                )
            )
        ) else (
            echo [WARN] Python 3 not found on PATH -- skipping audit_scale_kit.py pre-flight.
        )
    )
    if "%AUDIT_ONLY%"=="1" (
        if "%FROM_EXPLORER%"=="1" pause
        exit /b 0
    )
)
if "%AUDIT_ONLY%"=="1" (
    if "%FROM_EXPLORER%"=="1" pause
    exit /b 0
)
goto VALIDATE_AND_RUN

:MAIN_MENU
call :REFRESH_PRESET_LABEL
echo.
echo ==========================================================================
echo  DR. SLADIC APOTHECARY SCALE v45.7 (r19) -- BAMBU X2D 3MF ^& STL EXPORTER
echo ==========================================================================
echo  SCAD   : %SCAD_FILE%
echo  Preset : !PRESET_LABEL!
echo  Engine : %OPENSCAD% (!ENGINE_DESC!)
echo --------------------------------------------------------------------------
echo  Choose what to export:
echo    [1] Bambu X2D Edge-Safe Editable Kit (33 Pure-PLA STLs + 5 Auto-Merged .3mf Plates)
echo    [2] Combined Single-Color Build Plates Only (18 STLs)
echo    [3] Individual Multi-Color Sub-Assemblies Only (21 STLs)
echo    [4] Individual Parts Only (40 STLs in individual_parts\)
echo    [5] Calibration Coupon ^& 696ZZ Press Jig Only (5 STLs + Plate0 .3mf)
echo    [6] Complete Full Kit -- Everything (99 Unique STLs + 6 .3mf Plates)
echo    [7] Change Preset or Select a Custom .scad File
echo    [8] Dry-Run Preview (verify settings ^& list files without rendering)
echo    [9] Repack Existing STLs into .3mf Plates Only (no OpenSCAD render)
echo    [0] Exit
echo --------------------------------------------------------------------------
set "CHOICE="
set /p "CHOICE=Enter your choice [0-9]: "
if defined CHOICE set "CHOICE=!CHOICE:"=!"
if "!CHOICE!"=="0" exit /b 0
if "!CHOICE!"=="1" (
    set "DRY_RUN=0"
    set "DO_3MF_ONLY=0"
    set "DO_X2D_3MF=1"
    set "DO_COMBINED_PLATES=0"
    set "DO_MULTIBODY=0"
    set "DO_PARTS=0"
    set "DO_COUPON_ONLY=0"
    set "SINGLE_PLATE="
    set "SCOPE_LABEL=Bambu X2D Edge-Safe Editable Kit (33 Pure-PLA STLs + 5 Auto-Merged .3mf Plates)"
    goto VALIDATE_AND_RUN
)
if "!CHOICE!"=="2" (
    set "DRY_RUN=0"
    set "DO_3MF_ONLY=0"
    set "DO_X2D_3MF=0"
    set "DO_COMBINED_PLATES=1"
    set "DO_MULTIBODY=0"
    set "DO_PARTS=0"
    set "DO_COUPON_ONLY=0"
    set "SINGLE_PLATE="
    set "SCOPE_LABEL=Combined Single-Color Build Plates Only (18 STLs)"
    goto VALIDATE_AND_RUN
)
if "!CHOICE!"=="3" (
    set "DRY_RUN=0"
    set "DO_3MF_ONLY=0"
    set "DO_X2D_3MF=0"
    set "DO_COMBINED_PLATES=0"
    set "DO_MULTIBODY=1"
    set "DO_PARTS=0"
    set "DO_COUPON_ONLY=0"
    set "SINGLE_PLATE="
    set "SCOPE_LABEL=Individual Multi-Color Sub-Assemblies Only (21 STLs)"
    goto VALIDATE_AND_RUN
)
if "!CHOICE!"=="4" (
    set "DRY_RUN=0"
    set "DO_3MF_ONLY=0"
    set "DO_X2D_3MF=0"
    set "DO_COMBINED_PLATES=0"
    set "DO_MULTIBODY=0"
    set "DO_PARTS=1"
    set "DO_COUPON_ONLY=0"
    set "SINGLE_PLATE="
    set "SCOPE_LABEL=Individual Parts Only (40 STLs)"
    goto VALIDATE_AND_RUN
)
if "!CHOICE!"=="5" (
    set "DRY_RUN=0"
    set "DO_3MF_ONLY=0"
    set "DO_X2D_3MF=0"
    set "DO_COMBINED_PLATES=0"
    set "DO_MULTIBODY=0"
    set "DO_PARTS=0"
    set "DO_COUPON_ONLY=1"
    set "SINGLE_PLATE="
    set "SCOPE_LABEL=Calibration Coupon & 696ZZ Press Jig Only (5 STLs + Plate0 .3mf)"
    goto VALIDATE_AND_RUN
)
if "!CHOICE!"=="6" (
    set "DRY_RUN=0"
    set "DO_3MF_ONLY=0"
    set "DO_X2D_3MF=1"
    set "DO_COMBINED_PLATES=1"
    set "DO_MULTIBODY=1"
    set "DO_PARTS=1"
    set "DO_COUPON_ONLY=0"
    set "SINGLE_PLATE="
    set "SCOPE_LABEL=Complete Full Kit (99 Unique STLs + 6 Auto-Merged .3mf Plates)"
    goto VALIDATE_AND_RUN
)
if "!CHOICE!"=="7" goto PRESET_MENU
if "!CHOICE!"=="8" (
    set "DRY_RUN=1"
    set "DO_3MF_ONLY=0"
    set "DO_X2D_3MF=1"
    set "DO_COMBINED_PLATES=0"
    set "DO_MULTIBODY=0"
    set "DO_PARTS=0"
    set "DO_COUPON_ONLY=0"
    set "SINGLE_PLATE="
    set "SCOPE_LABEL=Dry-Run Preview (Edge-Safe Editable Kit, 33 Pure-PLA STLs + 5 .3mf Plates)"
    goto VALIDATE_AND_RUN
)
if "!CHOICE!"=="9" (
    set "DRY_RUN=0"
    set "DO_3MF_ONLY=1"
    set "DO_X2D_3MF=1"
    set "DO_COMBINED_PLATES=0"
    set "DO_MULTIBODY=0"
    set "DO_PARTS=0"
    set "DO_COUPON_ONLY=0"
    set "SINGLE_PLATE="
    set "SCOPE_LABEL=3MF Repack Only (5 Pure-PLA .3mf Plates from existing STL_Plates)"
    goto VALIDATE_AND_RUN
)
echo [WARN] Invalid choice "!CHOICE!". Please enter a number from 0 to 9.
goto MAIN_MENU

:PRESET_MENU
set "AUTO_CUSTOM=%SCRIPT_DIR%dr_sladic_scale_v45_7_custom.scad"
echo.
echo --------------------------------------------------------------------------
echo  Select Preset or Custom .scad:
echo    [1] Dr_Sladic_v45_7_X2D_4Plate_FullSwing_PLA  (Default: 696ZZ + 3x Dowels, +/-31.4 deg)
echo    [2] Dr_Sladic_v45_7_X2D_Fixed_10deg_PLA       (Fixed 10 deg Trophy Mode)
echo    [3] Dr_Sladic_v45_7_Zero_Hardware_Fixed_PLA   (0 Metal Parts)
echo    [4] Fit_and_Insert_Test_Coupon                 (Coupon + 696ZZ Press Jig)
echo    [5] Use a custom .scad exported from the HTML Configurator
if exist "%AUTO_CUSTOM%" echo    [6] Quick-Load Detected Custom SCAD (dr_sladic_scale_v45_7_custom.scad)
echo    [0] Back to Main Menu
echo --------------------------------------------------------------------------
set "PCHOICE="
set /p "PCHOICE=Choose preset [0-6]: "
if defined PCHOICE set "PCHOICE=!PCHOICE:"=!"
if "!PCHOICE!"=="0" goto MAIN_MENU
if "!PCHOICE!"=="1" (
    set "SCAD_FILE=%DEFAULT_SCAD%"
    set "SCAD_STEM=dr_sladic_scale_v45_7"
    set "PRESET_NAME=Dr_Sladic_v45_7_X2D_4Plate_FullSwing_PLA"
    set "NO_PRESET=0"
    set "CUSTOM_SCAD=0"
    set "PRESET_EXPLICIT=1"
    goto MAIN_MENU
)
if "!PCHOICE!"=="2" (
    set "SCAD_FILE=%DEFAULT_SCAD%"
    set "SCAD_STEM=dr_sladic_scale_v45_7"
    set "PRESET_NAME=Dr_Sladic_v45_7_X2D_Fixed_10deg_PLA"
    set "NO_PRESET=0"
    set "CUSTOM_SCAD=0"
    set "PRESET_EXPLICIT=1"
    goto MAIN_MENU
)
if "!PCHOICE!"=="3" (
    set "SCAD_FILE=%DEFAULT_SCAD%"
    set "SCAD_STEM=dr_sladic_scale_v45_7"
    set "PRESET_NAME=Dr_Sladic_v45_7_Zero_Hardware_Fixed_PLA"
    set "NO_PRESET=0"
    set "CUSTOM_SCAD=0"
    set "PRESET_EXPLICIT=1"
    goto MAIN_MENU
)
if "!PCHOICE!"=="4" (
    set "SCAD_FILE=%DEFAULT_SCAD%"
    set "SCAD_STEM=dr_sladic_scale_v45_7"
    set "PRESET_NAME=Fit_and_Insert_Test_Coupon"
    set "NO_PRESET=0"
    set "CUSTOM_SCAD=0"
    set "PRESET_EXPLICIT=1"
    goto MAIN_MENU
)
if "!PCHOICE!"=="5" goto PRESET_CUSTOM
if "!PCHOICE!"=="6" if exist "%AUTO_CUSTOM%" (
    set "SCAD_FILE=%AUTO_CUSTOM%"
    set "SCAD_STEM=dr_sladic_scale_v45_7_custom"
    set "NO_PRESET=1"
    set "CUSTOM_SCAD=1"
    set "PRESET_EXPLICIT=0"
    goto MAIN_MENU
)
echo [WARN] Invalid choice "!PCHOICE!".
goto PRESET_MENU

:PRESET_CUSTOM
set "CUSTOM_IN="
set /p "CUSTOM_IN=Enter path or filename of custom .scad (e.g. dr_sladic_scale_v45_7_custom.scad): "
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
    set "OUT_DIR=%SCRIPT_DIR%STL_Export_v45_7_%SCAD_STEM%"
) else (
    set "OUT_DIR=%SCRIPT_DIR%STL_Export_v45_7_%PRESET_NAME%"
)
set "STAGE_DIR=%OUT_DIR%\_staging"
set "MANIFEST=%OUT_DIR%\export_manifest.txt"

if not exist "%SCAD_FILE%" (
    echo [ERROR] SCAD file not found: "%SCAD_FILE%"
    if "%INTERACTIVE%"=="1" goto POST_RUN_PROMPT
    set "FATAL_MSG=SCAD file not found: %SCAD_FILE%"
    set "FATAL_RC=1"
    goto FATAL_EXIT
)

for %%S in ("%SCAD_FILE%") do set "SCAD_DIR=%%~dpS"

set "USE_PRESET=0"
if "%NO_PRESET%"=="1" (
    echo [INFO] Using baked-in parameters from "%SCAD_FILE%" ^(skipping JSON preset^).
) else if exist "%PRESET_FILE%" (
    findstr /R /C:"\"%PRESET_NAME%\" *:" "%PRESET_FILE%" >nul 2>&1
    if errorlevel 1 (
        echo [ERROR] Preset "%PRESET_NAME%" not found in "%PRESET_FILE%"^!
        if "%INTERACTIVE%"=="1" goto POST_RUN_PROMPT
        set "FATAL_MSG=Preset %PRESET_NAME% not found in %PRESET_FILE%"
        set "FATAL_RC=1"
        goto FATAL_EXIT
    )
    set "USE_PRESET=1"
    echo [INFO] Verified preset "%PRESET_NAME%" in dr_sladic_scale_v45_7.json
) else (
    if "%PRESET_EXPLICIT%"=="1" (
        echo [ERROR] Preset file not found: "%PRESET_FILE%"
        if "%INTERACTIVE%"=="1" goto POST_RUN_PROMPT
        set "FATAL_MSG=Preset file not found: %PRESET_FILE%"
        set "FATAL_RC=1"
        goto FATAL_EXIT
    )
    echo [WARN] Preset file not found: "%PRESET_FILE%" -- using baked-in SCAD parameters.
    set "NO_PRESET=1"
    set "OUT_DIR=%SCRIPT_DIR%STL_Export_v45_7_%SCAD_STEM%"
    set "STAGE_DIR=!OUT_DIR!\_staging"
    set "MANIFEST=!OUT_DIR!\export_manifest.txt"
)
call :REFRESH_PRESET_LABEL
echo [INFO] Engine : !ENGINE_DESC!
echo [INFO] Scope  : !SCOPE_LABEL!

if "%DRY_RUN%"=="1" (
    echo [DRY-RUN] OpenSCAD   : "%OPENSCAD%" %BACKEND_FLAG%
    echo [DRY-RUN] SCAD       : "%SCAD_FILE%"
    echo [DRY-RUN] Preset     : !PRESET_LABEL!
    echo [DRY-RUN] Out Dir    : "%OUT_DIR%"
    if "%DO_X2D_3MF%"=="1" (
        echo [DRY-RUN] Plate 0 STL: %P0_COUPON_SET%
        echo [DRY-RUN] Plate 1 STL: %P1_STAND_SET%
        echo [DRY-RUN] Plate 2 STL: %P2_MECH_SET%
        echo [DRY-RUN] Plate 3 STL: %P3_GFX_SET%
        echo [DRY-RUN] Plate 4 STL: %P4_PAYLOAD_SET%
        if "%DO_PARTS%"=="1" (
            echo [DRY-RUN] Plate 5 TPU: %P5_TPU_SET%
            echo [DRY-RUN] 3MF Packer : build_bambu_3mf.py ^(6 individually editable .3mf plates^)
        ) else (
            echo [DRY-RUN] 3MF Packer : build_bambu_3mf.py --pure-pla ^(5 Pure-PLA edge-safe editable .3mf plates^)
        )
    )
    if "%SINGLE_PLATE%"=="0" echo [DRY-RUN] Plate 0 STL: %P0_COUPON_SET%
    if "%SINGLE_PLATE%"=="1" echo [DRY-RUN] Plate 1 STL: %P1_STAND_SET%
    if "%SINGLE_PLATE%"=="2" echo [DRY-RUN] Plate 2 STL: %P2_MECH_SET%
    if "%SINGLE_PLATE%"=="3" echo [DRY-RUN] Plate 3 STL: %P3_GFX_SET%
    if "%SINGLE_PLATE%"=="4" echo [DRY-RUN] Plate 4 STL: %P4_PAYLOAD_SET%
    if "%DO_COUPON_ONLY%"=="1"   echo [DRY-RUN] Coupon/Jig : %FIT_COUPON_ALL% %P0_COUPON_SET%
    if "%DO_COMBINED_PLATES%"=="1" echo [DRY-RUN] CombinedPlt: %FIT_COUPON_ALL% %COMBINED_X2D_PLATES% %SINGLE_COLOR_PLATES%
    if "%DO_MULTIBODY%"=="1"     echo [DRY-RUN] Multi-Body : %WIN1_MULTIBODY% %PLAQUE_MULTIBODY% %TILE_MULTIBODY% %DOC_MULTIBODY% %BASE_MULTIBODY% %COL_MULTIBODY% %DIAL_MULTIBODY% %CAPS_MULTIBODY%
    if "%DO_PARTS%"=="1"         echo [DRY-RUN] Parts      : %INDIVIDUAL_PARTS%
    if "%INTERACTIVE%"=="1" goto POST_RUN_PROMPT
    if "%FROM_EXPLORER%"=="1" pause
    exit /b 0
)

if "%DO_3MF_ONLY%"=="1" goto RUN_3MF_PACKER

REM Pre-flight check: verify dr_sladic_statue_v44.stl is beside SCAD before rendering Plate 4 / full sets
set "NEED_STATUE=0"
if "%DO_X2D_3MF%"=="1" set "NEED_STATUE=1"
if "%SINGLE_PLATE%"=="4" set "NEED_STATUE=1"
if "%DO_COMBINED_PLATES%"=="1" set "NEED_STATUE=1"
if "%DO_MULTIBODY%"=="1" set "NEED_STATUE=1"
if "%DO_PARTS%"=="1" set "NEED_STATUE=1"
if "!NEED_STATUE!"=="1" (
    if not exist "!SCAD_DIR!dr_sladic_statue_v44.stl" (
        echo [ERROR] Missing required mesh "!SCAD_DIR!dr_sladic_statue_v44.stl" beside SCAD file^!
        echo         Keep dr_sladic_statue_v44.stl in the same folder as "%SCAD_FILE%".
        if "%INTERACTIVE%"=="1" goto POST_RUN_PROMPT
        set "FATAL_MSG=Missing required mesh dr_sladic_statue_v44.stl beside %SCAD_FILE%"
        set "FATAL_RC=1"
        goto FATAL_EXIT
    )
)

if "%CLEAN_OUT%"=="1" if exist "%OUT_DIR%" rmdir /s /q "%OUT_DIR%"
if not exist "%OUT_DIR%" mkdir "%OUT_DIR%"
if exist "%STAGE_DIR%" rmdir /s /q "%STAGE_DIR%"
mkdir "%STAGE_DIR%"
if "%DO_X2D_3MF%"=="1" (
    for %%D in (Plate0_Coupon_PressJig Plate1_Stand_Lid_Feet Plate2_Mechanics_Nested Plate3_SmoothPEI_Graphics Plate4_Payloads_DualNozzle) do mkdir "%STAGE_DIR%\STL_Plates\%%D"
    if "%DO_PARTS%"=="1" mkdir "%STAGE_DIR%\STL_Plates\Plate5_Optional_TPU_Pads"
)
if "%SINGLE_PLATE%"=="0" mkdir "%STAGE_DIR%\STL_Plates\Plate0_Coupon_PressJig"
if "%SINGLE_PLATE%"=="1" mkdir "%STAGE_DIR%\STL_Plates\Plate1_Stand_Lid_Feet"
if "%SINGLE_PLATE%"=="2" mkdir "%STAGE_DIR%\STL_Plates\Plate2_Mechanics_Nested"
if "%SINGLE_PLATE%"=="3" mkdir "%STAGE_DIR%\STL_Plates\Plate3_SmoothPEI_Graphics"
if "%SINGLE_PLATE%"=="4" mkdir "%STAGE_DIR%\STL_Plates\Plate4_Payloads_DualNozzle"
if "%DO_COUPON_ONLY%"=="1" (
    if not exist "%STAGE_DIR%\STL_Plates\Plate0_Coupon_PressJig" mkdir "%STAGE_DIR%\STL_Plates\Plate0_Coupon_PressJig"
)
if "%DO_COMBINED_PLATES%"=="1" mkdir "%STAGE_DIR%\combined_plates"
if "%DO_PARTS%"=="1" mkdir "%STAGE_DIR%\individual_parts"
if "%DO_MULTIBODY%"=="1" (
    for %%D in (win1_multibody front_plaque_multibody plinth_tile_multibody dr_sladic_multibody base_multibody column_multibody dial_multibody pivot_caps_multibody) do mkdir "%STAGE_DIR%\%%D"
)

echo Dr. Sladic Scale v45.7 (r19) STL ^& 3MF Export Manifest > "%MANIFEST%"
echo Date    : %DATE% %TIME% >> "%MANIFEST%"
echo SCAD    : %SCAD_FILE% >> "%MANIFEST%"
echo Preset  : !PRESET_LABEL! >> "%MANIFEST%"
echo Scope   : !SCOPE_LABEL! >> "%MANIFEST%"
echo Engine  : %OPENSCAD% %BACKEND_FLAG% >> "%MANIFEST%"
if "%NO_PRESET%"=="1" (
    findstr /R /B /C:"tolerance_mm " /C:"tolerance_mm=" /C:"scale_mode " /C:"scale_mode=" /C:"fastening_mode " /C:"pan_mount_mode " "%SCAD_FILE%" >> "%MANIFEST%" 2>nul
)
echo. >> "%MANIFEST%"

set /a PASS_COUNT=0
set /a FAIL_COUNT=0
set /a SKIP_OPT_COUNT=0
set /a RENDER_IDX=0

if "%DO_X2D_3MF%"=="1" (
    for %%M in (%P0_COUPON_SET%) do call :RENDER_ONE "%%M" "%STAGE_DIR%\STL_Plates\Plate0_Coupon_PressJig\%%M.stl" "STL_Plates\Plate0_Coupon_PressJig\%%M.stl"
    for %%M in (%P1_STAND_SET%) do call :RENDER_ONE "%%M" "%STAGE_DIR%\STL_Plates\Plate1_Stand_Lid_Feet\%%M.stl" "STL_Plates\Plate1_Stand_Lid_Feet\%%M.stl"
    for %%M in (%P2_MECH_SET%) do call :RENDER_ONE "%%M" "%STAGE_DIR%\STL_Plates\Plate2_Mechanics_Nested\%%M.stl" "STL_Plates\Plate2_Mechanics_Nested\%%M.stl"
    for %%M in (%P3_GFX_SET%) do call :RENDER_ONE "%%M" "%STAGE_DIR%\STL_Plates\Plate3_SmoothPEI_Graphics\%%M.stl" "STL_Plates\Plate3_SmoothPEI_Graphics\%%M.stl"
    for %%M in (%P4_PAYLOAD_SET%) do call :RENDER_ONE "%%M" "%STAGE_DIR%\STL_Plates\Plate4_Payloads_DualNozzle\%%M.stl" "STL_Plates\Plate4_Payloads_DualNozzle\%%M.stl"
    if "%DO_PARTS%"=="1" for %%M in (%P5_TPU_SET%) do call :RENDER_ONE "%%M" "%STAGE_DIR%\STL_Plates\Plate5_Optional_TPU_Pads\%%M.stl" "STL_Plates\Plate5_Optional_TPU_Pads\%%M.stl"
)
if "%SINGLE_PLATE%"=="0" for %%M in (%P0_COUPON_SET%) do call :RENDER_ONE "%%M" "%STAGE_DIR%\STL_Plates\Plate0_Coupon_PressJig\%%M.stl" "STL_Plates\Plate0_Coupon_PressJig\%%M.stl"
if "%SINGLE_PLATE%"=="1" for %%M in (%P1_STAND_SET%) do call :RENDER_ONE "%%M" "%STAGE_DIR%\STL_Plates\Plate1_Stand_Lid_Feet\%%M.stl" "STL_Plates\Plate1_Stand_Lid_Feet\%%M.stl"
if "%SINGLE_PLATE%"=="2" for %%M in (%P2_MECH_SET%) do call :RENDER_ONE "%%M" "%STAGE_DIR%\STL_Plates\Plate2_Mechanics_Nested\%%M.stl" "STL_Plates\Plate2_Mechanics_Nested\%%M.stl"
if "%SINGLE_PLATE%"=="3" for %%M in (%P3_GFX_SET%) do call :RENDER_ONE "%%M" "%STAGE_DIR%\STL_Plates\Plate3_SmoothPEI_Graphics\%%M.stl" "STL_Plates\Plate3_SmoothPEI_Graphics\%%M.stl"
if "%SINGLE_PLATE%"=="4" for %%M in (%P4_PAYLOAD_SET%) do call :RENDER_ONE "%%M" "%STAGE_DIR%\STL_Plates\Plate4_Payloads_DualNozzle\%%M.stl" "STL_Plates\Plate4_Payloads_DualNozzle\%%M.stl"
if "%DO_COUPON_ONLY%"=="1" (
    for %%M in (%FIT_COUPON_ALL%) do call :RENDER_ONE "%%M" "%STAGE_DIR%\%%M.stl" "%%M.stl"
    for %%M in (%P0_COUPON_SET%) do call :RENDER_ONE "%%M" "%STAGE_DIR%\STL_Plates\Plate0_Coupon_PressJig\%%M.stl" "STL_Plates\Plate0_Coupon_PressJig\%%M.stl"
)
if "%DO_COMBINED_PLATES%"=="1" (
    if "%DO_COUPON_ONLY%"=="0" (
        for %%M in (%FIT_COUPON_ALL%) do call :RENDER_ONE "%%M" "%STAGE_DIR%\%%M.stl" "%%M.stl"
    )
    for %%M in (%COMBINED_X2D_PLATES%) do call :RENDER_ONE "%%M" "%STAGE_DIR%\combined_plates\%%M.stl" "combined_plates\%%M.stl"
    for %%M in (%SINGLE_COLOR_PLATES%) do call :RENDER_ONE "%%M" "%STAGE_DIR%\combined_plates\%%M.stl" "combined_plates\%%M.stl"
)
if "%DO_MULTIBODY%"=="1" (
    for %%M in (%WIN1_MULTIBODY%) do call :RENDER_ONE "%%M" "%STAGE_DIR%\win1_multibody\%%M.stl" "win1_multibody\%%M.stl"
    for %%M in (%PLAQUE_MULTIBODY%) do call :RENDER_ONE "%%M" "%STAGE_DIR%\front_plaque_multibody\%%M.stl" "front_plaque_multibody\%%M.stl"
    for %%M in (%TILE_MULTIBODY%) do call :RENDER_ONE "%%M" "%STAGE_DIR%\plinth_tile_multibody\%%M.stl" "plinth_tile_multibody\%%M.stl"
    for %%M in (%DOC_MULTIBODY%) do call :RENDER_ONE "%%M" "%STAGE_DIR%\dr_sladic_multibody\%%M.stl" "dr_sladic_multibody\%%M.stl"
    for %%M in (%BASE_MULTIBODY%) do call :RENDER_ONE "%%M" "%STAGE_DIR%\base_multibody\%%M.stl" "base_multibody\%%M.stl"
    for %%M in (%COL_MULTIBODY%) do call :RENDER_ONE "%%M" "%STAGE_DIR%\column_multibody\%%M.stl" "column_multibody\%%M.stl"
    for %%M in (%DIAL_MULTIBODY%) do call :RENDER_ONE "%%M" "%STAGE_DIR%\dial_multibody\%%M.stl" "dial_multibody\%%M.stl"
    for %%M in (%CAPS_MULTIBODY%) do call :RENDER_ONE "%%M" "%STAGE_DIR%\pivot_caps_multibody\%%M.stl" "pivot_caps_multibody\%%M.stl"
)
if "%DO_PARTS%"=="1" (
    for %%M in (%INDIVIDUAL_PARTS%) do call :RENDER_ONE "%%M" "%STAGE_DIR%\individual_parts\%%M.stl" "individual_parts\%%M.stl"
)

if !FAIL_COUNT! GTR 0 (
    echo [ERROR] !FAIL_COUNT! export^(s^) failed ^(!PASS_COUNT! passed^). Per-part logs preserved at "%STAGE_DIR%".
    if "%INTERACTIVE%"=="1" goto POST_RUN_PROMPT
    set "FATAL_MSG=!FAIL_COUNT! STL export failures; !PASS_COUNT! passed. Check logs in %STAGE_DIR%"
    set "FATAL_RC=1"
    goto FATAL_EXIT
)

set "COPY_ERR=0"
if exist "%STAGE_DIR%\*.stl" (
    xcopy /Y /Q "%STAGE_DIR%\*.stl" "%OUT_DIR%\" >nul || set "COPY_ERR=1"
)
if "%DO_X2D_3MF%"=="1" (
    for %%D in (Plate0_Coupon_PressJig Plate1_Stand_Lid_Feet Plate2_Mechanics_Nested Plate3_SmoothPEI_Graphics Plate4_Payloads_DualNozzle) do (
        if not exist "%OUT_DIR%\STL_Plates\%%D" mkdir "%OUT_DIR%\STL_Plates\%%D"
        if exist "%STAGE_DIR%\STL_Plates\%%D\*.stl" (
            xcopy /Y /Q "%STAGE_DIR%\STL_Plates\%%D\*.stl" "%OUT_DIR%\STL_Plates\%%D\" >nul || set "COPY_ERR=1"
        )
    )
    if "%DO_PARTS%"=="1" (
        if not exist "%OUT_DIR%\STL_Plates\Plate5_Optional_TPU_Pads" mkdir "%OUT_DIR%\STL_Plates\Plate5_Optional_TPU_Pads"
        if exist "%STAGE_DIR%\STL_Plates\Plate5_Optional_TPU_Pads\*.stl" (
            xcopy /Y /Q "%STAGE_DIR%\STL_Plates\Plate5_Optional_TPU_Pads\*.stl" "%OUT_DIR%\STL_Plates\Plate5_Optional_TPU_Pads\" >nul || set "COPY_ERR=1"
        )
    )
)
if "%SINGLE_PLATE%"=="0" (
    if not exist "%OUT_DIR%\STL_Plates\Plate0_Coupon_PressJig" mkdir "%OUT_DIR%\STL_Plates\Plate0_Coupon_PressJig"
    xcopy /Y /Q "%STAGE_DIR%\STL_Plates\Plate0_Coupon_PressJig\*.stl" "%OUT_DIR%\STL_Plates\Plate0_Coupon_PressJig\" >nul || set "COPY_ERR=1"
)
if "%SINGLE_PLATE%"=="1" (
    if not exist "%OUT_DIR%\STL_Plates\Plate1_Stand_Lid_Feet" mkdir "%OUT_DIR%\STL_Plates\Plate1_Stand_Lid_Feet"
    xcopy /Y /Q "%STAGE_DIR%\STL_Plates\Plate1_Stand_Lid_Feet\*.stl" "%OUT_DIR%\STL_Plates\Plate1_Stand_Lid_Feet\" >nul || set "COPY_ERR=1"
)
if "%SINGLE_PLATE%"=="2" (
    if not exist "%OUT_DIR%\STL_Plates\Plate2_Mechanics_Nested" mkdir "%OUT_DIR%\STL_Plates\Plate2_Mechanics_Nested"
    xcopy /Y /Q "%STAGE_DIR%\STL_Plates\Plate2_Mechanics_Nested\*.stl" "%OUT_DIR%\STL_Plates\Plate2_Mechanics_Nested\" >nul || set "COPY_ERR=1"
)
if "%SINGLE_PLATE%"=="3" (
    if not exist "%OUT_DIR%\STL_Plates\Plate3_SmoothPEI_Graphics" mkdir "%OUT_DIR%\STL_Plates\Plate3_SmoothPEI_Graphics"
    xcopy /Y /Q "%STAGE_DIR%\STL_Plates\Plate3_SmoothPEI_Graphics\*.stl" "%OUT_DIR%\STL_Plates\Plate3_SmoothPEI_Graphics\" >nul || set "COPY_ERR=1"
)
if "%SINGLE_PLATE%"=="4" (
    if not exist "%OUT_DIR%\STL_Plates\Plate4_Payloads_DualNozzle" mkdir "%OUT_DIR%\STL_Plates\Plate4_Payloads_DualNozzle"
    xcopy /Y /Q "%STAGE_DIR%\STL_Plates\Plate4_Payloads_DualNozzle\*.stl" "%OUT_DIR%\STL_Plates\Plate4_Payloads_DualNozzle\" >nul || set "COPY_ERR=1"
)
if "%DO_COUPON_ONLY%"=="1" (
    if not exist "%OUT_DIR%\STL_Plates\Plate0_Coupon_PressJig" mkdir "%OUT_DIR%\STL_Plates\Plate0_Coupon_PressJig"
    xcopy /Y /Q "%STAGE_DIR%\STL_Plates\Plate0_Coupon_PressJig\*.stl" "%OUT_DIR%\STL_Plates\Plate0_Coupon_PressJig\" >nul || set "COPY_ERR=1"
)
if "%DO_COMBINED_PLATES%"=="1" (
    if not exist "%OUT_DIR%\combined_plates" mkdir "%OUT_DIR%\combined_plates"
    xcopy /Y /Q "%STAGE_DIR%\combined_plates\*.stl" "%OUT_DIR%\combined_plates\" >nul || set "COPY_ERR=1"
)
if "%DO_PARTS%"=="1" (
    if not exist "%OUT_DIR%\individual_parts" mkdir "%OUT_DIR%\individual_parts"
    xcopy /Y /Q "%STAGE_DIR%\individual_parts\*.stl" "%OUT_DIR%\individual_parts\" >nul || set "COPY_ERR=1"
)
if "%DO_MULTIBODY%"=="1" (
    for %%D in (win1_multibody front_plaque_multibody plinth_tile_multibody dr_sladic_multibody base_multibody column_multibody dial_multibody pivot_caps_multibody) do (
        if not exist "%OUT_DIR%\%%D" mkdir "%OUT_DIR%\%%D"
        if exist "%STAGE_DIR%\%%D\*.stl" (
            xcopy /Y /Q "%STAGE_DIR%\%%D\*.stl" "%OUT_DIR%\%%D\" >nul || set "COPY_ERR=1"
        )
    )
)
if "!COPY_ERR!"=="1" (
    echo [ERROR] Could not copy one or more STLs into "%OUT_DIR%" ^(close locked files in slicer^). Staging preserved at "%STAGE_DIR%".
    if "%INTERACTIVE%"=="1" goto POST_RUN_PROMPT
    set "FATAL_MSG=Could not copy STLs into %OUT_DIR% -- close locked files in slicer."
    set "FATAL_RC=1"
    goto FATAL_EXIT
)
rmdir /s /q "%STAGE_DIR%"

:RUN_3MF_PACKER
REM --- Auto-Merge STLs Into Edge-Safe Individually Editable Bambu Studio .3mf Plates! ---
set "PACK_3MF=0"
set "PACK_ARGS="
if "%DO_X2D_3MF%"=="1" (
    set "PACK_3MF=1"
    if "%DO_PARTS%"=="0" set "PACK_ARGS=--pure-pla"
)
if "%DO_COUPON_ONLY%"=="1" (
    set "PACK_3MF=1"
    set "PACK_ARGS=--plate 0"
)
if defined SINGLE_PLATE (
    set "PACK_3MF=1"
    set "PACK_ARGS=--plate %SINGLE_PLATE%"
)
if "%DO_3MF_ONLY%"=="1" (
    set "PACK_3MF=1"
    if not defined PACK_ARGS set "PACK_ARGS=--pure-pla"
)

if "!PACK_3MF!"=="1" if exist "%SCRIPT_DIR%build_bambu_3mf.py" (
    set "PY_CMD="
    py -3 -c "import sys" >nul 2>&1
    if !ERRORLEVEL!==0 set "PY_CMD=py -3"
    if not defined PY_CMD (
        python -c "import sys" >nul 2>&1
        if !ERRORLEVEL!==0 set "PY_CMD=python"
    )
    if defined PY_CMD (
        echo.
        set "STL_SRC_DIR=%OUT_DIR%\STL_Plates"
        if not exist "!STL_SRC_DIR!" if exist "%OUT_DIR%" set "STL_SRC_DIR=%OUT_DIR%"
        set "PACK_LOG=%TEMP%\dr_sladic_3mf_pack_%RANDOM%.log"
        echo [3MF] Packing edge-safe individually editable Bambu Studio .3mf plates ^(!PY_CMD!^)...
        if not defined DR_SLADIC_IN_AUDIT >>"%RUN_LOG%" echo [%DATE% %TIME%] [3MF] !PY_CMD! build_bambu_3mf.py "!STL_SRC_DIR!" !PACK_ARGS!
        !PY_CMD! "%SCRIPT_DIR%build_bambu_3mf.py" "!STL_SRC_DIR!" "%OUT_DIR%\Bambu_X2D_3MF_Plates" !PACK_ARGS! >"!PACK_LOG!" 2>&1
        set "PACK_RC=!ERRORLEVEL!"
        if exist "!PACK_LOG!" type "!PACK_LOG!"
        if !PACK_RC! NEQ 0 (
            echo [ERROR] build_bambu_3mf.py failed with exit code !PACK_RC!^!
            if exist "!PACK_LOG!" (
                >>"%ERR_LOG%" echo [%DATE% %TIME%] --- build_bambu_3mf.py output ---
                >>"%ERR_LOG%" type "!PACK_LOG!"
                del /f /q "!PACK_LOG!" >nul 2>&1
            )
            if "%INTERACTIVE%"=="1" goto POST_RUN_PROMPT
            set "FATAL_MSG=build_bambu_3mf.py failed with exit code !PACK_RC! on !STL_SRC_DIR!"
            set "FATAL_RC=!PACK_RC!"
            goto FATAL_EXIT
        )
        if exist "!PACK_LOG!" del /f /q "!PACK_LOG!" >nul 2>&1
    ) else (
        echo [INFO] Python not found on PATH ^(checked py -3 and python^) -- raw editable STLs are ready in "%OUT_DIR%\STL_Plates".
    )
)

echo.
if not defined SKIP_OPT_COUNT set "SKIP_OPT_COUNT=0"
if not defined PASS_COUNT set "PASS_COUNT=0"
if "%DO_3MF_ONLY%"=="1" (
    echo [SUCCESS] 3MF repack complete in: "%OUT_DIR%\Bambu_X2D_3MF_Plates"
)
if "%DO_3MF_ONLY%"=="0" if !SKIP_OPT_COUNT! GTR 0 (
    echo [SUCCESS] All !PASS_COUNT! STLs verified ^(!SKIP_OPT_COUNT! disabled optional sub-parts skipped^) and saved to: "%OUT_DIR%"
)
if "%DO_3MF_ONLY%"=="0" if !SKIP_OPT_COUNT! EQU 0 (
    echo [SUCCESS] All !PASS_COUNT! STLs verified and saved to: "%OUT_DIR%"
)
if not defined DR_SLADIC_IN_AUDIT >>"%RUN_LOG%" echo [%DATE% %TIME%] [SUCCESS] rc=0 out="%OUT_DIR%"
if "%INTERACTIVE%"=="1" goto POST_RUN_PROMPT
if "%NO_PAUSE%"=="0" if "%FROM_EXPLORER%"=="1" pause
exit /b 0

:POST_RUN_PROMPT
echo.
set "AGAIN="
set /p "AGAIN=Return to main menu? [Y/N] (Enter to exit): "
if defined AGAIN set "AGAIN=!AGAIN:"=!"
if /I "!AGAIN!"=="Y" goto MAIN_MENU
exit /b 0

:RENDER_ONE
set "R_MODE=%~1"
set "R_DEST=%~2"
set "R_LABEL=%~3"
set "R_LOG=%STAGE_DIR%\_last_render.log"
set /a RENDER_IDX+=1

REM Reuse already-rendered staged Plate STL during --all to avoid duplicate OpenSCAD renders
set "CACHED_STL="
for %%D in (Plate0_Coupon_PressJig Plate1_Stand_Lid_Feet Plate2_Mechanics_Nested Plate3_SmoothPEI_Graphics Plate4_Payloads_DualNozzle Plate5_Optional_TPU_Pads) do (
    if not defined CACHED_STL (
        if exist "%STAGE_DIR%\STL_Plates\%%D\!R_MODE!.stl" (
            if /I not "%STAGE_DIR%\STL_Plates\%%D\!R_MODE!.stl"=="!R_DEST!" (
                set "CACHED_STL=%STAGE_DIR%\STL_Plates\%%D\!R_MODE!.stl"
            )
        )
    )
)
if defined CACHED_STL (
    copy /Y "!CACHED_STL!" "!R_DEST!" >nul
    if !ERRORLEVEL! EQU 0 (
        set "FSIZE=0"
        for %%F in ("!R_DEST!") do set "FSIZE=%%~zF"
        set /a PASS_COUNT+=1
        echo [REUSE #!RENDER_IDX!] !R_LABEL! ^(!FSIZE! bytes, copied from staged plate^)
        echo [REUSE] !R_LABEL! : !FSIZE! bytes >> "%MANIFEST%"
        exit /b 0
    )
)

echo [RENDER #!RENDER_IDX!] !R_LABEL! ...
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
    if exist "!R_LOG!" copy /Y "!R_LOG!" "%STAGE_DIR%\_fail_!R_MODE!.log" >nul 2>&1
    set /a FAIL_COUNT+=1
    exit /b 0
)
if !R_ERR! NEQ 0 (
    echo [FAIL] !R_LABEL! exited with code !R_ERR!
    type "!R_LOG!"
    if exist "!R_LOG!" copy /Y "!R_LOG!" "%STAGE_DIR%\_fail_!R_MODE!.log" >nul 2>&1
    set /a FAIL_COUNT+=1
    exit /b 0
)
findstr /L /C:"\" VIEW: !R_MODE!\"" "!R_LOG!" >nul 2>&1
if !ERRORLEVEL! NEQ 0 (
    echo [FAIL] !R_LABEL! rendered the wrong view ^(expected VIEW: !R_MODE!^)^!
    type "!R_LOG!"
    if exist "!R_LOG!" copy /Y "!R_LOG!" "%STAGE_DIR%\_fail_!R_MODE!.log" >nul 2>&1
    set /a FAIL_COUNT+=1
    exit /b 0
)
set "IS_OPT=0"
if not "!OPTIONAL_VIEWS: %~1 =!"=="!OPTIONAL_VIEWS!" set "IS_OPT=1"
if not exist "!R_DEST!" (
    if "!IS_OPT!"=="1" (
        set /a SKIP_OPT_COUNT+=1
        echo [SKIP-OPT] !R_LABEL! ^(disabled in SCAD config^)
        echo [SKIP-OPT] !R_LABEL! : disabled in SCAD config >> "%MANIFEST%"
        exit /b 0
    )
    echo [FAIL] !R_LABEL! was not created by OpenSCAD^!
    if exist "!R_LOG!" copy /Y "!R_LOG!" "%STAGE_DIR%\_fail_!R_MODE!.log" >nul 2>&1
    set /a FAIL_COUNT+=1
    exit /b 0
)
set "FSIZE=0"
for %%F in ("!R_DEST!") do set "FSIZE=%%~zF"
if !FSIZE! LSS 200 (
    if "!IS_OPT!"=="1" (
        del /f /q "!R_DEST!" >nul 2>&1
        set /a SKIP_OPT_COUNT+=1
        echo [SKIP-OPT] !R_LABEL! ^(empty optional sub-part disabled in SCAD config^)
        echo [SKIP-OPT] !R_LABEL! : disabled in SCAD config >> "%MANIFEST%"
        exit /b 0
    )
    echo [FAIL] !R_LABEL! produced an empty STL ^(!FSIZE! bytes^)
    if exist "!R_LOG!" copy /Y "!R_LOG!" "%STAGE_DIR%\_fail_!R_MODE!.log" >nul 2>&1
    set /a FAIL_COUNT+=1
) else (
    set /a PASS_COUNT+=1
    echo [PASS] !R_LABEL! ^(!FSIZE! bytes^)
    echo [PASS] !R_LABEL! : !FSIZE! bytes >> "%MANIFEST%"
)
exit /b 0

:FATAL_EXIT
if not defined FATAL_RC set "FATAL_RC=1"
if not defined FATAL_MSG set "FATAL_MSG=Unexpected batch export failure."
echo.
echo ============================================================================
echo [FATAL ERROR] !FATAL_MSG!
echo [EXIT CODE]   !FATAL_RC!
echo [ERROR LOG]   %ERR_LOG%
echo [RUN LOG]     %RUN_LOG%
echo ============================================================================
>>"%ERR_LOG%" echo [%DATE% %TIME%] [FATAL ERROR rc=!FATAL_RC!] !FATAL_MSG!
if not defined DR_SLADIC_IN_AUDIT >>"%RUN_LOG%" echo [%DATE% %TIME%] [FATAL ERROR rc=!FATAL_RC!] !FATAL_MSG!
if "%NO_PAUSE%"=="0" if not defined DR_SLADIC_IN_AUDIT pause
exit /b !FATAL_RC!
