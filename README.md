<p align="center">
  <img src="./img/readme/starter.jpg" alt="Starter" width="128" />
</p>

<h1 align="center">Starter</h1>

<p align="center">
  极致轻量便捷的应用程序管理器
</p>

<p align="center">
  <a href="./README_en.md">English</a> | 简体中文 | <a href="./README_tc.md">繁体中文</a>
</p>

## 背景

大家在使用电脑过程中，最担心的事情是突然有一天，电脑出现故障，比如Windows操作系统无法启动，或者启动后经常莫名其妙死机，让你无法再进行任何工作。
这种情况下唯一的解决办法是重新安装系统。
经历过这种场景的人，恐怕都心有余悸，因为重装的过程太麻烦了。要找可启动的U盘、写入操作系统的映像、把C盘上自己的工作文件都备份出来、再安装全新的操作系统、安装驱动、配置windows，工作量更大的是安装和配置各种自己工作需要的软件。
经常要折腾许多天，还未必能恢复到和故障之前完全一样的状态。

为了彻底避免这种事情发生，我提出了 **[构建永不崩溃的Windows](./docs/unbreakable_windows.md)** 这一方案，核心要点如下：
1) 安装干净的Windows操作系统以及硬件驱动
2) 将 Starter.exe 放到D盘任意目录下，配置为 随windows 启动
3) 安装一键还原软件或硬件，让操作系统每次重启都复原。
4) 用Starter 管理所有的应用软件，全自动处理应用软件的配置注入、运行和数据备份等工作。

采用以上方案，能获得如下好处：
1）彻底杜绝操作系统故障的问题：出现任何问题只需重启即可恢复正常。一次制作，终生无忧！
2）无需安装杀毒软件、防火墙软件，操作系统的运行速度显著加快，资源占用极大降低。
3）应用软件实现按需注入。用哪个就注入哪个，没用到的就不注入。
4）卸载和更换应用软件，变得极度容易：在Starter中一键删除、拖拽放入新应用即可。

即使暂时不重装操作系统、不安装一键还原软件或硬件，也可以使用Starter，把应用程序和文档分类管理起来，还你一个清爽的桌面。
并且应用程序和文档分类汇集在一起后，查找和运行变得极为便捷，每天可以节省你大量的时间。

可以从下图中，直接体验一下：

<p align="center">
  <img src="./img/readme/starter_dock.jpg" alt="Starter dock" />
</p>
平时，Starter会停靠在屏幕的边上，只露出一点点(上图中红色箭头指向的地方)，这样可以给屏幕留出最大的工作空间，不影响用户正常工作。

当鼠标移动到Starter停靠的屏幕边缘时，Starter会自动显示出来，见下图：
<p align="center">
  <img src="./img/readme/starter_undock.jpg" alt="Starter undock" />
</p>

Starter的主窗口是个按钮，鼠标左键按下，就会弹出用户的所有应用程序列表，见下图：
<p align="center">
  <img src="./img/readme/starter_proglist.jpg" alt="Starter proglist" />
</p>

点击其中的图标，就会运行对应的应用程序，并且Starter自动恢复至屏幕边缘停靠状态。
列表中可以放入任何文件：可执行程序、脚本、目录、文档、图片....
Starter在背后，默默做了大量工作，实现应用程序的自动注入、监控和数据备份等等。用户只需要鼠标点一下应用图标即可，真正做到一键完成。


## 功能

| 特性 | 描述 |
| --- | --- |
| 极简 | 单一可执行文件 |
| 轻量 | 32位版本只有0.07M，64位版本0.26M |
| 便携 | 配置信息保存在可执行文件所在的目录中 |
| 安全 | 不联网，不搜集或上传用户数据 |
| 多语言 | 支持英文、简体中文、繁体中文三种界面语言，无需重启即可切换 |
| 注入方式 | 支持启动时批量注入和使用时按需注入两种方式 |
| 管理员方式 | 支持用管理员权限启动程序 |
| 文件关联 | 支持以关联方式启动的程序 |
| 多实例 | 支持应用程序的多实例 |
| 定制 | 颜色可以自由定制 |


## 平台

| 软件包 | 说明 | 平台 |
| --- | --- | --- |
| starter_32.zip | 32位程序 | WinXP - Win11 x86/x64 |
| starter_64.zip | 64位程序 | Win7 - Win11 x64 |

所有版本见 [GitHub Releases](https://github.com/kinsight12/starter/releases)。
解压出 Starter.exe, 运行即可。


## 文档

[Starter文档](./docs/starter_manual.md)

[构建永不崩溃的Windows](./docs/unbreakable_windows.md)

[打造永不崩溃的Windows(二)：系统还原软件全面介绍](./docs/unbreakable_windows_2.md)

[打造永不崩溃的Windows(三)：Starter核心原理揭秘](./docs/unbreakable_windows_3.md)

[打造永不崩溃的Windows(四)：有了绿化、便携、免安装软件，为什么还需要Starter？](./docs/unbreakable_windows_4.md)

[打造永不崩溃的Windows(五)：Starter必须搭配系统还原软件吗？](./docs/unbreakable_windows_5.md)

[打造永不崩溃的Windows(六)：现在就动手，别等系统崩了才追悔莫及](./docs/unbreakable_windows_6.md)

[Starter 实战(1)：Chrome](./docs/practice/starter_practice_1_chrome.md)

[Starter 实战(2)：Office](./docs/practice/starter_practice_2_office.md)

[Starter 实战(3)：WPS](./docs/practice/starter_practice_3_wps.md)

[Starter 实战(4)：Zen浏览器](./docs/practice/starter_practice_4_zen.md)

[Starter 实战(5)：7-Zip](./docs/practice/starter_practice_5_7zip.md)

[Starter 实战(6)：WinRAR](./docs/practice/starter_practice_6_winrar.md)

[Starter 实战(7)：目录管理神器Q-Dir](./docs/practice/starter_practice_7_qdir.md)

[Starter 实战(8)：磁盘空间分析利器TreeSizeFree](./docs/practice/starter_practice_8_treesize.md)

[Starter 实战(9)：重复文件清理神器 Krokiet](./docs/practice/starter_practice_9_krokiet.md)

[Starter 实战(10)：十六进制编辑器HxD](./docs/practice/starter_practice_10_hxd.md)


## 源码

暂不开源。


## License许可

Starter V3.0.0 免费版，个人用户可以永久免费使用，喜欢的话可以在软件中打赏。
Starter V3.0.0 免费版，禁止商用。


## 反馈

如遇到问题，或者有好的建议，请提Issue，谢谢！


## 合作与赞助

如果你希望与 Starter 合作或赞助 Starter，欢迎写信至 [kongdesheng@111.com](mailto:kongdesheng@111.com)。


## 联系我

- 邮箱：[kongdesheng@111.com](mailto:kongdesheng@111.com)


