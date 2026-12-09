# Starter 实战(2)：Office

本文介绍如何把Microsoft Office，与操作系统解耦，放入Starter中进行管理。

Microsoft Office，是大家常用的办公软件。我们希望操作系统启动完成后，Office软件就立刻处于可用状态。
因此，我们需要Starter在随操作系统启动的过程中，就把Microsoft Office 自动注入到系统中，无需我们再做任何额外的动作。

本文详细介绍如何实现这样的效果。


## 一、提取Office文件


我们可以从网上下载Office 绿色精简版，这样体积比较小，常用的功能基本都有，完全能够满足日常办公的需要。
这里，以Office 2010为例进行介绍。

原始软件包：Office 2010四合一绿色精简版
文件名：Office2010_4in1_20241205.7z
大小：85MB

用Winrar或者7-zip软件，打开Office软件包，将里面的Office2010目录直接拖拽到 `D:\Programs\` 目录下，然后进入Office2010子目录：

![office](./starter_practice_2_office.assets/office_1.jpg)

目录下有2个批处理文件：
`!)inst.cmd` 是用于绿化安装的，`-)unist.cmd` 是用于卸载的。
这里我们只需要 `!)inst.cmd`, 把它改名为 install.cmd 。

我们先双击 install.cmd 运行它，观察它的安装行为：

![office](./starter_practice_2_office.assets/office_2.jpg)

它打开了一个新的控制台窗口，设置了窗口背景，窗口中有报错信息："系统找不到指定的文件"，最后在桌面上只创建了word和excel的快捷方式，没有Powerpoint和Access的快捷方式。

下面，我们就需要修改 install.cmd, 把这些问题都解决掉。

先重启操作系统，这样还原软件就能把我们刚才安装的痕迹都清除掉。


## 二、install.cmd 脚本修改


我们修改`install.cmd`安装脚本，要实现如下目标：
1. 脚本执行过程中，与用户无任何交互
2. 不要打开新的命令行窗口。如果当前就是在命令行窗口中运行的，那么就直接输出到当前窗口中。
3. 不要对现有的命令行窗口外观做任何修改。
4. 解决掉报错的问题
5. 补齐功能：把Office四件套的快捷方式都在桌面上创建


因此，我们需要懂一些 Windows批处理文件的命令，这样才能对`install.cmd`的代码进行阅读和修改。

具体如下：

1. 脚本执行过程中，与用户无交互
   - 注释掉第17行

![office](./starter_practice_2_office.assets/office_3.jpg)

2. 不打开新的命令行窗口：
   - 删除第一行后半部分的 `&title ★ office2010sp2 绿色精简版 ★`
   - 注释掉第5、150行

![office](./starter_practice_2_office.assets/office_4.jpg)

![office](./starter_practice_2_office.assets/office_5.jpg)

3. 不修改命令行窗口的外观：
   - 删除第一行后半部分的 `&title ★ office2010sp2 绿色精简版 ★`
   - 注释掉第2、8、36、37行

![office](./starter_practice_2_office.assets/office_6.jpg)

![office](./starter_practice_2_office.assets/office_7.jpg)

4. 解决掉报错的问题
   - 是第54行报的错，因为根本没有 data\system 子目录。把这行注释掉

![office](./starter_practice_2_office.assets/office_8.jpg)

5. 补齐功能：把Office四件套的快捷方式都在桌面上创建
   - 第91、92行在桌面上创建了Word和Excel的快捷方式，我们把这两行复制一下，粘到后面，修改成如下：
   ```
   mshta VBScript:Execute("Set a=CreateObject(""WScript.Shell""):Set b=a.CreateShortcut(a.SpecialFolders(""Desktop"") & ""\PowerPnt2010.lnk""):b.TargetPath=""%~dp0Office14\POWERPNT.exe"":b.WorkingDirectory=""%~dp0"":b.Arguments=""/q"":b.Save:close")&SET E=完成!
   mshta VBScript:Execute("Set a=CreateObject(""WScript.Shell""):Set b=a.CreateShortcut(a.SpecialFolders(""Desktop"") & ""\Access2010.lnk""):b.TargetPath=""%~dp0Office14\MSACCESS.exe"":b.WorkingDirectory=""%~dp0"":b.Save:close")&SET E=完成!
   ```

保存文件。

现在我们右键点Windows开始按钮，弹出菜单中选择 "运行"，输入 cmd 回车，进入命令行界面，切换到 D:\Programs\Office2010目录，执行 install.cmd :

![office](./starter_practice_2_office.assets/office_9.jpg)

可以看到，修改的目标都已经实现，桌面上Office 4件套的快捷方式都成功创建。
至此， install.cmd 修改完毕。改好后的文件，放在[这里](./starter_practice_2_office.assets/install.cmd)，供大家参考。


## 三、将Office 放入Starter中


我通常把 starter.exe 放到 D:\Programs\Starter\ 目录下，我们在这个目录下创建一个 `run.bat` 文件，内容如下：

```bat
@echo off

call D:\Programs\Office2010\install.cmd
```

然后在 Starter 的主窗口中，点右键，选择“选项”菜单：

![starter](./starter_practice_2_office.assets/starter_1.jpg)

在运行的文本框中，输入 `run.bat` ，并且确认 “随系统启动” 已经被勾选上，按确定按钮。
这样，Starter在随Windows启动过程中，就会自动执行 `run.bat` 文件，完成Office 的自动注入过程。

另外，还可以给Starter 新建一个组,组名叫`Office`，把桌面上的四个快捷方式都拖拽进去，完成后如下图所示：

![starter](./starter_practice_2_office.assets/starter_2.jpg)


至此，每次我们开机进入Windows系统，Office软件都自动就绪，我们双击Office文件可以直接调起对应的Office软件来打开它，我们也可以通过点击Starter中的Office程序图标来运行它，非常便捷。


------
Starter 3.0 免费版发布： https://github.com/kinsight12/starter


