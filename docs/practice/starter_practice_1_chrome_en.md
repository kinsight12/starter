# Starter in Practice (1): Chrome


This article explains how to decouple Google Chrome from the operating system and manage it within Starter.


## 1. Extracting the Chrome Files


Download the latest Chrome offline installer from the addresses below:

| Operating System | Version | Download Link |
| --- | --- | --- |
| Windows | 64-bit | [ChromeStandaloneSetup64.exe](https://dl.google.com/chrome/install/ChromeStandaloneSetup64.exe) |
| Windows | 32-bit | [ChromeStandaloneSetup.exe](https://dl.google.com/chrome/install/ChromeStandaloneSetup.exe) |

We need to extract the Chrome executable and related support files directly from the Chrome offline installer. The tool required is 7-Zip.
Download the latest version of 7-Zip from the addresses below:

| Operating System | Version | Download Link |
| --- | --- | --- |
| Windows | 64-bit | [7z2606-x64.exe](https://www.7-zip.org/a/7z2606-x64.exe) or [7z2606-x64.exe](https://github.com/ip7z/7zip/releases/download/26.06/7z2606-x64.exe) |
| Windows | 32-bit | [7z2606.exe](https://www.7-zip.org/a/7z2606.exe) or [7z2606.exe](https://github.com/ip7z/7zip/releases/download/26.06/7z2606.exe) |

The following uses the 64-bit version as an example. For the 32-bit version, only the file names differ; the operation steps are exactly the same.

Run `7z2606-x64.exe`. The installation screen appears as follows:

![7zip installation](./starter_practice_1_chrome.assets/7zip_1.jpg)

The default installation directory is `C:\Program Files\7-Zip\`. Change it to `D:\Programs\7-Zip\`, click the Install button, and the installation completion screen appears:

![7zip installation](./starter_practice_1_chrome.assets/7zip_2.jpg)

Click the `Close` button to complete the installation.

From the Windows Start menu, find `7-Zip File Manager` and click to run it. The 7-Zip File Manager main window appears. In this window, navigate to the directory containing the Chrome offline installer and select it:

![chrome](./starter_practice_1_chrome.assets/7zip_3.jpg)

Right-click the Chrome installer file, choose `7-Zip` from the pop-up menu, and then choose `Open archive` from the submenu:

![chrome](./starter_practice_1_chrome.assets/7zip_4.jpg)

The following window then appears:

![chrome](./starter_practice_1_chrome.assets/7zip_5.jpg)

Double-click the updater.7z file with the left mouse button, and the following screen appears:

![chrome](./starter_practice_1_chrome.assets/7zip_6.jpg)

Double-click the bin directory with the left mouse button, and enter the subdirectories level by level: Offline\{99ea5295-a5f3-4478-8d6e-e95ae01ac825}\{8A69D345-D564-463c-AFF1-A69D9E530F96}. The final screen is as follows:

![chrome](./starter_practice_1_chrome.assets/7zip_7.jpg)

Right-click that chrome_installer.exe and choose `Open in current window` from the pop-up menu:

![chrome](./starter_practice_1_chrome.assets/7zip_8.jpg)

The following screen appears:

![chrome](./starter_practice_1_chrome.assets/7zip_9.jpg)

Right-click chrome.7z and choose `Open in current window` from the pop-up menu:

![chrome](./starter_practice_1_chrome.assets/7zip_10.jpg)

After 7-Zip decompresses it, the following screen is displayed:

![chrome](./starter_practice_1_chrome.assets/7zip_11.jpg)

Select the Chrome-bin directory, click the Extract button in the toolbar, and in the dialog that pops up, set the destination directory for extraction to `D:\Programs\`:

![chrome](./starter_practice_1_chrome.assets/7zip_12.jpg)

Click the OK button. Then close all 7-Zip windows.



## 2. Making Chrome Portable


Open `D:\Programs\` with Windows File Explorer, rename the `Chrome-bin` directory to `Chrome`, and then enter the `Chrome` directory:

![chrome](./starter_practice_1_chrome.assets/chrome_1.jpg)

Press and hold the right mouse button on chrome.exe and drag it to an empty area in the current directory:

![chrome](./starter_practice_1_chrome.assets/chrome_2.jpg)

Release the right mouse button and choose `Create shortcut here` from the pop-up menu:

![chrome](./starter_practice_1_chrome.assets/chrome_3.jpg)

Then change the shortcut file name from `chrome.exe` to `chrome`, and create a `UserData` subdirectory:

![chrome](./starter_practice_1_chrome.assets/chrome_4.jpg)

Right-click the chrome shortcut and choose `Properties` from the pop-up menu:

![chrome](./starter_practice_1_chrome.assets/chrome_5.jpg)

In the Target text box, add parameters so that it finally becomes:
```
D:\Programs\Chrome\chrome.exe --disable-infobars --user-data-dir=D:\Programs\Chrome\UserData
```

![chrome](./starter_practice_1_chrome.assets/chrome_6.jpg)

Click the OK button and close the Properties dialog.

Double-click the chrome shortcut with the left mouse button to run Chrome:

![chrome](./starter_practice_1_chrome.assets/chrome_7.jpg)

At this point Chrome is already a portable version, and its data will all be saved in the UserData subdirectory.


## 3. Putting Chrome into Starter


Move the mouse to the Starter docked area and press the button on the Starter main window to open the program list:

![starter](./starter_practice_1_chrome.assets/starter_1.jpg)

In Windows File Explorer, press and hold the left mouse button on the chrome shortcut and drag it toward Starter's program list:

![starter](./starter_practice_1_chrome.assets/starter_2.jpg)

Drag it into Starter's program list:

![starter](./starter_practice_1_chrome.assets/starter_3.jpg)

Release the mouse, and chrome will be added to Starter's program list:

![starter](./starter_practice_1_chrome.assets/starter_4.jpg)

In Starter's program list, right-click the chrome icon and choose `Properties` from the pop-up menu. You can see that the shortcut has been correctly parsed:

![starter](./starter_practice_1_chrome.assets/starter_5.jpg)

Now you can click the Chrome icon in Starter to run it!

![starter](./starter_practice_1_chrome.assets/starter_6.jpg)
