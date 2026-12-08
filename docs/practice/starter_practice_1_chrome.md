# Starter 实战(1)：Chrome


本文介绍如何把Google Chrome浏览器，与操作系统解耦，放入Starter中进行管理。


## 一、提取Chrome文件


从下面的地址下载Chrome最新版的离线安装包：

| 操作系统 | 版本 | 下载链接 |
| --- | --- | --- |
| Windows | 64位版本 | [ChromeStandaloneSetup64.exe](https://dl.google.com/chrome/install/ChromeStandaloneSetup64.exe) |
| Windows | 32位版本 | [ChromeStandaloneSetup.exe](https://dl.google.com/chrome/install/ChromeStandaloneSetup.exe) |

我们需要从Chrome离线安装包中直接把Chrome可执行程序及相关支持文件都提取出来，需要工具：7zip.
从下面的地址下载7zip的最新版：

| 操作系统 | 版本 | 下载链接 |
| --- | --- | --- |
| Windows | 64位版本 | [7z2606-x64.exe](https://www.7-zip.org/a/7z2606-x64.exe) 或 [7z2606-x64.exe](https://github.com/ip7z/7zip/releases/download/26.06/7z2606-x64.exe) |
| Windows | 32位版本 | [7z2606.exe](https://www.7-zip.org/a/7z2606.exe) 或 [7z2606.exe](https://github.com/ip7z/7zip/releases/download/26.06/7z2606.exe) |


下面都以 64位版本为例进行介绍。32位版本的程序，只是文件名不同，操作步骤都是完全一样的。

运行 `7z2606-x64.exe` ，安装界面如下：

![7zip安装](./starter_practice_1_chrome.assets/7zip_1.jpg)

安装目录默认位 `C:\Program Files\7-Zip\`， 我们改为 `D:\Programs\7-Zip\`,  点 Install 按钮安装，然后出现安装完成界面：

![7zip安装](./starter_practice_1_chrome.assets/7zip_2.jpg)

点`Close`按钮，完成安装。

从Windows 的开始菜单中，找到 `7-Zip File Manager` ，点击运行，出现7Zip 文件管理器主界面，在这个界面中，把目录切换到 chrome离线安装包所在的目录，选中它：

![chrome](./starter_practice_1_chrome.assets/7zip_3.jpg)

鼠标右键点Chrome安装包文件，弹出菜单中选择 `7-Zip`，弹出的二级菜单中选择 `打开压缩包` ：

![chrome](./starter_practice_1_chrome.assets/7zip_4.jpg)

然后弹出如下窗口：

![chrome](./starter_practice_1_chrome.assets/7zip_5.jpg)

鼠标左键双击 updater.7z 文件，出现如下界面：

![chrome](./starter_practice_1_chrome.assets/7zip_6.jpg)

鼠标左键双击bin目录，逐层进入子目录 Offline\{99ea5295-a5f3-4478-8d6e-e95ae01ac825}\{8A69D345-D564-463c-AFF1-A69D9E530F96}，最终界面如下：

![chrome](./starter_practice_1_chrome.assets/7zip_7.jpg)

右键点那个 chrome_installer.exe ，弹出菜单中选择 `当前窗口打开` ：

![chrome](./starter_practice_1_chrome.assets/7zip_8.jpg)

出现如下界面：

![chrome](./starter_practice_1_chrome.assets/7zip_9.jpg)

右键点 chrome.7z, 弹出菜单中选择 `当前窗口打开` ：

![chrome](./starter_practice_1_chrome.assets/7zip_10.jpg)

经过7zip解压后，显示如下界面：

![chrome](./starter_practice_1_chrome.assets/7zip_11.jpg)

选中 Chrome-bin 目录，点工具栏中的解压按钮，弹出的对话框中，把解压的目的目录设置为   `D:\Programs\` ：

![chrome](./starter_practice_1_chrome.assets/7zip_12.jpg)

按确定按钮。然后关闭7zip的全部窗口。



## 二、把Chrome做成便携版


用Windows资源管理器打开 `D:\Programs\`， 把下面的`Chrome-bin` 目录改名为 `Chrome`, 然后进入到`Chrome`目录下：

![chrome](./starter_practice_1_chrome.assets/chrome_1.jpg)

鼠标右键按住chrome.exe, 往当前目录下的空白处拖拽：

![chrome](./starter_practice_1_chrome.assets/chrome_2.jpg)

松开鼠标右键，在弹出的菜单中选择 `在当前位置创建快捷方式` ：

![chrome](./starter_practice_1_chrome.assets/chrome_3.jpg)

然后把快捷方式的文件名从 `chrome.exe` 改为 `chrome` ，再创建一个 `UserData` 子目录：

![chrome](./starter_practice_1_chrome.assets/chrome_4.jpg)

鼠标右键点 chrome快捷方式，弹出的菜单中选择 `属性` ： 

![chrome](./starter_practice_1_chrome.assets/chrome_5.jpg)

在目标的文本框中，增加参数，最后变为：
```
D:\Programs\Chrome\chrome.exe --disable-infobars --user-data-dir=D:\Programs\Chrome\UserData
```

![chrome](./starter_practice_1_chrome.assets/chrome_6.jpg)

按确定按钮，关闭属性对话框。

鼠标左键双击 chrome的快捷方式，运行chrome：

![chrome](./starter_practice_1_chrome.assets/chrome_7.jpg)

此时chrome 已经是便携版了，它的数据都会保存到 UserData 子目录下。


## 三、把Chrome放入Starter中


鼠标移动到 Starter 停靠区，按Starter主界面的按钮，弹出程序列表：

![starter](./starter_practice_1_chrome.assets/starter_1.jpg)

在Windows资源管理器中，鼠标左键按住 chrome快捷方式，向Stater的程序列表中拖拽：

![starter](./starter_practice_1_chrome.assets/starter_2.jpg)

拖拽进Starter的程序列表中：

![starter](./starter_practice_1_chrome.assets/starter_3.jpg)

松开鼠标，chrome就会被加入到 Starter的程序列表中：

![starter](./starter_practice_1_chrome.assets/starter_4.jpg)

在 Starter的程序列表中，鼠标右键点chrome图标，弹出的菜单选择 `属性`，可以看到快捷方式被正确解析出来了 ：

![starter](./starter_practice_1_chrome.assets/starter_5.jpg)

现在就可以在 Starter中，点击 Chrome 图标，来运行它了！

![starter](./starter_practice_1_chrome.assets/starter_6.jpg)


