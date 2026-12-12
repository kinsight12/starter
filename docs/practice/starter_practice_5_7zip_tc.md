# Starter 實戰(5)：7-Zip

本文介紹如何把 `7-Zip`，與操作系統解耦，放入`Starter`中進行管理。

前面介紹的Starter實戰系列文章中，已經介紹了如何用 `7-zip` 來打開各種軟件的安裝包，提取其中的文件。
因此，`7-zip`這款軟件非常特殊，是做軟件綠化、便攜等不可缺少的必備工具。

本文介紹如何把`7-Zip`本身進行綠化，放入`Starter`中進行管理。


## 一、提取 `7-Zip` 文件


7-Zip的官網地址為：www.7-zip.org

從官網下載7-Zip的最新版：

| 操作系統 | 版本 | 下載鏈接 |
| --- | --- | --- |
| Windows | 64位版本 | [7z2606-x64.exe](https://www.7-zip.org/a/7z2606-x64.exe) 或 [7z2606-x64.exe](https://github.com/ip7z/7zip/releases/download/26.06/7z2606-x64.exe) |
| Windows | 32位版本 | [7z2606.exe](https://www.7-zip.org/a/7z2606.exe) 或 [7z2606.exe](https://github.com/ip7z/7zip/releases/download/26.06/7z2606.exe) |

下面都以 64位版本為例進行介紹。32位版本的程序，只是文件名不同，操作步驟都是完全一樣的。

運行 `7z2606-x64.exe` ，安裝界面如下：

![7-zip安裝](./starter_practice_1_chrome.assets/7zip_1.jpg)

安裝目錄默認位 `C:\Program Files\7-Zip\`， 我們改為 `D:\Programs\7-Zip\`,  點 Install 按鈕安裝，然後出現安裝完成界面：

![7-zip安裝](./starter_practice_1_chrome.assets/7zip_2.jpg)

點`Close`按鈕，完成安裝。


## 二、製作便攜版


7-Zip 安裝的過程，其實並沒有向C盤寫入任何文件。因此，它本身就是綠色版。

但是，7-Zip的選項設置信息，是存儲在註冊表中。
另外，`7-Zip` 在Windows資源管理器中集成的鼠標右鍵菜單，是通過註冊動態庫(dll文件)來實現的。

因此，我們要把這些信息提取出來，方便我們隨時將其注入到系統中。

我們在 `D:\Programs\7-Zip` 目錄下創建 `7-zip.reg` 文件，內容如下：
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

文件按 PC、ANSI編碼格式保存。

另外創建 `D:\Programs\7-Zip\install.bat` 文件，內容如下：
```
@echo off
set mydir=%~dp0
set mydir=%mydir:~0,-1%

regedit /s "%mydir%\7-zip.reg"
regsvr32 /s "%mydir%\7-zip.dll"
```

文件按 PC、ANSI編碼格式保存。

我們雙擊執行這個 `install.bat` 文件，就可以把 7-Zip 注入到系統中。
至此，7-Zip的便攜版就做好了。

這兩個檔案的下載連結，在這裡： [7-zip.reg](./starter_practice_5_7zip.assets/7-zip.reg) 和 [install.bat](./starter_practice_5_7zip.assets/install.bat)



## 三、將 7-Zip 放入Starter中


我通常把 starter.exe 放到 D:\Programs\Starter\ 目錄下，我們在這個目錄下創建一個 `run.bat` 文件，內容如下：

```bat
@echo off

call D:\Programs\7-Zip\install.bat
```
如果已經有run.bat 文件， 就把最後一行添加到run.bat文件的末尾即可。

然後在 Starter 的主窗口中，點右鍵，選擇「選項」菜單：

![starter](./starter_practice_2_office.assets/starter_1.jpg)

在運行的文本框中，輸入 run.bat ，並且確認 「隨系統啟動」 已經被勾選上，按確定按鈕。
這樣，Starter在隨Windows啟動過程中，就會自動執行 run.bat 文件，完成 7-Zip 的自動注入過程。

我們也可以把7-Zip拖拽到 Starter的程序列表中：
鼠標左鍵點 Starter 的主窗口按鈕，顯示出程序列表：

![starter](./starter_practice_5_7zip.assets/starter_1.jpg)

將 D:\Programs\7-Zip 目錄下的 7zFM.exe 拖拽到 程序列表中：

![starter](./starter_practice_5_7zip.assets/starter_2.jpg)

![starter](./starter_practice_5_7zip.assets/starter_3.jpg)

![starter](./starter_practice_5_7zip.assets/starter_4.jpg)

點擊7-Zip的圖標，就會啟動運行 7-Zip 的文件管理器軟件：

![7-Zip](./starter_practice_5_7zip.assets/7zip_1.jpg)

這樣，每次操作系統啟動過程中會自動運行Starter軟件，Starter在自己啟動過程中會自動運行 run.bat 文件，完成 7-Zip 軟件的自動注入。
操作系統完成後，用戶在Windows資源管理器中，鼠標右鍵彈出的菜單中就有7-zip的菜單項了。
另外，從Starter的程序列表中也可以點擊圖標來運行7-Zip，非常便捷。大家可以去試試。


-------
Starter V3.0 免費版發佈： https://github.com/kinsight12/starter
