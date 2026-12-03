# <center>Starter 产品使用文档</center>
<center>Starter V3.0.0</center>

## 开始使用

Starter 通过zip 格式发布软件包，本次发布有两个软件包：
| 软件包 | 大小 | 说明 |
| ------ | ---- | ---- |
| starter_x86.zip | 0.07M  | 适用x86/x64, 支持操作系统winxp和更高版本Windows |
| starter_x64.zip | 0.2M  | 使用x64, 支持操作系统win7和更高版本Windows, 需VC++ 2005 Redistibutable |

下载后，解压，只有一个starter.exe 文件，放到任意一个目录下，如 D:\Programs\Starter\ 目录下即可。
注意: **不要放到C盘上!** 这一点极为关键！
再说一遍：**不要放到C盘上！！**

双击 starter.exe 即可启动，启动后会在屏幕左上角看到Starter的主界面：

![Start](../img/docs/manual/starter.jpg)

 
## 快速上手

Starter 主界面由2部分构成，见下图：

![Main Area](../img/docs/manual/main_area.jpg)

先介绍右边：右边是拖拽区域，鼠标移动到此区域，鼠标指针会变成拖拽的形状：

![Drag](../img/docs/manual/drag.jpg)

按下鼠标左键，按住不放，就可以把Starter拖动到别的位置。
如果新位置距离屏幕边缘很近，那么Starter会自动停靠到屏幕边缘：

![dock](../img/docs/manual/dock.jpg)

屏幕上下左右四边都可以自动停靠。鼠标移过去，Starter 又会自动显示出来：

![undock](../img/docs/manual/undock.jpg)

平时，我们通常让Starter停靠在屏幕边上，这样把屏幕空间都腾出来，给工作用。

再来看左边，左边区域是个按钮，鼠标左键按下，会弹出应用程序列表：

![proglist](../img/docs/manual/proglist.jpg)

我们第一次运行 Starter时，Starter会默认添加两个程序：Windows资源管理器和记事本。
鼠标移动到程序图标上时，程序图标会自动高亮，同时显示程序的说明：

![hover](../img/docs/manual/hover.jpg)

鼠标左键点击程序图标，就会运行这个程序：
![progrun](../img/docs/manual/progrun.jpg)
应用程序运行后，Starter会自动收起程序列表，然后停靠回屏幕边缘。


我们详细看一下应用程序列表：

![proglist](../img/docs/manual/proglist_area.jpg)

多个应用程序，被放入一个组中，组前面的文字是组名称，后面的一排图标是这个组里的应用程序。


可以增加新的组：在组名处点鼠标右键:

![proglist_menu_add_group](../img/docs/manual/proglist_menu_add_group.jpg)

在弹出的菜单中选择 "增加组"：

![dlg_add_group](../img/docs/manual/dlg_add_group.jpg)

组名可以自己任意命名，比如，输入 Tools作为新的组名，按确定按钮，就会增加一个新组Tools：

![add_group_result](../img/docs/manual/add_group_result.jpg)

这个组目前没有任何成员。我们可以把任意一个文件拖拽到这个组内，包括可执行文件、目录、快捷方式、各种文档、图片等等。
比如，我们想把Windows的计算器程序，放到Tools组中：在C:\Windows\System32 目录下找到 calc.exe ，鼠标左键按下拖拽它：

![drag_calc](../img/docs/manual/drag_calc_1.jpg)

拖拽到Tools组的程序列表区：

![drag_calc](../img/docs/manual/drag_calc_2.jpg)

松开鼠标左键，计算机程序就被加到Tool组中了：

![drag_calc3](../img/docs/manual/drag_calc_3.jpg)

通过增加组、拖拽程序方式，可以非常容易地组织我们的工作台，同类的程序和文档放在一个组内，减少到资源管理器中层层查找的时间，显著提供工作效率，让我们把时间专注在工作内容上，而不是找程序、找文档上。

经过有效组织后，某个用户的程序列表就是这样的：

![proglist](../img/docs/manual/starter_proglist.jpg)


