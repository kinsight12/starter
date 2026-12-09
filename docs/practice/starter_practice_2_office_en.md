# Starter in Practice (2): Office

This article explains how to decouple Microsoft Office from the operating system and manage it within Starter.

Microsoft Office is a commonly used office software suite. We want Office to be immediately available after the operating system finishes booting.
Therefore, we need Starter to automatically inject Microsoft Office into the system during its startup with the operating system, without any additional action on our part.

This article explains in detail how to achieve this effect.


## 1. Extracting the Office Files


We can download a green/portable slimmed-down version of Office from the internet, which is relatively small in size, basically includes the commonly used functions, and fully meets the needs of daily office work.
Here, Office 2010 is used as an example.

Original software package: Office 2010 Four-in-One Green Slimmed Edition
File name: Office2010_4in1_20241205.7z
Size: 85MB

Use WinRAR or 7-Zip to open the Office software package, drag the Office2010 directory inside directly to the `D:\Programs\` directory, and then enter the Office2010 subdirectory:

![office](./starter_practice_2_office.assets/office_1.jpg)

There are two batch files in the directory:
`!)inst.cmd` is used for green installation, and `-)unist.cmd` is used for uninstallation.
Here we only need `!)inst.cmd`; rename it to install.cmd.

First, double-click install.cmd to run it and observe its installation behavior:

![office](./starter_practice_2_office.assets/office_2.jpg)

It opened a new console window, set the window background, and there was an error message in the window: "The system cannot find the file specified." In the end, only shortcuts for Word and Excel were created on the desktop; there were no shortcuts for PowerPoint and Access.

Next, we need to modify install.cmd to solve all these problems.

First, restart the operating system so that the restore software can clear all traces of the installation we just performed.


## 2. Modifying the install.cmd Script


We modify the `install.cmd` installation script to achieve the following goals:
1. No interaction with the user during script execution
2. Do not open a new command-line window. If it is already running in a command-line window, output directly to the current window.
3. Do not make any modifications to the appearance of the existing command-line window.
4. Solve the error problem
5. Complete the functionality: create shortcuts for all four Office applications on the desktop

Therefore, we need to know some Windows batch file commands in order to read and modify the code in `install.cmd`.

The details are as follows:

1. No interaction with the user during script execution
   - Comment out line 17

![office](./starter_practice_2_office.assets/office_3.jpg)

2. Do not open a new command-line window:
   - Delete the latter part of the first line: `&title ★ office2010sp2 绿色精简版 ★`
   - Comment out lines 5 and 150

![office](./starter_practice_2_office.assets/office_4.jpg)

![office](./starter_practice_2_office.assets/office_5.jpg)

3. Do not modify the appearance of the command-line window:
   - Delete the latter part of the first line: `&title ★ office2010sp2 绿色精简版 ★`
   - Comment out lines 2, 8, 36, and 37

![office](./starter_practice_2_office.assets/office_6.jpg)

![office](./starter_practice_2_office.assets/office_7.jpg)

4. Solve the error problem
   - The error is reported on line 54, because there is no data\system subdirectory at all. Comment out this line.

![office](./starter_practice_2_office.assets/office_8.jpg)

5. Complete the functionality: create shortcuts for all four Office applications on the desktop
   - Lines 91 and 92 create shortcuts for Word and Excel on the desktop. Copy these two lines, paste them after, and modify them as follows:

```
mshta VBScript:Execute("Set a=CreateObject(""WScript.Shell""):Set b=a.CreateShortcut(a.SpecialFolders(""Desktop"") & ""\PowerPnt2010.lnk""):b.TargetPath=""%~dp0Office14\POWERPNT.exe"":b.WorkingDirectory=""%~dp0"":b.Arguments=""/q"":b.Save:close")&SET E=完成!
mshta VBScript:Execute("Set a=CreateObject(""WScript.Shell""):Set b=a.CreateShortcut(a.SpecialFolders(""Desktop"") & ""\Access2010.lnk""):b.TargetPath=""%~dp0Office14\MSACCESS.exe"":b.WorkingDirectory=""%~dp0"":b.Save:close")&SET E=完成!
```


Save the file.

Now right-click the Windows Start button, choose "Run" from the pop-up menu, type cmd and press Enter to enter the command-line interface, switch to the D:\Programs\Office2010 directory, and run install.cmd:

![office](./starter_practice_2_office.assets/office_9.jpg)

You can see that all the modification goals have been achieved, and shortcuts for all four Office applications have been successfully created on the desktop.
At this point, the modification of install.cmd is complete. The revised file is placed [here](./starter_practice_2_office.assets/install.cmd) for everyone to reference.


## 3. Putting Office into Starter


I usually put starter.exe in the D:\Programs\Starter\ directory. In this directory, we create a `run.bat` file with the following content:

```bat
@echo off

call D:\Programs\Office2010\install.cmd
```

Then in the Starter main window, right-click and choose the "Options" menu:

![starter](./starter_practice_2_office.assets/starter_1.jpg)

In the Run text box, enter run.bat, and confirm that "Start with System" has been checked, then click the OK button.
In this way, when Starter starts with Windows, it will automatically execute the run.bat file and complete the automatic injection process for Office.

In addition, you can create a new group for Starter named Office and drag the four shortcuts on the desktop into it. The result is shown below:

![starter](./starter_practice_2_office.assets/starter_2.jpg)

At this point, every time we boot into the Windows system, Office software is automatically ready. We can double-click an Office file to directly invoke the corresponding Office software to open it, and we can also click the Office program icon in Starter to run it, which is very convenient.


------
Starter 3.0 Free Edition released: https://github.com/kinsight12/starter
