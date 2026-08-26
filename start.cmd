@echo off
REM Winterswijk (NLK1) — eigen poort en EIGEN data-map.
REM De data-map is bewust site-specifiek: sessies en de MoM previous-cycle
REM snapshot van de sites mogen elkaar niet overschrijven.
set SOP_PORT=5001
set SOP_APP_DATA_DIR=%LOCALAPPDATA%\SOPPlanningEngine_Winterswijk
python main.py %*
