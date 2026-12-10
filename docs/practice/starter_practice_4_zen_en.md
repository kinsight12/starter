# Starter in Practice (4): Zen Browser

This article explains how to decouple the `Zen Browser` from the operating system and manage it within `Starter`.

The most commonly used browser software includes Google Chrome, Microsoft Edge, 360 Browser, QQ Browser, etc. After using these browsers for a long time, you will find that they either consume too much memory resources or collect user data, failing to protect user privacy. Under such circumstances, many people are looking for a browser that consumes fewer resources, has good performance, and can also protect user privacy. Zen Browser is positioned exactly like this.

The official website introduction of Zen Browser is as follows:

Let browsing be peaceful
Boost your productivity

Zen Browser is an open-source browser deeply customized based on the Firefox engine, integrating modern design aesthetics with the philosophy of productivity. Through innovative features such as vertical tabs, workspaces, and split views, it creates a focused, organized, and efficient browsing experience for developers, researchers, and creative professionals.
text


I have been using Zen Browser deeply for over a year, and the experience is excellent. It has now replaced Chrome as my main browser software. Therefore, I highly recommend it to everyone today.

## I. Extract Zen Browser Files

Zen Browser's official website: https://zen-browser.app/
GitHub repository: https://github.com/zen-browser/desktop

Zen Browser supports the three major platforms: Windows, Linux, and MacOS. Download the Windows version of Zen Browser from the official website or GitHub. The file name is `zen.installer.exe`.

Use the 7-Zip file manager to locate the folder where `zen.installer.exe` is located:

![zen](./starter_practice_4_zen.assets/zen_1.jpg)

Right-click `zen.installer.exe`, and select `7-Zip` -> `Open archive` from the pop-up menu:

![zen](./starter_practice_4_zen.assets/zen_2.jpg)

The contents of the archive are as follows:

![zen](./starter_practice_4_zen.assets/zen_3.jpg)

Select the `core` directory, right-click, and select `Copy to...` from the menu:

![zen](./starter_practice_4_zen.assets/zen_4.jpg)

In the pop-up dialog, enter the target directory as `D:\Programs\`:

![zen](./starter_practice_4_zen.assets/zen_5.jpg)

Click OK to start copying:

![zen](./starter_practice_4_zen.assets/zen_6.jpg)

After copying is complete, go to the `D:\Programs\` directory, rename the `core` subdirectory to `zen`, and enter the `zen` directory:

![zen](./starter_practice_4_zen.assets/zen_7.jpg)

## II. Create a Portable Version

Zen Browser itself supports portable mode. We create a `UserData` subdirectory under `D:\Programs\zen` to store Zen Browser's data.

![zen](./starter_practice_4_zen.assets/zen_8.jpg)

## III. Put Zen Browser into Starter

Left-click Starter's main window button to show the program list:

![starter](./starter_practice_4_zen.assets/starter_1.jpg)

Drag and drop `zen.exe` from the `D:\Programs\zen` directory into the program list:

![starter](./starter_practice_4_zen.assets/starter_2.jpg)

![starter](./starter_practice_4_zen.assets/starter_3.jpg)

![starter](./starter_practice_4_zen.assets/starter_4.jpg)

Then right-click the Zen icon and select `Properties` from the pop-up menu. The properties menu will pop up:

![starter](./starter_practice_4_zen.assets/starter_5.jpg)

In the parameters field, enter `--profile "D:\Programs\zen\UserData"`, click the `Apply` button, and close the properties dialog.

In Starter's program list, click the Zen icon, and it will run in portable mode:

![zen](./starter_practice_4_zen.assets/zen_9.jpg)

After completing the configuration wizard, enter the Zen Browser main interface:

![zen](./starter_practice_4_zen.assets/zen_10.jpg)

Zen Browser's page tabs are not at the top of the window, but arranged vertically on the left. This is the biggest difference in usage habits and requires a little adaptation.

In actual use, Zen Browser runs stably, is very fast, indeed consumes very few resources, and places extreme emphasis on protecting user privacy. It is worth trying out.


------
Starter 3.0 Free Edition released: https://github.com/kinsight12/starter