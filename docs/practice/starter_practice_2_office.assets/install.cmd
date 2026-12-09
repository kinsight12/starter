@echo off
rem mode con: cols=70 lines=20
FOR /f "tokens=4 delims= " %%u in ('VER') DO (FOR /f "tokens=1,2 delims=." %%i in ("%%u") DO (SET "osver=%%i%%j"))
if %osver% LSS 60 goto st
rem %1 mshta vbscript:createobject("shell.application").shellexecute("""%~0""","::",,"runas",1)(window.close)&&exit /b
:st
reg query "HKLM\SOFTWARE\Classes\office" 1>nul 2>nul&&(
rem   color 4e
   echo=&echo=
   echo      ★★★★★★★★     敬   告     ★★★★★★★★
   echo=&echo=
   echo      检测到系统已经安装有 OFFICE 软件 或 OFFICE 卸载不干净
   echo=
   echo      请先卸载干净后再安装，否则可能会在使用中出现未知问题！！！
   echo=
   echo        如要继续安装，请按任意键继续，退出直接关闭本窗口
rem   pause>nul
)

PUSHD %~dp0
SET "PATH=%CD%\data;%PATH%"
SET "OldPath=D:\\Office2010"
SET "NewPath=%CD:\=\\%"
IF EXIST "%ProgramFiles(x86)%" (
   SET "SYSPath=%SystemRoot%\sysWOW64"
   SET "NETfile=%ProgramFiles(x86)%\Microsoft.NET"
   SET "osppd=ospp64"
   SET "CommFile=%ProgramFiles(x86)%\Common Files\Microsoft Shared"
) ELSE (
   SET "SYSPath=%SystemRoot%\system32"
   SET "NETfile=%ProgramFiles%\Microsoft.NET"
   SET "CommFile=%ProgramFiles%\Common Files\Microsoft Shared"
   SET "osppd=ospp32"
)

rem color 2f
rem cls
echo=&echo=
echo                   office2010 plus sp2 Vol 四合一 绿色精简版
echo=
echo   ------------------------ 2024.12.05 by xb21cn --------------------------
echo=
echo                       支持 windows x86/x64 全系列
echo=&echo=&echo=
echo      正在安装，请耐心等待......
echo=
if NOT EXIST "%CommonProgramFiles%\Microsoft Shared\VC\msdia90.dll" ("%~dp0data\vcredist.exe" /q)
7za x -y "%~dp0data\ospp.7z" -o"%AllUsersProfile%\Microsoft\OfficeSoftwareProtectionPlatform" >nul 2>nul
7za e -y "%~dp0data\QuickToobar.7z" -o"%UserProfile%\AppData\Local\Microsoft\Office" >nul 2>nul
7za x -y "%~dp0data\net.7z" -o"%NETfile%" >NUL 2>NUL
7za x -y "%~dp0data\netGAC.7z" -o"%Windir%\assembly" >NUL 2>NUL
7za x -y "%~dp0data\ShellNew.7z" -o"%Windir%" >nul 2>nul
7za x -y "%~dp0data\vba.7z" -o"%CommFile%" >nul 2>nul
rem for /f %%i in ('dir /a-d/b "%~dp0data\system\*.*"') do (IF Not Exist "%SYSPath%\%%i" COPY /y "%~dp0data\system\%%i" "%SYSPath%" >nul 2>nul)
if %osver% LSS 60 (move "%~dp0data\mso-xp.dll" "%~dp0MShared\OFFICE14\mso.dll")

del /q "%TEMP%\*.reg" >nul 2>nul
fr -frA2LE "%~dp0data\office.dat" "%temp%\office.reg" "%OldPath%" "%NewPath%"
fr -frA2LE "%temp%\office.reg" "%temp%\office.reg" "D:|Office2010" "%CD:\=|%"
fr -frA2LE "%temp%\office.reg" "%temp%\office.reg" "C:\\Program Files\\Microsoft Office" "%NewPath%"
fr -frA2LE "%temp%\office.reg" "%temp%\office.reg" "C:" "%SystemDrive%"
IF NOT EXIST "%ProgramFiles(x86)%" (
   fr -frA2LE "%temp%\office.reg" "%temp%\office.reg" "SysWOW64" "System32"
   fr -frA2LE "%temp%\office.reg" "%temp%\office.reg" "\Wow6432Node" ""
   fr -frA2LE "%temp%\office.reg" "%temp%\office.reg" "Program Files (x86)" "Program Files"
)
regedit /s "%TEMP%\office.reg"
fr -fr2exi "%~dp0data\wps.dat" "%temp%\wps.reg" "%OldPath%" "%NewPath%"
regedit /s "%temp%\wps.reg"

