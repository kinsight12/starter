# Starter 实战(10)：十六进制编辑器HxD

大约一个月之前，一个知名的文本编辑器软件在我的电脑上崩溃，把我的一个源码文件搞坏了，文件里面Windows换行符和Linux换行符交错出现，导致源码文件无法正常使用。

因此我不得不找一款十六进制编辑器软件，来手工修复我的文件。本以为这种小问题，随便找一个十六进制编辑器都能解决，结果却让我大吃一惊：绝大多数十六进制编辑器软件，只能原地覆盖改写，根本不支持插入新字符和删除字符！我用这样的工具打开我的文件，找到Linux换行符，需要插入0D字符时才发现这个问题。

尝试了很多款软件，最终与 `HxD`相遇。

`HxD` 是 `Maël Hörz` 开发的 Windows 平台免费软件，同时兼具文件编辑器、磁盘编辑器、内存编辑器三重身份，并且提供便携版本，没有广告捆绑、没有功能阉割、不需要订阅付费。

它最亮眼的优势之一，就是超大文件处理能力。采用按需加载机制，不再把整个文件一次性读入内存，哪怕是几十 GB 的镜像、磁盘映像，打开速度依旧流畅，不会因为文件体积直接卡死软件。

核心能力一览：
✅ **基础十六进制编辑**：同时展示十六进制与 ASCII 视图，支持增删改、搜索、批量替换、跳转偏移、数据检视，方便查看不同数据类型；可以导出数据为 C、Java 等代码数组格式，开发调试非常顺手。
✅ **校验与比对**：内置 MD5、SHA 系列等多种校验算法，快速校验文件完整性；支持二进制文件对比，定位两处二进制之间差异字节。
✅ **底层高阶能力**：管理员权限下，支持读取编辑物理磁盘、分区原始扇区；还能查看、修改运行中进程内存，用于简单调试、动态数据分析
✅ **配套实用工具**：文件分割、拼接、安全文件粉碎、数据统计，在分析固件、镜像、备份文件时经常用到。

做开发、逆向、文件修复、底层调试的人，总会遇到文本编辑器打不开的二进制文件：固件、镜像、异常的 EXE、损坏的数据文件。普通编辑器只能看到乱码，而 HxD 就是直达字节底层的经典工具，发布多年，在技术圈口碑稳定，个人、商用均可免费使用。


本文介绍如何把 `HxD`，放入`Starter`中进行管理。


## 一、安装 `HxD`

`HxD` 的官网：`https://mh-nexus.de/en/hxd/` 或者 `https://hxdhexeditor.com/`
`HxD` 在`SourceForge`的地址： `https://sourceforge.net/app/hxd-hex-editor/`

可以从上面的地址下载 `HxD`。官网有时国内访问不了，但`SourceForge`基本都能访问。

`HxD` 最新版本 2.5.0.0， 安装包文件名 `HxDSetup.zip`，大小 3.2MB。

打开 `HxDSetup.zip`:

![HxD](./starter_practice_10_hxd.assets/hxd_1.jpg)

里面只有一个`HxDSetup.exe` 文件，双击运行它，出现安装界面：

![HxD](./starter_practice_10_hxd.assets/hxd_2.jpg)

点"确定"按钮，继续：

![HxD](./starter_practice_10_hxd.assets/hxd_3.jpg)

点"下一步"按钮，继续：

![HxD](./starter_practice_10_hxd.assets/hxd_4.jpg)

选"接受协议"，点"下一步"按钮，继续：

![HxD](./starter_practice_10_hxd.assets/hxd_5.jpg)

安装位置，输入 `D:\Programs\HxD`, 点"下一步"按钮，继续：

![HxD](./starter_practice_10_hxd.assets/hxd_6.jpg)

附加任务都不选，点"下一步"按钮，继续：

![HxD](./starter_practice_10_hxd.assets/hxd_7.jpg)

点"安装"按钮，继续：

![HxD](./starter_practice_10_hxd.assets/hxd_8.jpg)

选择"运行 `HxD Hex Editor`"，按"完成"按钮，完成安装。然后 HxD 运行起来，出现主界面：

![HxD](./starter_practice_10_hxd.assets/hxd_9.jpg)

把文件拖拽进HxD的窗口，就能以十六进制方式查看和编辑它。

我们来看一下安装目录  `D:\Programs\HxD` :

![HxD](./starter_practice_10_hxd.assets/hxd_10.jpg)

核心就是一个 `HxD.exe`文件，本身就是便携版，`Settings` 子目录存放配置信息。



## 二、用`Starter`管理`HxD`


`HxD`本身就是便携版，因此无需对其做额外操作，直接把 `HxD.exe` 拖拽到 `Starter` 的程序列表中即可：

![HxD](./starter_practice_10_hxd.assets/hxd_11.jpg)

这样，需要使用`HxD`的时候，就在`Starter`中一键快速启动即可。


搭配之前介绍的工具集合，就可以补全整条工作流：Q‑Dir 多窗格管理文件，TreeSize Free 分析空间占用，Krokiet 清理重复冗余，HxD 深入二进制底层分析。一套组合，从文件整理到底层调试全部覆盖。


------
Starter V3.0 免费版发布： https://github.com/kinsight12/starter

