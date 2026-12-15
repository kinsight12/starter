@echo off
set mydir=%~dp0
set mydir=%mydir:~0,-1%

xcopy /s /y /q /f "%APPDATA%\Qarmin\Krokiet\*.*" "%mydir%\AppData\Qarmin\Krokiet"
xcopy /s /y /q /f "%LOCALAPPDATA%\Qarmin\Czkawka\*.*" "%mydir%\LocalAppData\Qarmin\Czkawka"

