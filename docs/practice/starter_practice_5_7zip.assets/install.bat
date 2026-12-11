@echo off
set mydir=%~dp0
set mydir=%mydir:~0,-1%

regedit /s "%mydir%\7-zip.reg"
regsvr32  /s "%mydir%\7-zip.dll"
