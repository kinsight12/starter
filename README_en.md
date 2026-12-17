<p align="center">
  <img src="./img/readme/starter.jpg" alt="Starter" width="128" />
</p>

<h1 align="center">Starter</h1>

<p align="center">
  An extremely lightweight and convenient application manager
</p>

<p align="center">
  English | <a href="./README.md">简体中文</a> | <a href="./README_tc.md">繁體中文</a>
</p>

## Background

When using a computer, one of the biggest worries is that one day the computer will fail — for example, Windows may not boot, or it may frequently freeze after startup, making it impossible to continue any work.
In such cases, the only solution is often to reinstall the system.
Anyone who has been through this knows how painful it is: finding a bootable USB drive, writing the OS image, backing up work files from the C drive, installing a fresh OS, installing drivers, configuring Windows, and — even more time-consuming — installing and configuring all the software needed for work.
It often takes many days, and there is no guarantee of restoring the exact same state as before the failure.

To completely avoid this situation, I proposed the plan **[Building an Unbreakable Windows](./docs/unbreakable_windows_en.md)**. Its core points are:

1) Install a clean Windows OS and hardware drivers.
2) Place `Starter.exe` in any directory on the D drive and configure it to start with Windows.
3) Install special restore software or hardware so that the OS is restored on every reboot.
4) Use Starter to manage all applications, fully automating configuration injection, execution, and data backup.

This approach provides the following benefits:

1) Completely eliminates OS failure problems: if anything goes wrong, just reboot to restore normality. Build once, worry-free for life!
2) No need to install antivirus or firewall software; the OS runs significantly faster with greatly reduced resource usage.
3) Applications are injected on demand. Only the app you use is injected; unused apps are not injected.
4) Uninstalling and replacing applications becomes extremely easy: delete with one click in Starter, or drag and drop a new app in.

Even if you do not reinstall the OS or install special restore software/hardware for now, you can still use Starter to categorize and manage applications and documents, giving you a clean desktop.
Moreover, with applications and documents gathered and categorized together, finding and launching them becomes extremely convenient, saving you a lot of time every day.

You can experience it directly from the screenshots below:

<p align="center">
  <img src="./img/readme/starter_dock_en.jpg" alt="Starter dock" />
</p>

Normally, Starter docks at the edge of the screen, showing only a small part (indicated by the red arrow in the screenshot above), so it leaves maximum workspace and does not interfere with your work.

When the mouse moves to the screen edge where Starter is docked, Starter automatically appears, as shown below:

<p align="center">
  <img src="./img/readme/starter_undock_en.jpg" alt="Starter undock" />
</p>

Starter's main window is a button. Press the left mouse button and a list of all your applications pops up, as shown below:

<p align="center">
  <img src="./img/readme/starter_proglist_en.jpg" alt="Starter proglist" />
</p>

Click an icon in the list to run the corresponding application, and Starter automatically returns to its docked state at the screen edge.
The list can contain any file: executable programs, scripts, directories, documents, images, etc.
Behind the scenes, Starter quietly does a lot of work, including automatic application injection, monitoring, and data backup. Users only need to click an application icon with the mouse — truly one-click operation.

## Features

| Feature | Description |
| --- | --- |
| Minimalist | Single executable file |
| Lightweight | The 32-bit version is only 0.07 MB; the 64-bit version is 0.26 MB |
| Portable | Configuration is stored in the directory where the executable resides |
| Secure | No network connection; does not collect or upload user data |
| Multilingual | Supports English, Simplified Chinese, and Traditional Chinese UI; switchable without restart |
| Injection mode | Supports both batch injection at startup and on-demand injection during use |
| Administrator mode | Supports launching programs with administrator privileges |
| File association | Supports launching programs via file association |
| Multiple instances | Supports multiple instances of applications |
| Customization | Colors can be freely customized |

## Platforms

| Package | Description | Platform |
| --- | --- | --- |
| starter_32.zip | 32-bit program | WinXP - Win11 x86/x64 |
| starter_64.zip | 64-bit program | Win7 - Win11 x64 |

See all versions at [GitHub Releases](https://github.com/kinsight12/starter/releases).
Extract `Starter.exe` and run it.

## Documentation

[Starter documentation](./docs/starter_manual_en.md)

[Building an Unbreakable Windows](./docs/unbreakable_windows_en.md)

[Building an Unbreakable Windows (Part 2): A Comprehensive Introduction to System Restore Software](./docs/unbreakable_windows_2_en.md)

[Building an Unbreakable Windows (Part 3): Revealing Starter's Core Principles](./docs/unbreakable_windows_3_en.md)

[Building an Unbreakable Windows (Part 4): With Green, Portable, and Standalone Software, Why Do We Still Need Starter?](./docs/unbreakable_windows_4_en.md)

[Building an Unbreakable Windows (Part 5): Must Starter Be Used with System Restore Software?](./docs/unbreakable_windows_5_en.md)

[Building an Unbreakable Windows (Part 6): Get Started Now](./docs/unbreakable_windows_6_en.md)

[Starter in Practice (1): Chrome](./docs/practice/starter_practice_1_chrome_en.md)

[Starter in Practice (2): Office](./docs/practice/starter_practice_2_office_en.md)

[Starter in Practice (3): WPS](./docs/practice/starter_practice_3_wps_en.md)

[Starter in Practice (4): Zen Browser](./docs/practice/starter_practice_4_zen_en.md)

[Starter in Practice (5): 7-Zip](./docs/practice/starter_practice_5_7zip_en.md)

[Starter in Practice (6): WinRAR](./docs/practice/starter_practice_6_winrar_en.md)

[Starter in Practice (7): Directory Management Magic Tool Q‑Dir](./docs/practice/starter_practice_7_qdir_en.md)

[Starter in Practice (8): TreeSizeFree—A Powerful Tool for Disk Space Analysis](./docs/practice/starter_practice_8_treesize_en.md)

[Starter in Practice (9): Krokiet—The Ultimate Tool for Cleaning Up Duplicate Files](./docs/practice/starter_practice_9_krokiet_en.md)

[Start in Practice (10): HxD Hex Editor](./docs/practice/starter_practice_10_hxd_en.md)


## Source Code

Not open source at this time.

## License

Starter V3.0.0 Free Edition is free for personal users to use permanently. If you like it, you can tip in the software.
Starter V3.0.0 Free Edition prohibits commercial use.

## Feedback

If you encounter problems or have good suggestions, please submit an Issue. Thank you!

## Cooperation and Sponsorship

If you would like to cooperate with or sponsor Starter, please email [kongdesheng@111.com](mailto:kongdesheng@111.com).

## Contact Me

- Email: [kongdesheng@111.com](mailto:kongdesheng@111.com)