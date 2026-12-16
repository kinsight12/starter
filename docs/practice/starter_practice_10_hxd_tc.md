# Starter 實戰(10)：十六進制編輯器HxD

大約一個月之前，一個知名的文本編輯器軟件在我的電腦上崩潰，把我的一個源碼文件搞壞了，文件裡面Windows換行符和Linux換行符交錯出現，導致源碼文件無法正常使用。

因此我不得不找一款十六進制編輯器軟件，來手工修復我的文件。本以為這種小問題，隨便找一個十六進制編輯器都能解決，結果卻讓我大吃一驚：絕大多數十六進制編輯器軟件，只能原地覆蓋改寫，根本不支持插入新字符和刪除字符！我用這樣的工具打開我的文件，找到Linux換行符，需要插入0D字符時才發現這個問題。

嘗試了很多款軟件，最終與 `HxD`相遇。

`HxD` 是 `Maël Hörz` 開發的 Windows 平臺免費軟件，同時兼具文件編輯器、磁盤編輯器、內存編輯器三重身份，並且提供便攜版本，沒有廣告捆綁、沒有功能閹割、不需要訂閱付費。

它最亮眼的優勢之一，就是超大文件處理能力。採用按需加載機制，不再把整個文件一次性讀入內存，哪怕是幾十 GB 的鏡像、磁盤映像，打開速度依舊流暢，不會因為文件體積直接卡死軟件。

核心能力一覽：
✅ **基礎十六進制編輯**：同時展示十六進制與 ASCII 視圖，支持增刪改、搜索、批量替換、跳轉偏移、數據檢視，方便查看不同數據類型；可以導出數據為 C、Java 等代碼數組格式，開發調試非常順手。
✅ **校驗與比對**：內置 MD5、SHA 系列等多種校驗算法，快速校驗文件完整性；支持二進制文件對比，定位兩處二進制之間差異字節。
✅ **底層高階能力**：管理員權限下，支持讀取編輯物理磁盤、分區原始扇區；還能查看、修改運行中進程內存，用於簡單調試、動態數據分析
✅ **配套實用工具**：文件分割、拼接、安全文件粉碎、數據統計，在分析固件、鏡像、備份文件時經常用到。

做開發、逆向、文件修復、底層調試的人，總會遇到文本編輯器打不開的二進制文件：固件、鏡像、異常的 EXE、損壞的數據文件。普通編輯器只能看到亂碼，而 HxD 就是直達字節底層的經典工具，發佈多年，在技術圈口碑穩定，個人、商用均可免費使用。


本文介紹如何把 `HxD`，放入`Starter`中進行管理。


## 一、安裝 `HxD`

`HxD` 的官網：`https://mh-nexus.de/en/hxd/` 或者 `https://hxdhexeditor.com/`
`HxD` 在`SourceForge`的地址： `https://sourceforge.net/app/hxd-hex-editor/`

可以從上面的地址下載 `HxD`。官網有時國內訪問不了，但`SourceForge`基本都能訪問。

`HxD` 最新版本 2.5.0.0， 安裝包文件名 `HxDSetup.zip`，大小 3.2MB。

打開 `HxDSetup.zip`:

![HxD](./starter_practice_10_hxd.assets/hxd_1.jpg)

裡面只有一個`HxDSetup.exe` 文件，雙擊運行它，出現安裝界面：

![HxD](./starter_practice_10_hxd.assets/hxd_2.jpg)

點"確定"按鈕，繼續：

![HxD](./starter_practice_10_hxd.assets/hxd_3.jpg)

點"下一步"按鈕，繼續：

![HxD](./starter_practice_10_hxd.assets/hxd_4.jpg)

選"接受協議"，點"下一步"按鈕，繼續：

![HxD](./starter_practice_10_hxd.assets/hxd_5.jpg)

安裝位置，輸入 `D:\Programs\HxD`, 點"下一步"按鈕，繼續：

![HxD](./starter_practice_10_hxd.assets/hxd_6.jpg)

附加任務都不選，點"下一步"按鈕，繼續：

![HxD](./starter_practice_10_hxd.assets/hxd_7.jpg)

點"安裝"按鈕，繼續：

![HxD](./starter_practice_10_hxd.assets/hxd_8.jpg)

選擇"運行 `HxD Hex Editor`"，按"完成"按鈕，完成安裝。然後 HxD 運行起來，出現主界面：

![HxD](./starter_practice_10_hxd.assets/hxd_9.jpg)

把文件拖拽進HxD的窗口，就能以十六進制方式查看和編輯它。

我們來看一下安裝目錄  `D:\Programs\HxD` :

![HxD](./starter_practice_10_hxd.assets/hxd_10.jpg)

核心就是一個 `HxD.exe`文件，本身就是便攜版，`Settings` 子目錄存放配置信息。



## 二、用`Starter`管理`HxD`


`HxD`本身就是便攜版，因此無需對其做額外操作，直接把 `HxD.exe` 拖拽到 `Starter` 的程序列表中即可：

![HxD](./starter_practice_10_hxd.assets/hxd_11.jpg)

這樣，需要使用`HxD`的時候，就在`Starter`中一鍵快速啟動即可。


搭配之前介紹的工具集合，就可以補全整條工作流：Q‑Dir 多窗格管理文件，TreeSize Free 分析空間佔用，Krokiet 清理重複冗餘，HxD 深入二進制底層分析。一套組合，從文件整理到底層調試全部覆蓋。


------
Starter V3.0 免費版發佈： https://github.com/kinsight12/starter

