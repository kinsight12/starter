# Starter 实战(3)：WPS

本文介绍如何把 `WPS Office`，与操作系统解耦，放入`Starter`中进行管理。

WPS Office，是大家常用的办公软件。我们希望操作系统启动完成后，WPS Office 软件就立刻处于可用状态。
因此，我们需要Starter在随操作系统启动的过程中，就把WPS Office 自动注入到系统中，无需我们再做任何额外的动作。

本文详细介绍如何实现这样的效果。


## 一、提取 WPS 文件


我们可以从网上下载 WPS 绿色精简版，这样体积比较小，常用的功能基本都有，完全能够满足日常办公的需要。
这里，以 WPS V10 为例进行介绍。

原始软件包：WPS绿色纯净版(无联网功能) v10.1.0.6876
文件名：WPS绿色纯净版(无联网功能) v10.1.0.6876.zip
大小：78.6MB

用Winrar或者Winzip软件，打开WPS软件包，将里面的`WPS Office.10.1.0.6876(无联网功能)`目录直接拖拽到 `D:\Programs\` 目录下，将其改名为 `wps`，然后进入`wps`子目录：

![wps](./starter_practice_3_wps.assets/wps_1.jpg)

目录下有个 `绿化和卸载.bat` 文件，既能绿化安装，又能卸载。

我们把这个文件复制一份，复制出来的文件改名为 install.bat。

我们先双击 install.bat 运行它，观察它的安装行为：

![wps](./starter_practice_3_wps.assets/wps_2.jpg)

它打开了一个新的控制台窗口，设置了窗口背景，窗口中3个选项：输入1，2，3分别对应绿化、创建桌面图标、卸载。我们输入数字 1，按回车：

![wps](./starter_practice_3_wps.assets/wps_3.jpg)

顺利安装完成。

下面，我们就需要修改 install.bat, 让其只负责安装，并且无需用户输入。

先重启操作系统，这样还原软件就能把我们刚才安装的痕迹都清除掉。


## 二、install.bat 脚本修改


我们修改`install.bat`安装脚本，要实现如下目标：
1. 只负责安装
2. 脚本执行过程中，与用户无任何交互
3. 不要打开新的命令行窗口。如果当前就是在命令行窗口中运行的，那么就直接输出到当前窗口中。
4. 不要对现有的命令行窗口外观做任何修改。


因此，我们需要懂一些 Windows批处理文件的命令，这样才能对`install.bat`的代码进行阅读和修改。

具体如下：

1. 只负责安装
   - 把里面的创建桌面图标、卸载这些功能对应的代码都删掉。
   
2. 脚本执行过程中，与用户无交互
   - 删除菜单
   - 删除接收用户输入及判断的代码

3. 不打开新的命令行窗口：
   - 删掉对应的vbs执行代码

4. 不要对现有的命令行窗口外观做任何修改。
   - 删掉设置Title、窗口大小、颜色的代码

改好后，保存文件。

现在我们右键点Windows开始按钮，弹出菜单中选择 "运行"，输入 cmd 回车，进入命令行界面，切换到 D:\Programs\wps 目录，执行 install.bat :

![wps](./starter_practice_3_wps.assets/wps_4.jpg)

可以看到，修改的目标都已经实现。

至此， install.bat 修改完毕。我放在[这里](./starter_practice_3_wps.assets/install.bat)，供大家参考。


## 三、将 wps 放入Starter中


我通常把 starter.exe 放到 D:\Programs\Starter\ 目录下，我们在这个目录下创建一个 `run.bat` 文件，内容如下：

```bat
@echo off

call D:\Programs\wps\install.bat
```

然后在 Starter 的主窗口中，点右键，选择“选项”菜单：

![starter](./starter_practice_3_wps.assets/starter_1.jpg)

在运行的文本框中，输入 `run.bat` ，并且确认 “随系统启动” 已经被勾选上，按确定按钮。
这样，Starter在随Windows启动过程中，就会自动执行 `run.bat` 文件，完成Office 的自动注入过程。


WPS 办公套件，包含的核心软件有：
- 字处理器软件： office6\wps.exe
- 表格软件: office6\et.exe
- 幻灯片演示软件： office6\wpp.exe


我们可以给Starter 新建一个组，组名叫`WPS`，把这三个核心软件拖拽到WPS组中，完成后如下图所示：

![starter](./starter_practice_3_wps.assets/starter_2.jpg)


至此，每次我们开机进入Windows系统，WPS软件都自动就绪，我们双击 WPS文件可以直接调起对应的WPS软件来打开它，我们也可以通过点击Starter中的WPS程序图标来运行它，非常便捷。


------
Starter 3.0 免费版发布： https://github.com/kinsight12/starter


