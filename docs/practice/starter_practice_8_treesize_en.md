# Starter in Practice (8): TreeSizeFree—A Powerful Tool for Disk Space Analysis

Do you often find yourself in this situation: Windows alerts you that disk space is running low, with the C, D, and E drives showing red warning icons, but when you open File Explorer, you can’t see the actual size of the folders and have no idea what’s taking up those tens of gigabytes of space? If you want to reclaim hard drive space in a rational and precise way, TreeSize Free from JAM Software is a time-tested, free disk space analysis tool.

Its core capability is to break down disk space usage layer by layer. Select a partition or a single folder to start scanning. It displays each directory level in a tree-style list, automatically calculating the total space used—including subfolders—and drilling down all the way to individual files. You can view the results in real time during the scan, without having to wait for the entire disk to finish processing; Combined with the Treemap heatmap, large color blocks correspond to oversized files and folders, allowing you to pinpoint “space thieves” at a glance—hidden caches, old backups, expired screen recordings, and unused installation packages have nowhere to hide.


This article explains how to `TreeSizeFree`, add`Starter`Managed within.


## I. Installation `TreeSizeFree`

The official download link for TreeSizeFree is: https://www.jam-software.com/treesize. The latest version is 4.8.1.160.
However, version 4.8 is too large—it takes up over 80 MB after installation!

Therefore, we downloaded version 4.4 from the internet. The file is named TreeSizeFree v4.4.2.514-Portable.zip; this is the portable version, which is 8 MB in size.

Open this compressed file:

![TreeSize](./starter_practice_8_treesize.assets/treesize_1.jpg)

Click "Extract To" on the toolbar:

![TreeSize](./starter_practice_8_treesize.assets/treesize_2.jpg)

Destination path, enter `D:\Programs\TreeSizeFree` , then click the "OK" button.

![TreeSize](./starter_practice_8_treesize.assets/treesize_3.jpg)

Double-click `TreeSizeFree.exe` Run it:

![TreeSize](./starter_practice_8_treesize.assets/treesize_4.jpg)

The default interface is in English, but it actually supports multiple languages. Click `Options`, then click `Language`, a list of languages pops up:

![TreeSize](./starter_practice_8_treesize.assets/treesize_5.jpg)

We selected "Chinese (Simplified)," and the interface changed to:

![TreeSize](./starter_practice_8_treesize.assets/treesize_6.jpg)

Click "File," then select "Select Directory to Scan" from the pop-up menu:

![TreeSize](./starter_practice_8_treesize.assets/treesize_7.jpg)

A selection dialog box will appear, allowing you to select a disk partition or a specific directory:

![TreeSize](./starter_practice_8_treesize.assets/treesize_8.jpg)

Select Drive C, and TreeSizeFree will quickly display the amount of space occupied by each directory and file on Drive C:

![TreeSize](./starter_practice_8_treesize.assets/treesize_9.jpg)

You can expand the directory tree level by level to view the disk space used by the subdirectories and files at each level:

![TreeSize](./starter_practice_8_treesize.assets/treesize_10.jpg)

It’s very intuitive and easy to use.


## II. Managing TreeSizeFree with Starter

To run TreeSize, you still have to open Windows Explorer, navigate to Drive D, go to the Programs directory, then to the TreeSizeFree directory, and finally run TreeSizeFree.exe. This process is way too cumbersome!

Let’s add TreeSizeFree to Starter to enable one-click launching. Here’s how:

Simply drag and drop TreeSizeFree.exe into Starter’s program list:

![TreeSize](./starter_practice_8_treesize.assets/starter_treesize_1.gif)

After that, you can simply click the TreeSizeFree icon in Starter to launch it with a single click—it’s very convenient! Give it a try.


------
Starter V3.0 Free Edition Released: https://github.com/kinsight12/starter