REGSVR32 /s "%SYSPath%\FM20.DLL"
REGSVR32 /s "%CommFile%\VBA\VBA7\VBE7.dll"
REGSVR32 /s "%~dp0MShared\Portal\PortalConnectCore.dll"
REGSVR32 /s "%~dp0MShared\MSClientDataMgr\MSCDM.dll"
REGSVR32 /s "%~dp0MShared\Office14\MSOXEV.dll"
REGSVR32 /s "%~dp0MShared\Office14\msoshext.dll"
REGSVR32 /s "%~dp0Office14\Addins\OTKLOADR.dll"
REGSVR32 /s "%~dp0Office14\Addins\TCSCCONV.DLL"
REGSVR32 /s "%~dp0MShared\EURO\MSOEURO.dll"
REGSVR32 /s "%~dp0Office14\Addins\MSADDNDR.dll"
REGSVR32 /s "%~dp0Office14\IEAWSDC.dll"
REGSVR32 /s "%~dp0Office14\MSOHEV.dll"
REGSVR32 /s "%~dp0Office14\MSOHEVI.dll"
REGSVR32 /s "%~dp0Office14\MSRTEDIT.dll"
REGSVR32 /s "%~dp0Office14\REFEDIT.dll"
REGSVR32 /s "%~dp0Office14\OART.dll"
REGSVR32 /s "%~dp0Office14\NAME.dll"
REGSVR32 /s "%~dp0Office14\MSBCODE9.OCX"
REGSVR32 /s "%~dp0Office14\GENKO.dll"

mshta VBScript:Execute("Set a=CreateObject(""WScript.Shell""):Set b=a.CreateShortcut(a.SpecialFolders(""Desktop"") & ""\Word 2010.lnk""):b.TargetPath=""%~dp0Office14\WINWORD.exe"":b.WorkingDirectory=""%~dp0"":b.Arguments=""/q"":b.Save:close")&SET E=完成!
mshta VBScript:Execute("Set a=CreateObject(""WScript.Shell""):Set b=a.CreateShortcut(a.SpecialFolders(""Desktop"") & ""\Excel 2010.lnk""):b.TargetPath=""%~dp0Office14\EXCEL.exe"":b.WorkingDirectory=""%~dp0"":b.Save:close")&SET E=完成!
mshta VBScript:Execute("Set a=CreateObject(""WScript.Shell""):Set b=a.CreateShortcut(a.SpecialFolders(""Desktop"") & ""\PowerPnt2010.lnk""):b.TargetPath=""%~dp0Office14\POWERPNT.exe"":b.WorkingDirectory=""%~dp0"":b.Arguments=""/q"":b.Save:close")&SET E=完成!
mshta VBScript:Execute("Set a=CreateObject(""WScript.Shell""):Set b=a.CreateShortcut(a.SpecialFolders(""Desktop"") & ""\Access2010.lnk""):b.TargetPath=""%~dp0Office14\MSACCESS.exe"":b.WorkingDirectory=""%~dp0"":b.Save:close")&SET E=完成!

