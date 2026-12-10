# Starter 实战(4)：Zen Browser

本文介绍如何把 `Zen 浏览器`，与操作系统解耦，放入`Starter`中进行管理。

浏览器软件，大家常用的是Google Chrome、Microsoft Edge、或者 360 浏览器、QQ浏览器等。这些浏览器用久了，就发现要么是内存资源占用过多，要么是搜集用户数据，无法保护用户隐私。这种情况下，很多人就在寻找一款占用资源少、性能又好、还能保护用户隐私的浏览器。而Zen浏览器，就是这样的定位。

Zen 浏览器官网的介绍，如下：
```
让上网回归宁静
提升您的工作效率

Zen Browser 是一款基于 Firefox 引擎深度定制的开源浏览器，融合现代设计美学与生产力哲学。通过垂直标签、工作空间、分屏视图等创新功能，为开发者、研究者和创意工作者打造专注、有序、高效的上网体验
```

我已经深度使用Zen 浏览器超过1年时间，使用体验非常好，目前已经替换Chrome，成为我的主力浏览器软件。因此今天推荐给大家。


## 一、提取 Zen浏览器 文件


Zen 浏览器的官网：https://zen-browser.app/
github 仓库：https://github.com/zen-browser/desktop

Zen浏览器支持Windows/Linux/MacOS 三大主流平台，我们从官网或者github下载 Zen浏览器 Windows 版本，文件名为 `zen.installer.exe` .

用 7-zip 的文件管理器，定位到 `zen.installer.exe` 所在的文件夹：

![zen](./starter_practice_4_zen.assets/zen_1.jpg)

右键点 `zen.installer.exe`，弹出菜单中选择 `7-Zip` -> `打开压缩包` :

![zen](./starter_practice_4_zen.assets/zen_2.jpg)

压缩包的内容，如下：

![zen](./starter_practice_4_zen.assets/zen_3.jpg)

选中 `core` 目录，右键菜单中选择 `复制到(C)...` :

![zen](./starter_practice_4_zen.assets/zen_4.jpg)

弹出对话框中，输入目标目录为 `D:\Programs\` :

![zen](./starter_practice_4_zen.assets/zen_5.jpg)

按确定按钮，开始复制：

![zen](./starter_practice_4_zen.assets/zen_6.jpg)

复制完成后，我们到 `D:\Programs\` 目录下，把 `core` 子目录改名为 `zen`， 进入 `zen` 目录：

![zen](./starter_practice_4_zen.assets/zen_7.jpg)


## 二、制作便携版


Zen 浏览器本身就支持便携模式。我们在 `D:\Programs\zen` 目录下创建 `UserData` 子目录，用于存储Zen 浏览器的数据。

![zen](./starter_practice_4_zen.assets/zen_8.jpg)



## 三、将 Zen浏览器 放入Starter中


鼠标左键点 Starter 的主窗口按钮，显示出程序列表：

![starter](./starter_practice_4_zen.assets/starter_1.jpg)

将 `D:\Programs\zen` 目录下的 `zen.exe` 拖拽到 程序列表中：

![starter](./starter_practice_4_zen.assets/starter_2.jpg)

![starter](./starter_practice_4_zen.assets/starter_3.jpg)

![starter](./starter_practice_4_zen.assets/starter_4.jpg)

然后鼠标右键点 zen的图标，弹出菜单中选择`属性`, 弹出属性菜单：

![starter](./starter_practice_4_zen.assets/starter_5.jpg)

在参数中，输入 `--profile "D:\Programs\zen\UserData"` ,按 `应用` 按钮，关闭属性对话框。

在Starter的程序列表中，点击 Zen 的图标，就以便携方式运行了：

![zen](./starter_practice_4_zen.assets/zen_9.jpg)

配置完向导后，进入Zen 浏览器的主界面：

![zen](./starter_practice_4_zen.assets/zen_10.jpg)

Zen 浏览器的页面标签，不是在窗口顶部，而是在左侧垂直排列，这是一个使用习惯上最大的不同，需要稍微适应一下。

实际使用过程中，Zen 浏览器运行稳定，速度很快，占用资源确实很少，又极其注重保护用户隐私，值得大家去试用。


------
Starter 3.0 免费版发布： https://github.com/kinsight12/starter


