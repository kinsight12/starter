# Starter 实战(9)：重复文件清理神器 Krokiet

硬盘越用越满，相册、素材库、电子书、软件目录、项目文档里塞满大量重复文件，复制备份几次之后，连自己都分不清哪一份是原版。很多查重工具只比对文件名，很容易漏判、误判； Krokiet帮你精准揪出所有冗余文件，干净释放磁盘空间。

`Krokiet` 完全开源免费，基于 Rust 核心引擎，搭配 Slint 界面框架，扫描速度快，资源占用低，Windows、macOS、Linux 全都支持，同时支持便携版，解压即用，在多台电脑上直接运行，无捆绑、无广告、不后台自启，完全本地运算，不上传你的任何文件，隐私安全有保障。

`Krokiet`不只是简单的 “重复文件查找器”，而是一套一站式磁盘冗余检测工具箱：
✅ **精准查重文件**：支持按文件名、文件大小、BLAKE3 哈希值多重比对，真正对比文件内容。哪怕两份文件名字完全不一样，只要内容一致，就能识别出来，规避普通工具只看文件名的缺陷。
✅ **相似媒体识别**：识别分辨率不同、带水印、经过裁切压缩的相似图片；搭配 FFmpeg 还能检索相似视频、音频，相册、剪辑素材库整理神器，非常适合摄影、剪辑创作者。
✅ **批量清扫垃圾文件**：一键检索超大文件、空白文件、空文件夹、临时缓存文件、损坏无效文件，帮你快速定位占空间的 “隐形垃圾”，和 TreeSize Free 形成绝佳搭配：TreeSize 看空间分布，Krokiet 清理重复冗余。
✅ **灵活的筛选与操作**：扫描完成后可以分组预览、勾选保留副本、直接打开所在目录、移动或者删除文件；扫描过程可控，随时暂停终止，不会强制清理，所有删除动作交给你手动确认，最大程度避免误删重要资料。


本文介绍如何把 `Krokiet`，放入`Starter`中进行管理。


## 一、安装 `Krokiet`

`Krokiet`的上一代产品叫 `czkawka`, 现在官方已经停止开发`czkawka`，全面转向 `Krokiet`了。但github仓库地址没变，`czkawka`和`Krokiet`在仓库的`Release`页面中都有。
`Krokiet` 下载地址：`https://github.com/qarmin/czkawka/releases/`
最新版本 12.0.2, 我们下载 `windows_krokiet_on_windows_all_backends.zip` ，大小27.4MB。

打开 `windows_krokiet_on_windows_all_backends.zip` 文件：

![Krokiet](./starter_practice_9_krokiet.assets/krokiet_1.jpg)

点工具栏的"解压到"按钮，目的地路径输入 `D:\Programs\krokiet` ：

![Krokiet](./starter_practice_9_krokiet.assets/krokiet_2.jpg)

按 "确定"按钮。我们看一下 `D:\Programs\krokiet` 目录下的文件：

![Krokiet](./starter_practice_9_krokiet.assets/krokiet_3.jpg)

目录下的 krokiet.exe 是可执行文件，其它都是用于启动它的脚本。

我们双击 `krokiet_winit_software.bat`，`Krokiet`主界面如下：

![Krokiet](./starter_practice_9_krokiet.assets/krokiet_4.jpg)

默认界面是暗色主题，不习惯的话可以改成浅色主题：点左侧"扫描"按钮上方的齿轮图标，弹出设置界面，去掉暗色主题前面的打勾、按保存按钮即可：

![Krokiet](./starter_practice_9_krokiet.assets/krokiet_5.jpg)

再点左边的"重复文件"，返回主界面：

![Krokiet](./starter_practice_9_krokiet.assets/krokiet_6.jpg)

Krokiet主界面，可以划分为5个区域，用序号标注，见下图：

![Krokiet](./starter_practice_9_krokiet.assets/krokiet_7.jpg)

