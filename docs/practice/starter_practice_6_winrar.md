# Starter 实战(6)：WinRAR

本文介绍如何把 `WinRAR`，与操作系统解耦，放入`Starter`中进行管理。

`WinRAR` 是一款非常流行的压缩解压缩软件，功能易用、界面整洁，因此得到了广泛的使用。

本文介绍如何把`WinRAR`本身进行绿化，放入`Starter`中进行管理。



## 一、安装 `WinRAR`

我们先下载 `WinRAR` 软件，把它安装一次，观察它的安装行为。（在系统还原软件的防护下，重启即可清除掉安装痕迹）

WinRAR的官网地址为：www.win-rar.com

从官网下载WinRAR的最新版 7.23 简体中文版，https://www.rarlab.com/rar/winrar-x64-723sc.exe
文件名为 winrar-x64-723sc.exe 。双击这个文件，开始安装：

![WinRAR](./starter_practice_6_winrar.assets/winrar_1.jpg)

安装的目标文件夹默认是 `C:\Program Files\WinRAR`， 咱们改成 `D:\Programs\WinRAR`，按`安装`按钮继续：

![WinRAR](./starter_practice_6_winrar.assets/winrar_2.jpg)

在`外壳集成`中，选中 `层的关联菜单`， 按`确定`按钮继续：

![WinRAR](./starter_practice_6_winrar.assets/winrar_3.jpg)

出现安装完成界面，按`完成`按钮结束安装。

在Windows的开始菜单中，已经出现了 `WinRAR` 程序组，运行其中的 `WinRAR`，出现主界面：

![WinRAR](./starter_practice_6_winrar.assets/winrar_4.jpg)

点菜单 `选项` -> `设置` ：

![WinRAR](./starter_practice_6_winrar.assets/winrar_5.jpg)

显示设置界面:

![WinRAR](./starter_practice_6_winrar.assets/winrar_6.jpg)

设置界面中，可以按自己的喜欢进行设置。我通常会切换到`路径`页面，设置解压文件的默认路径为 `D:\Temp` :

![WinRAR](./starter_practice_6_winrar.assets/winrar_7.jpg)

设置好后，按`确定`按钮，关闭设置界面。然后关闭WinRAR 程序。


我们设置好的信息，被WinRAR保存到哪里了呢？
我们先到WinRAR的安装目录 D:\Programs\WinRAR 目录下看一下：

![WinRAR](./starter_practice_6_winrar.assets/winrar_8.jpg)

按时间逆序排列，只有 rarnew.dat 和 zipnew.dat 两个文件是刚生成的，并且这两个文件不像是用来保存咱们刚才设置的配置信息的。

因此，咱们进行追查，去C盘用户目录下看看。
在用户目录下，只找到了一个 WinRAR 目录：

![WinRAR](./starter_practice_6_winrar.assets/winrar_9.jpg)

这个目录下，有一个新生成的 version.dat 文件。也不像用于存储配置信息的。
(这里的WinRAR目录所在的父目录，对应的环境变量是 APPDATA)


那就只有最后一个地方了：Windows注册表！

在注册表中，找到了WinRAR 存储的各种信息：

![WinRAR](./starter_practice_6_winrar.assets/winrar_10.jpg)

注册表的其它地方，还有WinRAR的信息，包括文件类型的关联、资源管理器右键菜单的集成等。


到这里，我们就搞明白了。如果要在一个没有WinRAR的系统中，快速注入WinRAR，只需要：
- 恢复C盘中WinRAR在用户目录下的文件
- 导入WinRAR的注册表信息

因此，下面我们就开始做这两方面的工作。


## 二、制作WinRAR便携版


我们先在 D:\Programs\WinRAR 下新建install 子目录，把WinRAR在注册表中的信息导出来，存成 winrar.reg 文件，放到 install子目录下。

![WinRAR](./starter_practice_6_winrar.assets/winrar_11.jpg)

然后，在install 子目录下创建 AppData 子目录，把用户目录下找到的那个 WinRAR目录复制到 AppData 目录下：

![WinRAR](./starter_practice_6_winrar.assets/winrar_12.jpg)

最后，在 install 子目录下，新建  install.bat 文件，内容如下：

```
@echo off
set mydir=%~dp0
set mydir=%mydir:~0,-1%

xcopy /s /y /q /f "%mydir%\AppData\*.*" "%APPDATA%"
regedit /s "%mydir%\winrar.reg"
```

至此，WinRAR便携版需要的文件，就都做好了。我放在这里，供大家参考：[winrar.reg](./starter_practice_6_winrar.assets/winrar.reg) 和 [install.bat](./starter_practice_6_winrar.assets/install.bat)



## 三、用Starter注入WinRAR


我们希望Windows启动完成后，WinRAR就处于可用状态：双击压缩文件就能调用WinRAR打开，Windows资源管理器中鼠标右键菜单中有WinRAR的操作菜单。
因此，我们需要把WinRAR的注入，放到 Starter的启动注入脚本中。

我通常把 Starter.exe 放到 D:\Programs\Starter\ 目录下，我们在这个目录下创建一个 `run.bat` 文件，内容如下：

```bat
@echo off

call D:\Programs\WinRAR\install\install.bat
```
如果已经有`run.bat` 文件， 就把最后一行添加到`run.bat`文件的末尾即可。


现在我们重启电脑，让系统还原软件清除掉我们安装的WinRAR，等重新进入Windows后，我们来检验 Starter是否成功把WinRAR注入到系统中。

![WinRAR](./starter_practice_6_winrar.assets/winrar_13.jpg)

可以看到，环境变量 APPDATA 目录下的WinRAR 目录已经被正确注入，并且集成的右键菜单也正确。
说明Starter 已经成功注入了WinRAR。

这样，我们就有了WinRAR便携版，可以用Starter 来注入，也可以随时解除注入，让软件与操作系统解耦开，非常灵活。


------
Starter V3.0 免费版发布： https://github.com/kinsight12/starter


