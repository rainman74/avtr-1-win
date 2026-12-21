@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0build_libgrid_3d_plugin.ps1" %*
exit /b %errorlevel%
