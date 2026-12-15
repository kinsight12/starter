# Starter in Practice (9): Krokiet—The Ultimate Tool for Cleaning Up Duplicate Files

As you use your hard drive, it gradually fills up. Photo albums, media libraries, e-books, software directories, and project documents become cluttered with duplicate files. After copying and backing them up several times, even you can’t tell which one is the original. Many duplicate file checkers only compare filenames, which can easily lead to missed or false positives; Krokiet helps you accurately pinpoint all redundant files and free up disk space.

`Krokiet` Completely open-source and free, built on a Rust core engine and paired with the Slint UI framework, it offers fast scanning speeds, low resource usage, and support for Windows, macOS, and Linux. It also offers a portable version that’s ready to use right out of the box—simply unzip and run it directly on multiple computers. It contains no bundled software, no ads, and does not start automatically in the background. All processing is done entirely locally; no files are uploaded, ensuring your privacy and security.

`Krokiet`More than just a simple “duplicate file finder,” it’s a one-stop toolkit for detecting redundant files on your disk:
✅ **Precise Duplicate File Detection**: Supports multiple comparisons based on filename, file size, and BLAKE3 hash values, truly comparing file contents. Even if two files have completely different names, as long as their contents match, they will be identified—overcoming the limitation of ordinary tools that only check filenames.
✅ **Similar Media Detection**: Identifies similar images with different resolutions, watermarks, or those that have been cropped or compressed; when paired with FFmpeg, it can also search for similar videos and audio files—making it an essential tool for organizing photo albums and video clip libraries, ideal for photographers and video editors.
✅ **Batch Cleanup of Junk Files**: With a single click, detect oversized files, blank files, empty folders, temporary cache files, and corrupted or invalid files—helping you quickly pinpoint space-wasting “hidden junk.” It pairs perfectly with TreeSize Free: TreeSize analyzes storage distribution, while Krokiet cleans up duplicates and redundancies.
✅ **Flexible Filtering and Actions**: After scanning, you can preview files by group, check boxes to keep copies, directly open the corresponding directory, or move or delete files. The scanning process is fully controllable—you can pause or stop it at any time. It does not force cleanup; all deletion actions require your manual confirmation, minimizing the risk of accidentally deleting important data.


This article explains how to `Krokiet`, add`Starter`Managed within.


## I. Installation `Krokiet`

`Krokiet`The previous generation of this product was called `czkawka`, Development has now been officially discontinued`czkawka`, a complete shift `Krokiet`. But the GitHub repository URL hasn't changed,`czkawka`and`Krokiet`In the warehouse`Release`It's all on the page.
`Krokiet` Download link:`https://github.com/qarmin/czkawka/releases/`
Latest version 12.0.2—let's download it `windows_krokiet_on_windows_all_backends.zip` , 27.4 MB in size.

Open `windows_krokiet_on_windows_all_backends.zip` File:

![Krokiet](./starter_practice_9_krokiet.assets/krokiet_1.jpg)

Click the "Extract To" button on the toolbar, then enter the destination path `D:\Programs\krokiet` ：

![Krokiet](./starter_practice_9_krokiet.assets/krokiet_2.jpg)

Click the "OK" button. Let's take a look. `D:\Programs\krokiet` Files in the directory:

![Krokiet](./starter_practice_9_krokiet.assets/krokiet_3.jpg)

The `krokiet.exe` file in the directory is an executable; the rest are scripts used to launch it.

We double-click `krokiet_winit_software.bat`，`Krokiet`The main interface is shown below:

![Krokiet](./starter_practice_9_krokiet.assets/krokiet_4.jpg)

The default interface uses a dark theme. If you're not used to it, you can switch to a light theme: Click the gear icon above the "Scan" button on the left to open the settings menu, then uncheck the box next to "Dark Theme", press "Save" button:

![Krokiet](./starter_practice_9_krokiet.assets/krokiet_5.jpg)

Click "Duplicate Files" on the left again to return to the main screen:

![Krokiet](./starter_practice_9_krokiet.assets/krokiet_6.jpg)