组的顺序可以调整：比如要把Tools组放到Program组的前面，可以在Tools组名的区域按下鼠标左键，向Program组方向拖拽：

![GroupMove](../img/docs/manual/group_move_1.jpg)

如果鼠标位置还在本组区域内，则鼠标指针显示为一个红色的禁止标志。当鼠标移动到其它组区域，鼠标指针会变化
：
![GroupMove](../img/docs/manual/group_move_2.jpg)

这时松开鼠标左键，组就会被放到新的位置上：

![GroupMove](../img/docs/manual/group_move_3.jpg)


组的背景颜色也可以修改：
在组名的区域，按鼠标右键，在弹出的菜单中选择 "背景" :

![GroupBG](../img/docs/manual/group_bg_1.jpg)

会弹出颜色选择对话框：

![GroupBG](../img/docs/manual/group_bg_2.jpg)

选择一个新的颜色，按确定，组的背景就修改了。

![GroupBG](../img/docs/manual/group_bg_3.jpg)


应用程序的位置可以通过拖拽方式进行任意调整：
鼠标放在应用程序图标上，左键按下，保持按下状态，向目标位置进行拖拽：

![AppMove](../img/docs/manual/app_move_1.jpg)

拖拽的方向会出现一根竖线，提示应用程序的新位置。这里演示拖拽到另一个组中：

![AppMove](../img/docs/manual/app_move_2.jpg)

放开鼠标，应用程序就会被放置到新的位置上：

![AppMove](../img/docs/manual/app_move_3.jpg)

组内应用程序位置移动，操作方法相同。



## 配置选项

在Starter主窗口上，点鼠标右键，在弹出菜单中选择 "选项"：

![Options](../img/docs/manual/options_1.jpg)

弹出选项界面：

![Options](../img/docs/manual/options_2.jpg)

里面的选项，介绍如下：
- 语言：设置界面显示的语言，支持三种：英文、简体中文、繁体中文。更改后界面会立即切换。
- 
![Options](../img/docs/manual/options_3.jpg)

- 背景：设置Starter 主界面的背景色。点击颜色块，会弹出颜色设置窗口进行设置。
- 图标大小：设置应用程序列表中图标的大小，可以设置大中小三种。
- 显示组名：勾选，则程序列表中会显示组名。取消勾选，则组名不显示，这样可以节省显示空间，更为简洁。
- 随系统启动：默认勾选，代表随操作系统启动。取消，则不自动启动。
- 运行：可以配置一个脚本文件，Starter启动时会自动运行这个脚本文件。通常写一个bat或cmd批处理文件，实现应用程序的批量注入。



## 高阶部分

应用列表中，在应用程序的图标上点右键，弹出菜单中选择 "属性"：

![Options](../img/docs/manual/app_properties_1.jpg)

会显示属性界面：

![Options](../img/docs/manual/app_properties_2.jpg)

各个属性，介绍如下：
- 程序：要运行的应用程序，也可以是脚本、文档、图片，各种文件都可以。如果不是可执行的文件或脚本，那么会启动关联的应用程序来打开它。
支持绝对路径和相对路径。如果是相对路径，那么必须提供工作目录，是相对工作目录的路径。
如果按最右边的按钮，会打开文件对话框，选择自己需要运行的程序。
- 参数：应用程序运行的参数。可选，没有可以不填。参数最右边的按钮，是用来打开程序所在的目录的。
- 工作目录：运行程序的工作目录。可选，不设置的话，则工作目录为应用程序所在的目录。
- 图标文件：可以指定一个文件，作为显示图标。这个文件可以是任意文件，会获取其在Windows资源管理器中默认显示的图标。可选。按最右边的按钮，会打开文件选择对话框进行文件选取。
- 初始命令：运行程序之前，需要先运行这个初始命令。可选。通常用于对程序进行初始化工作，比如向系统中复制一些文件，写入注册表等等。
- 退出程序，退出命令：这两个选项是相关的。有些程序会把配置文件、缓存、数据等放到 %APPDATA% 或者 %LOCALAPPDATA% 目录下的某个子目录下，因此我们需要在应用程序退出时将这些数据备份出来，免得Windows操作系统重启，这些新的数据都丢失了。退出命令就是配置一个脚本，用来将数据备份出来。
对应的初始命令，就是把这些数据再复制到系统中对应的目录中，这样操作系统重启，应用程序的数据依然是最新的。
一次Windows会话中，一个程序被多次启动和退出，初始命令只会执行一次。
退出程序是指要监控哪个程序退出。默认就是运行的那个程序。但有些场景，运行的程序是个脚本，脚本中会再启动其他应用程序，因此这种情况下要被监控的退出程序就不是启动的那个程序。
- 注释：对应用程序的注释说明。当鼠标停在应用程序图标上时，这些注释会显示出来。
- 单实例：这个应用程序只能启动一个实例。
- 管理员：需要管理员权限来启动这个程序。
- 杀掉：Starter退出时，这个被监控的程序也要被强行结束。