set "smpo=%ProgramData%\Microsoft\
set "smpo=%ProgramData%\Microsoft\Windows\Start Menu\Programs\Office 2010"
ver|find "5.">nul&&set "smpo=%USERPROFILE%\「开始」菜单\程序\Office 2010"
if not exist "%smpo%" md "%smpo%"
mshta VBScript:Execute("Set a=CreateObject(""WScript.Shell""):Set b=a.CreateShortcut(""%smpo%"" & ""\Word 2010.lnk""):b.TargetPath=""%~dp0Office14\WINWORD.exe"":b.WorkingDirectory=""%~dp0"":b.Arguments=""/q"":b.Save:close")&SET E=完成!
mshta VBScript:Execute("Set a=CreateObject(""WScript.Shell""):Set b=a.CreateShortcut(""%smpo%"" & ""\Excel 2010.lnk""):b.TargetPath=""%~dp0Office14\EXCEL.exe"":b.WorkingDirectory=""%~dp0"":b.Save:close")&SET E=完成!
mshta VBScript:Execute("Set a=CreateObject(""WScript.Shell""):Set b=a.CreateShortcut(""%smpo%"" & ""\PowerPnt2010.lnk""):b.TargetPath=""%~dp0Office14\POWERPNT.exe"":b.WorkingDirectory=""%~dp0"":b.Save:close")&SET E=完成!
IF EXIST "%~dp0Office14\MSACCESS.EXE" mshta VBScript:Execute("Set a=CreateObject(""WScript.Shell""):Set b=a.CreateShortcut(""%smpo%"" & ""\Access2010.lnk""):b.TargetPath=""%~dp0Office14\MSACCESS.exe"":b.WorkingDirectory=""%~dp0"":b.Save:close")&SET E=完成!
mshta VBScript:Execute("Set a=CreateObject(""WScript.Shell""):Set b=a.CreateShortcut(""%smpo%"" & ""\卸载.lnk""):b.TargetPath=""%~dp0-)卸载.cmd"":b.WorkingDirectory=""%~dp0"":b.IconLocation=""%~dp0icons\MSOICONS.EXE,6"":b.Save:close")&SET E=完成!
IF EXIST "%~dp0Office14\MSACCESS.EXE" mshta VBScript:Execute("Set a=CreateObject(""WScript.Shell""):Set b=a.CreateShortcut(""%smpo%"" & ""\Access2010.lnk""):b.TargetPath=""%~dp0Office14\MSACCESS.exe"":b.WorkingDirectory=""%~dp0"":b.Save:close")&SET E=完成!
IF EXIST "%~dp0Office14\ONENOTE.EXE" mshta VBScript:Execute("Set a=CreateObject(""WScript.Shell""):Set b=a.CreateShortcut(""%smpo%"" & ""\OneNote 2010.lnk""):b.TargetPath=""%~dp0Office14\ONENOTE.exe"":b.WorkingDirectory=""%~dp0"":b.Save:close")&SET E=完成!
IF EXIST "%~dp0Office14\MSPUB.EXE" mshta VBScript:Execute("Set a=CreateObject(""WScript.Shell""):Set b=a.CreateShortcut(""%smpo%"" & ""\Publisher 2010.lnk""):b.TargetPath=""%~dp0Office14\MSPUB.exe"":b.WorkingDirectory=""%~dp0"":b.Save:close")&SET E=完成!
IF EXIST "%~dp0Office14\INFOPATH.EXE" mshta VBScript:Execute("Set a=CreateObject(""WScript.Shell""):Set b=a.CreateShortcut(""%smpo%"" & ""\InfoPath Designer 2010.lnk""):b.TargetPath=""%~dp0Office14\INFOPATH.exe"":b.WorkingDirectory=""%~dp0"":b.Save:close")&SET E=完成!
rem IF EXIST "%~dp0Office14\INFOPATH.EXE" mshta VBScript:Execute("Set a=CreateObject(""WScript.Shell""):Set b=a.CreateShortcut(""%smpo%"" & ""\InfoPath Filler 2010.lnk""):b.TargetPath=""%~dp0Office14\INFOPATH.exe"":b.WorkingDirectory=""%~dp0"":b.Save:close")&SET E=完成!
IF EXIST "%~dp0Office14\GROOVE.EXE" mshta VBScript:Execute("Set a=CreateObject(""WScript.Shell""):Set b=a.CreateShortcut(""%smpo%"" & ""\SharePoint Workspace 2010.lnk""):b.TargetPath=""%~dp0Office14\GROOVE.exe"":b.WorkingDirectory=""%~dp0"":b.Save:close")&SET E=完成!