The Krokiet main interface can be divided into five areas, labeled with numbers, as shown in the figure below:

![Krokiet](./starter_practice_9_krokiet.assets/krokiet_7.jpg)

Explanation as follows:
1. This section specifies which directories and files to scan. You can scan multiple directories and files simultaneously.
2. This section specifies which directories and files to exclude.
3. This section allows you to select the purpose of the scan—such as searching for duplicate files, empty folders, large files, empty files, temporary files, similar images, similar videos, and more.
4. This section contains the action buttons.
5. This section displays the scan results, and you can perform actions on files and directories.

Let’s demonstrate this with an example: scanning for duplicate files on Drive E:

In Section 1, click the “folder icon” button to add Drive E:

![Krokiet](./starter_practice_9_krokiet.assets/krokiet_8.jpg)

Then click the "Scan" button in Area 4, and the scan results appear immediately:

![Krokiet](./starter_practice_9_krokiet.assets/krokiet_9.jpg)

For these duplicate files, check the box at the beginning of each row, then click the "Delete" button in Section 4. You can also right-click to perform these actions.

As for empty folders, large files, empty files, temporary files, similar images, similar videos, and so on, the procedures are very similar to those described above and will not be repeated here.


## II. Using`Starter`Management`Krokiet`

`Krokiet` The information is stored in two locations:
- Configuration information is stored in `%APPDATA%\Qarmin\Krokiet` Under the directory
- Cache information is stored in `%LOCALAPPDATA%\Qarmin\Czkawka` In the directory

If we have system restore software installed, Krokiet's data will be lost every time the operating system restarts. Therefore, we need to write two scripts to back up and restore this data. Specifically:
- Write a `backup.bat` Script, in`Krokiet`Back up data when the software exits
- Write a `install.bat` Script, in`Krokiet`Restore the backup files before running the software

To avoid`krokiet`The directory structure got messed up, so we`krokiet`Create a subdirectory in the directory`install`, Place both the script and the backup data in`install`In the subdirectory, create a nested directory `AppData\Qarmin\Krokiet` and `LocalAppData\Qarmin\Czkawka` Subdirectory structure. Here's what it will look like when finished:

![Krokiet](./starter_practice_9_krokiet.assets/krokiet_10.jpg)

`backup.bat` The script is as follows:

![Krokiet](./starter_practice_9_krokiet.assets/krokiet_11.jpg)

`install.bat` The script is as follows:

![Krokiet](./starter_practice_9_krokiet.assets/krokiet_12.jpg)

First, double-click `backup.bat` Run the script to see if the backup was successful.

Now let's go back to `D:\Programs\krokiet`Table of Contents, put `krokiet_winit_software.bat` Drag and drop the file into the Starter's list of programs:

![Krokiet](./starter_practice_9_krokiet.assets/krokiet_13.jpg)

Then right-click `krokiet_winit_software.bat`Click the icon and select "Properties" from the pop-up menu:

![Krokiet](./starter_practice_9_krokiet.assets/krokiet_14.jpg)

In the Properties window, we need to configure the relevant information as follows:

![Krokiet](./starter_practice_9_krokiet.assets/krokiet_15.jpg)

Configuration information, including:
- Icon file: Set to `D:\Programs\krokiet\krokiet.exe`, This will ensure that the icons in the program list display correctly
- Initial command: A script that must be executed before running the program; set it to `install\install.bat`
- Program Exit: To monitor which program exits, set it to `D:\Programs\krokiet\krokiet.exe`
- Exit command: Which script should be executed when the monitored program exits. Set to `install\backup.bat`
- Note: Change to `krokiet`

Once you've finished configuring the settings, click the "Apply" button, close the Properties dialog box, and return to the program list screen. The icon should now be displayed correctly:

![Krokiet](./starter_practice_9_krokiet.assets/krokiet_16.jpg)

Reinstall the operating system and let the recovery software perform a clean wipe.`krokiet`information. After logging back into the system, click in Starter `krokiet`, to see if it runs normally and if the previous configuration settings have been correctly restored.


------
Starter V3.0 Free Edition Released: https://github.com/kinsight12/starter

