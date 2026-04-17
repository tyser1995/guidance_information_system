@echo off
:: ─────────────────────────────────────────────────────────────────────────────
:: run_web.bat — Start the GIS Flutter web dev server (Windows CMD)
::   Delegates to run_web.ps1 via PowerShell.
:: ─────────────────────────────────────────────────────────────────────────────
setlocal

:: Allow scripts to run for this session only
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0run_web.ps1" %*

endlocal
