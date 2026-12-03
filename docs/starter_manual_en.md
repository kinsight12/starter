# <center>Starter Product User Manual</center>
<center>Starter V3.0.0</center>

## Getting Started

Starter is distributed as zip packages. This release includes two packages:
| Package | Size | Description |
| ------ | ---- | ---- |
| starter_x86.zip | 0.07M  | For x86/x64, supports Windows XP and higher version Windows |
| starter_x64.zip | 0.2M  | For x64, supports Windows 7 and higher version Windows, requires VC++ 2005 Redistributable |

After downloading, extract the package. It contains only a single `starter.exe` file. Place it in any directory, for example `D:\Programs\Starter\`.
Note: **DO NOT place it on the C: drive!** This is extremely important! 
To repeat: **DO NOT place it on the C: drive!!**

Double-click `starter.exe` to launch it. After launch, the Starter main window appears in the upper-left corner of the screen:

![Start](../img/docs/manual/en/starter.jpg)

## Quick Start

The Starter main window consists of two parts, as shown below:

![Main Area](../img/docs/manual/en/main_area.jpg)

First, the right side: the right side is the drag area. When you move the mouse over this area, the mouse pointer changes to a drag shape:

![Drag](../img/docs/manual/drag.jpg)

Press and hold the left mouse button to drag Starter to another position.
If the new position is close to the edge of the screen, Starter will automatically dock to the screen edge:

![dock](../img/docs/manual/en/dock.jpg)

It can automatically dock to all four edges: top, bottom, left, and right. When the mouse moves over it, Starter automatically appears again:

![undock](../img/docs/manual/en/undock.jpg)

Normally, we keep Starter docked at the screen edge so that the screen space is freed up for work.

Now look at the left side. The left area is a button. Pressing the left mouse button opens the application list:

![proglist](../img/docs/manual/proglist.jpg)

The first time Starter runs, it adds two programs by default: Windows Explorer and Notepad.
When the mouse moves over a program icon, the icon is automatically highlighted and the program description is displayed:

![hover](../img/docs/manual/hover.jpg)

Left-click a program icon to run that program:
![progrun](../img/docs/manual/progrun.jpg)
After the application starts, Starter automatically collapses the program list and docks back to the screen edge.

Let us look at the application list in detail:

![proglist](../img/docs/manual/en/proglist_area.jpg)

Multiple applications are placed in a group. The text in front of the group is the group name, and the row of icons after it are the applications in that group.

You can add a new group: right-click on the group name,

![proglist_menu_add_group](../img/docs/manual/en/proglist_menu_add_group.jpg)

and choose "Add Group" from the pop-up menu:

![dlg_add_group](../img/docs/manual/en/dlg_add_group.jpg)

You can name the group arbitrarily. For example, enter `Tools` as the new group name and click OK to add a new group named Tools:

![add_group_result](../img/docs/manual/add_group_result.jpg)

This group currently has no members. You can drag any file into this group, including executable files, directories, shortcuts, various documents, images, and so on.
For example, if we want to put the Windows Calculator program into the Tools group: find `calc.exe` in the `C:\Windows\System32` directory and drag it with the left mouse button:

![drag_calc](../img/docs/manual/en/drag_calc_1.jpg)

Drag it to the program list area of the Tools group:

![drag_calc2](../img/docs/manual/en/drag_calc_2.jpg)

Release the left mouse button, and the Calculator program is added to the Tools group:

![drag_calc3](../img/docs/manual/en/drag_calc_3.jpg)


By adding groups and dragging programs, you can easily organize your workbench. Programs and documents of the same kind can be placed in one group, reducing the time spent searching through layers in File Explorer. This significantly improves work efficiency and lets us focus on the work content rather than finding programs and documents.

After effective organization, a user's program list may look like this:

![proglist](../img/docs/manual/starter_proglist.jpg)


The order of groups can be adjusted: for example, to place the Tools group before the Program group, press the left mouse button in the Tools group name area and drag it toward the Program group:

![GroupMove](../img/docs/manual/group_move_1.jpg)

If the mouse position is still within the current group area, the mouse pointer shows a red prohibition sign. When the mouse moves to another group area, the mouse pointer changes:

![GroupMove](../img/docs/manual/group_move_2.jpg)

At this point, release the left mouse button and the group will be placed in the new position:

![GroupMove](../img/docs/manual/group_move_3.jpg)

The background color of a group can also be changed:
In the group name area, right-click and choose "Background" from the pop-up menu:

![GroupBG](../img/docs/manual/en/group_bg_1.jpg)

A color selection dialog will pop up:

![GroupBG](../img/docs/manual/en/group_bg_2.jpg)

Select a new color and click OK to change the group background.

![GroupBG](../img/docs/manual/group_bg_3.jpg)

The positions of applications can be adjusted arbitrarily by dragging:
Place the mouse on an application icon, press and hold the left mouse button, and drag it toward the target position:

![AppMove](../img/docs/manual/app_move_1.jpg)

A vertical line appears in the drag direction to indicate the new position of the application. Here it is being dragged to another group:

![AppMove](../img/docs/manual/app_move_2.jpg)

Release the mouse and the application will be placed in the new position:

![AppMove](../img/docs/manual/app_move_3.jpg)

Moving applications within a group works the same way.

## Configuration Options

In the Starter main window, right-click and choose "Options" from the pop-up menu:

![Options](../img/docs/manual/en/options_1.jpg)

The options window appears:

![Options](../img/docs/manual/en/options_2.jpg)

The options are described below:
- Language: Sets the language of the interface. Three languages are supported: English, Simplified Chinese, and Traditional Chinese. The interface switches immediately after the change.

![Options](../img/docs/manual/en/options_3.jpg)

- Background: Sets the background color of the Starter main window. Click the color block to open a color settings window.
- Icon Size: Sets the size of the icons in the application list. Three sizes are available: large, medium, and small.
- Show Group Names: When checked, group names are displayed in the program list. When unchecked, group names are hidden, which saves display space and makes the interface cleaner.
- Start with System: Checked by default, meaning Starter starts with the operating system. Uncheck it to prevent automatic startup.
- Run: You can configure a script file that Starter automatically runs when it starts. Usually a bat or cmd batch file is used to batch-inject applications.



## Advanced

In the application list, right-click an application icon and choose "Properties" from the pop-up menu:

![Options](../img/docs/manual/en/app_properties_1.jpg)

The properties window appears:

![Options](../img/docs/manual/en/app_properties_2.jpg)

The properties are described below:
- Program: The application to run. It can also be a script, document, image, or any type of file. If it is not an executable file or script, the associated application will be launched to open it.
Both absolute and relative paths are supported. If a relative path is used, a working directory must be provided, and the path is relative to the working directory.
Clicking the button on the far right opens a file dialog where you can select the program to run.
- Parameters: Parameters for running the application. Optional; leave blank if not needed. The button on the far right of the parameters field opens the directory where the program is located.
- Working Directory: The working directory for running the program. Optional. If not set, the working directory is the directory where the application is located.
- Icon File: You can specify a file to use as the displayed icon. This file can be any file, and the icon that Windows File Explorer displays for it by default will be used. Optional. Clicking the button on the far right opens a file selection dialog.
- Initial Command: An initial command that must be run before the program runs. Optional. It is usually used to initialize the program, for example, copying some files into the system, writing to the registry, and so on.
- Exit Program, Exit Command: These two options are related. Some programs store configuration files, caches, data, and so on in a subdirectory under `%APPDATA%` or `%LOCALAPPDATA%`. Therefore, we need to back up this data when the application exits, so that the new data is not lost when Windows restarts. The exit command configures a script used to back up the data.
The corresponding initial command copies this data back to the corresponding directories in the system, so that after the operating system restarts, the application data is still up to date.
Within one Windows session, if a program is started and exited multiple times, the initial command is executed only once.
Exit Program specifies which program exit to monitor. By default, it is the program that was run. However, in some scenarios the program that is run is a script, and the script starts other applications. In such cases, the exit program to be monitored is not the program that was started.
- Comment: A comment or description for the application. When the mouse hovers over the application icon, these comments are displayed.
- Single Instance: Only one instance of this application can be started.
- Administrator: The program needs administrator privileges to start.
- Kill: When Starter exits, the monitored program should also be forcibly terminated.

The second item in the application menu is "Locate":

![Locate](../img/docs/manual/en/app_locate_1.jpg)

After selecting it, the directory where the application is located opens, and the specified program is selected.

![Locate](../img/docs/manual/en/app_locate_2.jpg)


The third item in the application menu is "Clone":

![Clone](../img/docs/manual/en/app_clone_1.jpg)

After selecting it, a program is added to the right of the current program. The initial property settings of this new program are exactly the same as the current program. A properties dialog will pop up for further modification:

![Clone](../img/docs/manual/en/app_clone_2.jpg)

This function is usually used when multiple programs in one directory are added and they share some of the same configuration parameters, or when a program has multiple versions that differ only in directory location while parameters and other information are exactly the same or similar.

The fourth item in the application menu is "Delete":

![Delete](../img/docs/manual/en/app_delete_1.jpg)

After selecting it, the program is deleted directly without confirmation. Note that this only removes the program from Starter's program list; it does not delete the program file from the disk.

## Other Functions

In the group name area of the program list, the first item in the right-click pop-up menu is "Hide":

![Hide](../img/docs/manual/en/starter_hide_1.jpg)

After selecting it, the program list is closed and the Starter main window returns to the docked state.

The second item in the pop-up menu is "Add Program": it adds a program to the group where the mouse is currently located. The program properties window pops up, and you can fill it in yourself.

![AddApp](../img/docs/manual/en/add_app_1.jpg)

The third item in the pop-up menu is "Add Group", which has been introduced above.

The fourth item in the pop-up menu is "Rename Group". After selecting it, a dialog for modifying the group name pops up:

![GroupNameModify](../img/docs/manual/en/group_name_modify_1.jpg)

Enter the new group name and click OK to modify it.

The fifth item in the pop-up menu is "Delete Group". After selecting it, a confirmation dialog for deleting the group pops up:

![GroupDelete](../img/docs/manual/en/group_delete_1.jpg)

Click OK to delete it, or click Cancel to abandon the deletion.

In the Starter main window, right-click to open Starter's main menu:

![StarterMenu](../img/docs/manual/en/starter_menu_1.jpg)

The first item in the pop-up menu is "Add Group": its function is exactly the same as adding a group in the program list. If all groups in the program list have been accidentally deleted, this is the only way to add the first group again.

The second item in the pop-up menu is "Options", which has been introduced above.

The third item in the pop-up menu is "Donate". Selecting it opens a donation window that supports WeChat Pay and Alipay. If you are satisfied with this software and it has truly brought you value, please donate to the author. Thank you very much!

The fourth item in the pop-up menu is "About", which displays version information, author information, copyright information, and so on for the Starter software. The free version of Starter is intended for individual users and is promised to remain permanently free for life. Commercial use is prohibited.

The fifth item in the pop-up menu is "Leave". When we need to leave the computer, we can select this item, which locks the Windows screen and turns off the monitor to enter power-saving mode.

The sixth item in the pop-up menu is "Exit". Selecting this item exits Starter.

