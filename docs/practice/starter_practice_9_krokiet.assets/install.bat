@echo off
set mydir=%~dp0
set mydir=%mydir:~0,-1%

xcopy /s /y /q /f "%mydir%\AppData\*.*" "%APPDATA%"
xcopy /s /y /q /f "%mydir%\LocalAppData\*.*" "%LOCALAPPDATA%"

