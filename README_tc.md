<p align="center">
  <img src="./img/readme/starter.jpg" alt="Starter" width="128" />
</p>

<h1 align="center">Starter</h1>

<p align="center">
  極致輕量便捷的應用程式管理器
</p>

<p align="center">
  <a href="./README_en.md">English</a> | <a href="./README.md">简体中文</a> | 繁體中文
</p>

## 背景

大家在使用電腦過程中，最擔心的事情是突然有一天，電腦出現故障，比如 Windows 作業系統無法啟動，或者啟動後經常莫名其妙當機，讓你無法再進行任何工作。
這種情況下唯一的解決辦法是重新安裝系統。
經歷過這種場景的人，恐怕都心有餘悸，因為重裝的過程太麻煩了。要找可啟動的 U 碟、寫入作業系統的映像、把 C 碟上自己的工作檔案都備份出來、再安裝全新的作業系統、安裝驅動、設定 Windows，工作量更大的是安裝和設定各種自己工作需要的軟體。
經常要折騰許多天，還未必能恢復到和故障之前完全一樣的狀態。

為了徹底避免這種事情發生，我提出了 **[打造永不崩潰的 Windows](./docs/unbreakable_windows_tc.md)** 這一方案，核心要點如下：

1) 安裝乾淨的 Windows 作業系統以及硬體驅動
2) 將 Starter.exe 放到 D 碟任意目錄下，設定為隨 Windows 啟動
3) 安裝一鍵還原軟體或硬體，讓作業系統每次重新啟動都復原
4) 用 Starter 管理所有的應用軟體，全自動處理應用軟體的設定注入、執行和資料備份等工作

採用以上方案，能獲得如下好處：

1）徹底杜絕作業系統故障的問題：出現任何問題只需重新啟動即可恢復正常。一次製作，終生無憂！
2）無需安裝防毒軟體、防火牆軟體，作業系統的執行速度顯著加快，資源佔用極大降低。
3）應用軟體實現按需注入。用哪個就注入哪個，沒用到的就不注入。
4）解除安裝和更換應用軟體，變得極度容易：在 Starter 中一鍵刪除、拖曳放入新應用即可。

即使暫時不重裝作業系統、不安裝一鍵還原軟體或硬體，也可以使用 Starter，把應用程式和文件分類管理起來，還你一個清爽的桌面。
並且應用程式和文件分類彙集在一起後，查找和執行變得極為便捷，每天可以節省你大量的時間。

可以從下圖中，直接體驗一下：

<p align="center">
  <img src="./img/readme/starter_dock_tc.jpg" alt="Starter dock" />
</p>

平時，Starter 會停靠在螢幕的邊上，只露出一點點（上圖中紅色箭頭指向的地方），這樣可以給螢幕留出最大的工作空間，不影響使用者正常工作。

當滑鼠移動到 Starter 停靠的螢幕邊緣時，Starter 會自動顯示出來，見下圖：

<p align="center">
  <img src="./img/readme/starter_undock_tc.jpg" alt="Starter undock" />
</p>

Starter 的主視窗是個按鈕，滑鼠左鍵按下，就會彈出使用者的所有應用程式清單，見下圖：

<p align="center">
  <img src="./img/readme/starter_proglist_tc.jpg" alt="Starter proglist" />
</p>

點擊其中的圖示，就會執行對應的應用程式，並且 Starter 自動恢復至螢幕邊緣停靠狀態。
清單中可以放入任何檔案：可執行程序、腳本、目錄、文件、圖片……
Starter 在背後，默默做了大量工作，實現應用程式的自動注入、監控和資料備份等等。使用者只需要滑鼠點一下應用圖示即可，真正做到一鍵完成。

## 功能

| 特性 | 描述 |
| --- | --- |
| 極簡 | 單一可執行檔 |
| 輕量 | 32 位元版本只有 0.07M，64 位元版本 0.26M |
| 便攜 | 設定資訊保存在可執行檔所在的目錄中 |
| 安全 | 不連網，不蒐集或上傳使用者資料 |
| 多語言 | 支援英文、簡體中文、繁體中文三種介面語言，無需重新啟動即可切換 |
| 注入方式 | 支援啟動時批次注入和使用時按需注入兩種方式 |
| 管理員方式 | 支援用管理員權限啟動程式 |
| 檔案關聯 | 支援以關聯方式啟動的程式 |
| 多實例 | 支援應用程式的多實例 |
| 客製化 | 顏色可以自由客製化 |

## 平台

| 軟體包 | 說明 | 平台 |
| --- | --- | --- |
| starter_32.zip | 32 位元程式 | WinXP - Win11 x86/x64 |
| starter_64.zip | 64 位元程式 | Win7 - Win11 x64 |

所有版本見 [GitHub Releases](https://github.com/kinsight12/starter/releases)。
解壓出 Starter.exe，執行即可。

## 文件

[Starter 文件](./docs/starter_manual_tc.md)

[打造永不崩潰的 Windows](./docs/unbreakable_windows_tc.md)

[打造永不崩潰的Windows(二)：系統還原軟體全面介紹](./docs/unbreakable_windows_2_tc.md)

[打造永不崩潰的Windows(三)：Starter核心原理揭秘](./docs/unbreakable_windows_3_tc.md)

[打造永不崩潰的Windows(四)：有了綠化、便攜、免安裝軟體，為什麼還需要 Starter？](./docs/unbreakable_windows_4_tc.md)

[打造永不崩潰的Windows(五)：Starter必須搭配系統還原軟體嗎？](./docs/unbreakable_windows_5_tc.md)

[打造永不崩潰的Windows(六)：現在就動手，別等系統崩了才追悔莫及](./docs/unbreakable_windows_6_tc.md)

[Starter 實戰(1)：Chrome](./docs/practice/starter_practice_1_chrome_tc.md)

[Starter 實戰(2)：Office](./docs/practice/starter_practice_2_office_tc.md)

[Starter 實戰(3)：WPS](./docs/practice/starter_practice_3_wps_tc.md)

[Starter 實戰(4)：Zen Browser](./docs/practice/starter_practice_4_zen_tc.md)

[Starter 實戰(5)：7-Zip](./docs/practice/starter_practice_5_7zip_tc.md)

[Starter 實戰(6)：WinRAR](./docs/practice/starter_practice_6_winrar_tc.md)

[Starter 實戰(7)：目錄管理神器Q‑Dir](./docs/practice/starter_practice_7_qdir_tc.md)

[Starter 實戰(8)：磁盤空間分析利器TreeSizeFree](./docs/practice/starter_practice_8_treesize_tc.md)

[Starter 實戰(9)：重複文件清理神器 Krokiet](./docs/practice/starter_practice_9_krokiet_tc.md)

[Starter 實戰(10)：十六進制編輯器HxD](./docs/practice/starter_practice_10_hxd_tc.md)


## 原始碼

暫不開源。

## License 許可

Starter V3.0.0 免費版，個人使用者可以永久免費使用，喜歡的話可以在軟體中打賞。
Starter V3.0.0 免費版，禁止商用。

## 回饋

如遇到問題，或者有好的建議，請提 Issue，謝謝！

## 合作與贊助

如果你希望與 Starter 合作或贊助 Starter，歡迎寫信至 [kongdesheng@111.com](mailto:kongdesheng@111.com)。

## 聯絡我

- 電子郵件：[kongdesheng@111.com](mailto:kongdesheng@111.com)