# Starter Practice(6): WinRAR

This article describes how to decouple `WinRAR` from the operating system and manage it within `Starter`.

`WinRAR` is a widely‑used compression and decompression software, valued for its ease of use and clean UI.
This tutorial walks through how to greenify WinRAR and manage it via Starter.


## 1. Install WinRAR


First, download and install WinRAR to observe its installation behavior. (Work under a system restore utility; a reboot will erase installation traces.)

Official WinRAR website: www.win‑rar.com
Download the latest Simplified Chinese version 7.23 from the official site:
https://www.rarlab.com/rar/winrar‑x64‑723sc.exe

Filename: winrar‑x64‑723sc.exe. Double‑click to launch setup:

![WinRAR](./starter_practice_6_winrar.assets/winrar_1.jpg)

The default install destination is `C:\Program Files\WinRAR`. Change it to `D:\Programs\WinRAR`, then click **Install**:

![WinRAR](./starter_practice_6_winrar.assets/winrar_2.jpg)

Under **Shell Integration**, select **Context menu items**, then click **OK**:

![WinRAR](./starter_practice_6_winrar.assets/winrar_3.jpg)

Once installation completes, click **Done**.

The WinRAR program group now appears in the Windows Start Menu. Launch WinRAR to bring up its main window:

![WinRAR](./starter_practice_6_winrar.assets/winrar_4.jpg)

Go to menu **Options** → **Settings** :

![WinRAR](./starter_practice_6_winrar.assets/winrar_5.jpg)

to open the settings dialog:

![WinRAR](./starter_practice_6_winrar.assets/winrar_6.jpg)

Adjust settings according to your preference. Switch to the **Paths** tab and set the default extraction folder to `D:\Temp`:

![WinRAR](./starter_practice_6_winrar.assets/winrar_7.jpg)

Click **OK** to save and close settings, then exit WinRAR.

Where are these preferences stored?

Open the install folder `D:\Programs\WinRAR`:

![WinRAR](./starter_practice_6_winrar.assets/winrar_8.jpg)

Sort files by modification time. Only `rarnew.dat` and `zipnew.dat` are newly created; these are not user configuration files.

Next check the user profile directory on drive C:.
We find a WinRAR subfolder:

![WinRAR](./starter_practice_6_winrar.assets/winrar_9.jpg)

It contains a newly generated `version.dat`, which also does not hold program settings.
(The parent folder of this WinRAR directory corresponds to the environment variable `APPDATA`.)

That leaves the Windows Registry as the final location.
WinRAR stores most of its configuration inside the registry:

![WinRAR](./starter_practice_6_winrar.assets/winrar_10.jpg)

Other registry branches hold file‑association entries and File Explorer right‑click shell integration.

Now we understand: to rapidly deploy WinRAR onto a clean Windows machine, two steps are required:
‑ Restore the WinRAR files under the user’s C‑drive profile
‑ Import WinRAR registry entries

The following sections cover these two tasks.


## 2. Build a Portable WinRAR Build


Create an `install` sub‑folder inside `D:\Programs\WinRAR`. Export WinRAR registry data as `winrar.reg` and save it into this `install` folder.

![WinRAR](./starter_practice_6_winrar.assets/winrar_11.jpg)

Create an `AppData` sub‑directory inside `install`. Copy the WinRAR folder found in the user profile into this `AppData` folder:

![WinRAR](./starter_practice_6_winrar.assets/winrar_12.jpg)

Inside the `install` folder, create `install.bat` with the following content:

```bat
@echo off
set mydir=%~dp0
set mydir=%mydir:~0,-1%

xcopy /s /y /q /f "%mydir%\AppData\*.*" "%APPDATA%"
regedit /s "%mydir%\winrar.reg"
```

All files for our portable WinRAR are now ready. References: [winrar.reg](./starter_practice_6_winrar.assets/winrar.reg) and [install.bat](./starter_practice_6_winrar.assets/install.bat)


## 3. Inject WinRAR via Starter


Our goal: after Windows boots, WinRAR shall be fully functional: double‑click archives to open them, and WinRAR context menu entries shall appear in File Explorer.
Therefore we add the WinRAR injection logic into Starter’s startup script.
Assume Starter.exe resides under D:\Programs\Starter\. Create run.bat in that folder:

```
@echo off

call D:\Programs\WinRAR\install\install.bat
```

If run.bat already exists, append the final line to the end of the existing file.

Reboot your PC and let the system restore tool wipe the original WinRAR installation. After logging back into Windows, verify whether Starter correctly injected WinRAR.

![WinRAR](./starter_practice_6_winrar.assets/winrar_13.jpg)

You can observe that the WinRAR directory under APPDATA has been populated, and shell context‑menu integration works correctly.
This confirms successful injection by Starter.

We now have a portable WinRAR distribution managed by Starter. Software state can be injected or cleanly removed, fully decoupled from the host operating system.


--------------
Starter V3.0 Free Edition release: https://github.com/kinsight12/starter

