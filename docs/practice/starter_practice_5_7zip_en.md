# Starter in Practice (5): 7-Zip

This article introduces how to decouple `7-Zip` from the operating system and put it into `Starter` for management.

In the previous articles of the "Starter in Action" series, we have already introduced how to use `7-zip` to open various software installation packages and extract files from them.
Therefore, `7-zip` is a very special software and an indispensable tool for software portability and green applications.

This article explains how to make `7-Zip` itself portable and manage it within `Starter`.


## I. Extracting `7-Zip` Files


The official website of 7-Zip is: www.7-zip.org

Download the latest version of 7-Zip from the official website:

| OS | Version | Download Link |
| --- | --- | --- |
| Windows | 64-bit | [7z2606-x64.exe](https://www.7-zip.org/a/7z2606-x64.exe) or [7z2606-x64.exe](https://github.com/ip7z/7zip/releases/download/26.06/7z2606-x64.exe) |
| Windows | 32-bit | [7z2606.exe](https://www.7-zip.org/a/7z2606.exe) or [7z2606.exe](https://github.com/ip7z/7zip/releases/download/26.06/7z2606.exe) |

The following uses the 64-bit version as an example. For the 32-bit version, only the file names are different, and the operation steps are exactly the same.

Run `7z2606-x64.exe`, the installation interface is as follows:

![7-zip installation](./starter_practice_1_chrome.assets/7zip_1.jpg)

The default installation directory is `C:\Program Files\7-Zip\`. We change it to `D:\Programs\7-Zip\`, click the Install button to install, and then the installation completion interface appears:

![7-zip installation](./starter_practice_1_chrome.assets/7zip_2.jpg)

Click the `Close` button to complete the installation.


## II. Making the Portable Version


The installation process of 7-Zip actually does not write any files to the C drive. Therefore, it is inherently a green/portable version.

However, the option settings of 7-Zip are stored in the registry.
In addition, the right-click menu integrated into Windows Explorer by `7-Zip` is implemented through registered dynamic libraries (dll files).

Therefore, we need to extract this information so that we can inject it into the system at any time.

We create a `7-zip.reg` file in the `D:\Programs\7-Zip` directory with the following content:
```
REGEDIT4

[HKEY_CURRENT_USER\SOFTWARE\7-Zip]
[HKEY_CURRENT_USER\SOFTWARE\7-Zip\Options]
"MenuIcons"=dword:00000001
[HKEY_CURRENT_USER\SOFTWARE\7-Zip\FM]
"ListMode"=dword:00000303
"FlatViewArc1"=dword:00000000
"PanelPath1"=""
"FlatViewArc0"=dword:00000000
"PanelPath0"=""
"FolderHistory"=hex:00,00
"FolderShortcuts"=
[HKEY_CURRENT_USER\SOFTWARE\7-Zip\FM\Columns]
[HKEY_LOCAL_MACHINE\SOFTWARE\Classes*\shellex\ContextMenuHandlers\7-Zip]
@="{23170F69-40C1-278A-1000-000100020000}"
[HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Drive\shellex\DragDropHandlers\7-Zip]
@="{23170F69-40C1-278A-1000-000100020000}"
[HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Directory\shellex\ContextMenuHandlers\7-Zip]
@="{23170F69-40C1-278A-1000-000100020000}"
[HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Directory\shellex\DragDropHandlers]
[HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Directory\shellex\DragDropHandlers\7-Zip]
@="{23170F69-40C1-278A-1000-000100020000}"
[HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Folder\shellex\ContextMenuHandlers\7-Zip]
@="{23170F69-40C1-278A-1000-000100020000}"
```

Save the file with PC, ANSI encoding format.

Also create a `D:\Programs\7-Zip\install.bat` file with the following content:

```
@echo off
set mydir=%~dp0
set mydir=%mydir:~0,-1%

regedit /s "%mydir%\7-zip.reg"
regsvr32 /s "%mydir%\7-zip.dll"
```

Save the file with PC, ANSI encoding format.

We double-click to execute this `install.bat` file, and 7-Zip will be injected into the system.
At this point, the portable version of 7-Zip is ready.

The download links for these two files are here: [7-zip.reg](./starter_practice_5_7zip.assets/7-zip.reg) and [install.bat](./starter_practice_5_7zip.assets/install.bat)



## III. Putting 7-Zip into Starter


I usually put `starter.exe` in the `D:\Programs\Starter\` directory. We create a `run.bat` file in this directory with the following content:

```bat
@echo off

call D:\Programs\7-Zip\install.bat
```
If there is already a run.bat file, just add the last line to the end of the run.bat file.

Then in the main window of Starter, right-click and select the "Options" menu:

https://./starter_practice_2_office.assets/starter_1.jpg

In the run text box, enter run.bat, and confirm that "Start with system" is checked, and click the OK button.
In this way, when Starter starts with Windows, it will automatically execute the run.bat file to complete the automatic injection process of 7-Zip.

We can also drag 7-Zip to the program list of Starter:
Left-click the main window button of Starter to display the program list:

![starter](./starter_practice_5_7zip.assets/starter_1.jpg)

Drag 7zFM.exe from the D:\Programs\7-Zip directory to the program list:

![starter](./starter_practice_5_7zip.assets/starter_2.jpg)

![starter](./starter_practice_5_7zip.assets/starter_3.jpg)

![starter](./starter_practice_5_7zip.assets/starter_4.jpg)

Click the 7-Zip icon to launch and run the 7-Zip file manager software:

![7-Zip](./starter_practice_5_7zip.assets/7zip_1.jpg)

In this way, every time the operating system starts, the Starter software will automatically run. During its own startup, Starter will automatically run the run.bat file to complete the automatic injection of the 7-Zip software.
After the operating system finishes loading, the user can see the 7-zip menu item in the right-click pop-up menu in Windows Explorer.
In addition, you can click the icon in the program list of Starter to run 7-Zip, which is very convenient. You are welcome to try it.


----
Starter V3.0 Free Edition Release: https://github.com/kinsight12/starter