If EXIST "%~dp0office14\PROOF" (
regedit /s "%~dp0data\spell.dat"
REGSVR32 /s "%~dp0MShared\RRLoc16\LOCALSVC.dll"
REGSVR32 /s "%~dp0MShared\Translat\MSB1EALR.dll"
REGSVR32 /s "%~dp0MShared\Smart Tag\MOFL.dll"
REGSVR32 /s "%~dp0MShared\Smart Tag\FDATE.dll"
REGSVR32 /s "%~dp0MShared\Smart Tag\FPERSON.dll"
REGSVR32 /s "%~dp0MShared\Smart Tag\FPLACE.dll"
REGSVR32 /s "%~dp0MShared\Smart Tag\FSTOCK.dll"
REGSVR32 /s "%~dp0MShared\Smart Tag\IETAG.dll"
REGSVR32 /s "%~dp0MShared\Smart Tag\FBIBLIO.dll"
REGSVR32 /s "%~dp0MShared\Smart Tag\METCONV.dll"
REGSVR32 /s "%~dp0MShared\Smart Tag\IMCONTACT.dll"
REGSVR32 /s "%~dp0Office14\Proof\1033\MSGR8EN.dll"
)
IF EXIST "%~dp0Office14\ONENOTE.exe" (
    REGSVR32 /s "%~dp0Office14\ONBttnIELinkedNotes.dll"
    REGSVR32 /s "%~dp0Office14\ONBttnPPT.dll"
    REGSVR32 /s "%~dp0Office14\ONBttnWD.dll"
    REGSVR32 /s "%~dp0Office14\ONLNTCOMLIB.DLL"
    REGSVR32 /s "%~dp0Office14\ONPPTAddin.dll"
    REGSVR32 /s "%~dp0Office14\ONWordAddin.dll"
    REGSVR32 /s "%~dp0Office14\ONBttnIE.dll"
)

echo f|xcopy "%~dp0Office14\MSO0127.acl" "%APPDATA%\Microsoft\Office\MSO0127.acl" /y
echo f|xcopy "%~dp0data\page.dotx" "%APPDATA%\Microsoft\Document Building Blocks\2052\14\Built-In Building Blocks.dotx" /y
fr -FontInstall "%~dp0data\fonts"

fr -frA2U8 "%~dp0data\ospp.dat" "%temp%\ospp.reg" "C:\\Program Files\\Common Files\\Microsoft Shared\\OfficeSoftwareProtectionPlatform" "%NewPath%\\MShared\\%osppd%"
fr -frA2U8 "%temp%\ospp.reg" "%temp%\ospp.reg" "C:\\Program Files (x86)\\Common Files\\Microsoft Shared\\OfficeSoftwareProtectionPlatform" "%NewPath%\\MShared\\ospp32"
IF Not EXIST "%ProgramFiles(x86)%" (fr -frA2U8 "%temp%\ospp.reg" "%temp%\ospp.reg" "\Wow6432Node" "")
regedit /s "%temp%\ospp.reg"
net stop osppsvc >nul 2>nul
sc delete osppsvc >nul 2>nul
net localgroup administrators "Network Service" /add >nul 2>nul
mofcomp "%~dp0MShared\%osppd%\OSPPWMI.MOF" >nul 2>nul
REGSVR32 /s "%~dp0MShared\%osppd%\OSPPWMI.dll" >nul 2>nul
sc create osppsvc start= DEMAND obj= "NT AUTHORITY\NetworkService" Binpath= "%~dp0MShared\%osppd%\OSPPSVC.exe" DisplayName= "微软office正版验证程序" Depend= RpcSs
sc sdset osppsvc "D:(A;;CCLCSWRPLO;;;NS)(A;;CCLCSWRPLO;;;IU)(A;;CCLCSWRPWPDTLOCRRC;;;SY)(A;;CCDCLCSWRPWPDTLOCRSDRCWDWO;;;BA)(A;;CCLCSWLOCRRC;;;SU)S:(AU;FA;CCDCLCSWRPWPDTLOCRSDRCWDWO;;;WD)"
assoc .=.file >nul
rem exit /b