应用程序菜单的第二项，是 "定位"：

![Locate](../img/docs/manual/app_locate_1.jpg)

选择后，会打开应用程序所在的目录，并且选中所指定的程序。

![Locate](../img/docs/manual/app_locate_2.jpg)

应用程序菜单的第三项，是 "克隆"：

![Clone](../img/docs/manual/app_clone_1.jpg)

选择后，会在当前程序的右边增加一个程序，这个新程序的初始属性设置与当前程序完全相同。会弹出属性对话框，让你进一步修改：

![Clone](../img/docs/manual/app_clone_2.jpg)

这个功能，通常用于一个目录下多个程序加入进来，它们共享一些相同的配置参数。或者一个程序有多个版本，仅仅是目录位置不同，参数等信息完全相同或接近。

应用程序菜单的第四项，是 "删除"：

![Delete](../img/docs/manual/app_delete_1.jpg)

选择后，会直接把这个程序删除掉，没有确认。注意，只是从Starter的程序列表中删除，并没有将这个程序文件从磁盘上删除。


## 其它功能

在程序列表的组名区域，点鼠标右键，弹出菜单的第一项是 "隐藏"：

![Hide](../img/docs/manual/starter_hide_1.jpg)

选择后，会把程序列表关闭，Starter 主界面恢复至停靠状态。


弹出菜单的第二项是 "增加程序"：会在当前鼠标所在的组中，增加一个程序。弹出程序属性窗口，可以自行填写。

![AddApp](../img/docs/manual/add_app_1.jpg)


弹出菜单的第三项是 "增加组"，前面已经介绍过了。


弹出菜单的第四项是 "改组名"，选择后，会弹出修改组名的对话框：

![GroupNameModify](../img/docs/manual/group_name_modify_1.jpg)

输入新的组名，按确定，即可修改。


弹出菜单的第五项是 "删除组"，选择后，会弹出删除组的确认对话框：

![GroupDelete](../img/docs/manual/group_delete_1.jpg)

按确定按钮即可删除，按取消按钮则放弃删除。



在Starter主界面，点鼠标右键，弹出Starter的主菜单：

![StarterMenu](../img/docs/manual/starter_menu_1.jpg)

弹出菜单的第一项是 "增加组"：功能与程序列表中的增加组完全相同。如果不小心把程序列表中的组全部都删除掉了，那么就只能通过这里来增加第一个组了。

弹出菜单的第二项是 "选项"，前面已经介绍过。

弹出菜单的第三项是 "打赏"，选择此项，会弹出打赏界面，支持微信和支付宝。如果您使用这个软件感到满意，这个软件确实给您带来了价值，请给作者打赏，非常感谢！

弹出菜单的第四项是 "关于"，会显示 Starter软件的版本信息、作者信息、版权信息等。Starter免费版，面向个人用户，承诺终生永久免费。但禁止商用。

弹出菜单的第五项是 "离开"。当我们需要离开电脑时，可以选择此项，会让Windows进行锁屏界面，并且显示器会熄灭，进入节能模式。

弹出菜单的第六项是 "退出"。选择此项，会退出 Starter。