说明如下：
1. 此区域是要扫描哪些目录和文件。可以同时对多个目录、文件进行扫描
2. 此区域是要排除哪些目录和文件
3. 此区域是选择扫描的目的是要查找什么，可以查找重复文件、空文件夹、大文件、空文件、临时文件、相似图像、相似视频等等多种。
4. 此区域是操作按钮
5. 此区域会显示扫描结果，可以对文件、目录进行操作

用例子来实际演示一下：扫描E盘的重复文件：

在1区域点"目录图标"的按钮，添加 E盘：

![Krokiet](./starter_practice_9_krokiet.assets/krokiet_8.jpg)

然后点4区域中的扫描按钮，迅速就显示了扫描结果：

![Krokiet](./starter_practice_9_krokiet.assets/krokiet_9.jpg)

对这些重复文件，我们点每行前面的选框，然后按4区域中的删除按钮。右键也能操作。

其它，对空文件夹、大文件、空文件、临时文件、相似图像、相似视频等的操作，与上面非常类似，不再赘述。


## 二、用`Starter`管理`Krokiet`

`Krokiet` 的信息存储在2个地方：
- 配置信息存储在 `%APPDATA%\Qarmin\Krokiet` 目录下
- 缓存信息存储在 `%LOCALAPPDATA%\Qarmin\Czkawka` 目录下

如果我们安装了系统还原软件，那么每次操作系统重启，Krokiet的信息都会丢失。因此我们需要写2个脚本，用于实现这些信息的备份和恢复。具体如下：
- 写一个 `backup.bat` 脚本，在`Krokiet`软件退出的时候进行备份
- 写一个 `install.bat` 脚本，在`Krokiet`软件运行之前把备份文件恢复回去

为了避免把`krokiet`的目录搞乱，我们在`krokiet`目录中创建一个子目录`install`, 把脚本和备份数据都放到`install`子目录中，再级联创建 `AppData\Qarmin\Krokiet` 和 `LocalAppData\Qarmin\Czkawka` 子目录结构。完成后的样子：

![Krokiet](./starter_practice_9_krokiet.assets/krokiet_10.jpg)

`backup.bat` 脚本,如下：

![Krokiet](./starter_practice_9_krokiet.assets/krokiet_11.jpg)

`install.bat` 脚本,如下：

![Krokiet](./starter_practice_9_krokiet.assets/krokiet_12.jpg)

先双击 `backup.bat` 脚本,执行一下，看看备份是否成功。

现在我们回到 `D:\Programs\krokiet`目录，把 `krokiet_winit_software.bat` 文件拖拽到Starter的程序列表中：

![Krokiet](./starter_practice_9_krokiet.assets/krokiet_13.jpg)

然后右键点 `krokiet_winit_software.bat`的图标，弹出菜单中选择"属性"：

![Krokiet](./starter_practice_9_krokiet.assets/krokiet_14.jpg)

属性窗口中，我们需要设置相关信息，如下：

![Krokiet](./starter_practice_9_krokiet.assets/krokiet_15.jpg)

设置信息，包括：
- 图标文件：设置为 `D:\Programs\krokiet\krokiet.exe`, 这样程序列表中的图标会正常显示出来
- 初始命令：运行程序之前需要执行的脚本，设置为 `install\install.bat`
- 退出程序：监控哪个程序退出，设置为 `D:\Programs\krokiet\krokiet.exe`
- 退出命令：被监控的程序退出了，需要执行哪个脚本。设置为 `install\backup.bat`
- 注释：改成 `krokiet`

设置好后，按"应用"按钮，关闭属性对话框，返回程序列表界面。现在图标已经可以正常显示出来了：

![Krokiet](./starter_practice_9_krokiet.assets/krokiet_16.jpg)

重启操作系统，让还原软件清除`krokiet`的信息。再次进入系统后，在`Starter`中点击 `krokiet`, 看是否可以正常运行，并且之前的配置信息都被正确恢复回来了。


------
Starter V3.0 免费版发布： https://github.com/kinsight12/starter

