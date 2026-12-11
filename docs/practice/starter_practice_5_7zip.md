# Starter 实战(5)：7-Zip

本文介绍如何把 `7-Zip`，与操作系统解耦，放入`Starter`中进行管理。

前面介绍的Starter实战系列文章中，已经介绍了如何用 `7-zip` 来打开各种软件的安装包，提取其中的文件。
因此，`7-zip`这款软件非常特殊，是做软件绿化、便携等不可缺少的必备工具。

本文介绍如何把`7-Zip`本身进行绿化，放入`Starter`中进行管理。



## 一、提取 `7-Zip` 文件

7-Zip的官网地址为：www.7-zip.org

从官网下载7-Zip的最新版：

| 操作系统 | 版本 | 下载链接 |
| --- | --- | --- |
| Windows | 64位版本 | [7z2606-x64.exe](https://www.7-zip.org/a/7z2606-x64.exe) 或 [7z2606-x64.exe](https://github.com/ip7z/7zip/releases/download/26.06/7z2606-x64.exe) |
| Windows | 32位版本 | [7z2606.exe](https://www.7-zip.org/a/7z2606.exe) 或 [7z2606.exe](https://github.com/ip7z/7zip/releases/download/26.06/7z2606.exe) |


下面都以 64位版本为例进行介绍。32位版本的程序，只是文件名不同，操作步骤都是完全一样的。

运行 `7z2606-x64.exe` ，安装界面如下：

![7-zip安装](./starter_practice_1_chrome.assets/7zip_1.jpg)

安装目录默认位 `C:\Program Files\7-Zip\`， 我们改为 `D:\Programs\7-Zip\`,  点 Install 按钮安装，然后出现安装完成界面：

![7-zip安装](./starter_practice_1_chrome.assets/7zip_2.jpg)

点`Close`按钮，完成安装。


## 二、制作便携版


7-Zip 安装的过程，其实并没有向C盘写入任何文件。因此，它本身就是绿色版。

但是，7-Zip的选项设置信息，是存储在注册表中。
另外，`7-Zip` 在Windows资源管理器中集成的鼠标右键菜单，是通过注册动态库(dll文件)来实现的。

因此，我们要把这些信息提取出来，方便我们随时将其注入到系统中。

我们在 `D:\Programs\7-Zip` 目录下创建 `7-zip.reg` 文件，内容如下：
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
[HKEY_LOCAL_MACHINE\SOFTWARE\Classes\*\shellex\ContextMenuHandlers\7-Zip]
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
文件按 PC、ANSI编码格式保存。


另外创建 `D:\Programs\7-Zip\install.bat` 文件，内容如下：
```
@echo off
set mydir=%~dp0
set mydir=%mydir:~0,-1%

regedit /s "%mydir%\7-zip.reg"
regsvr32  /s "%mydir%\7-zip.dll"
```
文件按 PC、ANSI编码格式保存。


我们双击执行这个 `install.bat` 文件，就可以把 7-Zip 注入到系统中。
至此，7-Zip的便携版就做好了。

这两个文件的下载链接，在这里： [7-zip.reg](./starter_practice_5_7Zip.assets/7-zip.reg) 和 [install.bat](./starter_practice_5_7Zip.assets/install.bat)


## 三、将 7-Zip 放入Starter中

我通常把 starter.exe 放到 D:\Programs\Starter\ 目录下，我们在这个目录下创建一个 `run.bat` 文件，内容如下：

```bat
@echo off

call D:\Programs\7-Zip\install.bat
```
如果已经有`run.bat` 文件， 就把最后一行添加到`run.bat`文件的末尾即可。


然后在 Starter 的主窗口中，点右键，选择“选项”菜单：

![starter](./starter_practice_2_office.assets/starter_1.jpg)

在运行的文本框中，输入 `run.bat` ，并且确认 “随系统启动” 已经被勾选上，按确定按钮。
这样，Starter在随Windows启动过程中，就会自动执行 `run.bat` 文件，完成 `7-Zip` 的自动注入过程。


我们也可以把7-Zip拖拽到 Starter的程序列表中：
鼠标左键点 Starter 的主窗口按钮，显示出程序列表：

![starter](./starter_practice_5_7Zip.assets/starter_1.jpg)

将 `D:\Programs\7-Zip` 目录下的 `7zFM.exe` 拖拽到 程序列表中：

![starter](./starter_practice_5_7Zip.assets/starter_2.jpg)

![starter](./starter_practice_5_7Zip.assets/starter_3.jpg)

![starter](./starter_practice_5_7Zip.assets/starter_4.jpg)


点击7-Zip的图标，就会启动运行 7-Zip 的文件管理器软件：

![7-Zip](./starter_practice_5_7Zip.assets/7Zip_1.jpg)


这样，每次操作系统启动过程中会自动运行Starter软件，Starter在自己启动过程中会自动运行 run.bat 文件，完成 7-Zip 软件的自动注入。
操作系统完成后，用户在Windows资源管理器中，鼠标右键弹出的菜单中就有7-zip的菜单项了。
另外，从Starter的程序列表中也可以点击图标来运行7-Zip，非常便捷。大家可以去试试。


------
Starter V3.0 免费版发布： https://github.com/kinsight12/starter


