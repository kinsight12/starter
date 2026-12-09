# Starter in Practice (3): WPS

This article explains how to decouple `WPS Office` from the operating system and manage it within `Starter`.

WPS Office is a commonly used office software suite. We want WPS Office to be immediately available after the operating system finishes booting.
Therefore, we need Starter to automatically inject WPS Office into the system during its startup with the operating system, without any additional action on our part.

This article explains in detail how to achieve this effect.


## 1. Extracting the WPS Files


We can download a green/portable slimmed-down version of WPS from the internet, which is relatively small in size, basically includes the commonly used functions, and fully meets the needs of daily office work.
Here, WPS V10 is used as an example.

Original software package: WPS Green Pure Edition (No Internet Function) v10.1.0.6876
File name: WPS绿色纯净版(无联网功能) v10.1.0.6876.zip
Size: 78.6MB

Use WinRAR or WinZip to open the WPS software package, drag the `WPS Office.10.1.0.6876(无联网功能)` directory inside directly to the `D:\Programs\` directory, rename it to `wps`, and then enter the `wps` subdirectory:

![wps](./starter_practice_3_wps.assets/wps_1.jpg)

There is a `绿化和卸载.bat` (Green Install and Uninstall.bat) file in the directory, which can both perform green installation and uninstallation.

Make a copy of this file and rename the copied file to install.bat.

First, double-click install.bat to run it and observe its installation behavior:

![wps](./starter_practice_3_wps.assets/wps_2.jpg)

It opened a new console window, set the window background, and there are 3 options in the window: entering 1, 2, or 3 corresponds to green installation, creating desktop icons, and uninstallation respectively. We enter the number 1 and press Enter:

![wps](./starter_practice_3_wps.assets/wps_3.jpg)

The installation is successfully completed.

Next, we need to modify install.bat so that it is only responsible for installation and requires no user input.

First, restart the operating system so that the restore software can clear all traces of the installation we just performed.


## 2. Modifying the install.bat Script


We modify the `install.bat` installation script to achieve the following goals:
1. Only responsible for installation
2. No interaction with the user during script execution
3. Do not open a new command-line window. If it is already running in a command-line window, output directly to the current window.
4. Do not make any modifications to the appearance of the existing command-line window.


Therefore, we need to know some Windows batch file commands in order to read and modify the code in `install.bat`.

The details are as follows:

1. Only responsible for installation
   - Delete all the code corresponding to creating desktop icons and uninstallation.
   
2. No interaction with the user during script execution
   - Delete the menu
   - Delete the code that receives user input and makes judgments

3. Do not open a new command-line window:
   - Delete the corresponding VBS execution code

4. Do not modify the appearance of the existing command-line window.
   - Delete the code that sets the Title, window size, and color

After the modifications, save the file.

Now right-click the Windows Start button, choose "Run" from the pop-up menu, type cmd and press Enter to enter the command-line interface, switch to the D:\Programs\wps directory, and run install.bat:

![wps](./starter_practice_3_wps.assets/wps_4.jpg)

You can see that all the modification goals have been achieved.

At this point, the modification of install.bat is complete. I have placed it [here](./starter_practice_3_wps.assets/install.bat) for your reference.


## 3. Putting WPS into Starter


I usually put starter.exe in the D:\Programs\Starter\ directory. In this directory, we create a `run.bat` file with the following content:

```bat
@echo off

call D:\Programs\wps\install.bat

Then in the Starter main window, right-click and choose the "Options" menu:

https://./starter_practice_3_wps.assets/starter_1.jpg

In the Run text box, enter run.bat, and confirm that "Start with System" has been checked, then click the OK button.
In this way, when Starter starts with Windows, it will automatically execute the run.bat file and complete the automatic injection process for Office.

The WPS office suite includes the following core software:

    Word processor: office6\wps.exe

    Spreadsheet software: office6\et.exe

    Presentation software: office6\wpp.exe

We can create a new group for Starter named WPS and drag these three core software programs into the WPS group. The result is shown below:

https://./starter_practice_3_wps.assets/starter_2.jpg

At this point, every time we boot into the Windows system, WPS software is automatically ready. We can double-click a WPS file to directly invoke the corresponding WPS software to open it, and we can also click the WPS program icon in Starter to run it, which is very convenient.

-----
Starter 3.0 Free Edition released: https://github.com/kinsight12/starter


