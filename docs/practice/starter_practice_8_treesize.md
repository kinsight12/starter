# Starter 实战(8)：磁盘空间分析利器TreeSizeFree

是不是经常遇到这样的情况：Windows 提示磁盘空间不足，C/D/E盘变红告警，打开资源管理器，却看不到文件夹真实占用大小，不知道几十 G 空间到底被什么吃掉了。如果你想理性、精准地找回硬盘空间，来自 JAM Software 的 TreeSize Free，就是一款久经口碑验证的免费磁盘空间分析工具

它最核心的能力，就是把磁盘空间占用一层一层拆解清楚。选中分区或者单个文件夹开始扫描，以树状列表展示每一级目录，自动统计包含子文件夹在内的总占用，一路向下穿透，直达单个文件。扫描过程中就可以实时看到结果，不用等全盘跑完再分析；搭配 Treemap 树状热力图，大块色块对应超大文件和文件夹，一眼锁定 “空间小偷”，隐藏缓存、旧备份、过期录屏、闲置安装包全都无处躲藏


本文介绍如何把 `TreeSizeFree`，放入`Starter`中进行管理。


## 一、安装 `TreeSizeFree`

TreeSizeFree的官网下载地址： https://www.jam-software.com/treesize ，最新版本是4.8.1.160。
但是，版本4.8的体积太大了，安装后有80多MB！

因此，我们从网上下载 4.4版本，文件名为 TreeSizeFree v4.4.2.514-Portable.zip，这是便携版，大小为8MB。

打开这个压缩包文件：

![TreeSize](./starter_practice_8_treesize.assets/treesize_1.jpg)

点工具条中的"解压到"：

![TreeSize](./starter_practice_8_treesize.assets/treesize_2.jpg)

目的地路径，填写 `D:\Programs\TreeSizeFree` ,然后按 "确定" 按钮。

![TreeSize](./starter_practice_8_treesize.assets/treesize_3.jpg)

双击 `TreeSizeFree.exe` 运行它：

![TreeSize](./starter_practice_8_treesize.assets/treesize_4.jpg)

默认界面是英文，但其实它支持多语言界面。点 `Options`,再点 `Language`，弹出语言列表：

![TreeSize](./starter_practice_8_treesize.assets/treesize_5.jpg)

我们选择 "中文(简体)"，界面进行了切换：

![TreeSize](./starter_practice_8_treesize.assets/treesize_6.jpg)

点 "文件"，弹出菜单中选择 "选择要扫描的目录"：

![TreeSize](./starter_practice_8_treesize.assets/treesize_7.jpg)

弹出选择对话框，可以选择磁盘分区，也可以选择某个目录：

![TreeSize](./starter_practice_8_treesize.assets/treesize_8.jpg)

咱们选择C盘，然后TreeSizeFree会快速展示出C盘下各个目录及文件的占用空间大小：

![TreeSize](./starter_practice_8_treesize.assets/treesize_9.jpg)

可以逐级展开目录，查看每一层的子目录和文件的占用空间大小：

![TreeSize](./starter_practice_8_treesize.assets/treesize_10.jpg)

非常直观，使用起来非常方便。


## 二、用Starter管理TreeSizeFree

要想运行TreeSize，还得打开Windows资源管理器，切换到D盘，进入Programs目录，再进入TreeSizeFree目录，然后运行 TreeSizeFree.exe。这个过程太繁琐了！

我们把TreeSizeFree 放进Starter里，实现一键启动。具体如下：

直接把 TreeSizeFree.exe 拖拽进Starter的程序列表中即可：

![TreeSize](./starter_practice_8_treesize.assets/starter_treesize_1.gif)

此后，就能在Starter中点击TreeSizeFree的图标，实现一键启动了,非常方便！大家去试试吧。


------
Starter V3.0 免费版发布： https://github.com/kinsight12/starter

