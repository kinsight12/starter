# Starter 實戰(4)：Zen Browser

本文介紹如何把 `Zen 瀏覽器`，與作業系統解耦，放入`Starter`中進行管理。

瀏覽器軟體，大家常用的是 Google Chrome、Microsoft Edge、或者 360 瀏覽器、QQ 瀏覽器等。這些瀏覽器用久了，就發現要麼是記憶體資源佔用過多，要麼是蒐集使用者資料，無法保護使用者隱私。這種情況下，很多人就在尋找一款佔用資源少、效能又好、還能保護使用者隱私的瀏覽器。而 Zen 瀏覽器，就是這樣的定位。

Zen 瀏覽器官網的介紹，如下：

讓上網回歸寧靜
提升您的工作效率

Zen Browser 是一款基於 Firefox 引擎深度客製化的開源瀏覽器，融合現代設計美學與生產力哲學。透過垂直標籤、工作空間、分割視圖等創新功能，為開發者、研究者和創意工作者打造專注、有序、高效的上網體驗
text


我已經深度使用 Zen 瀏覽器超過 1 年時間，使用體驗非常好，目前已經替換 Chrome，成為我的主力瀏覽器軟體。因此今天推薦給大家。

## 一、提取 Zen 瀏覽器 檔案

Zen 瀏覽器的官網：https://zen-browser.app/
github 倉庫：https://github.com/zen-browser/desktop

Zen 瀏覽器支援 Windows/Linux/MacOS 三大主流平台，我們從官網或者 github 下載 Zen 瀏覽器 Windows 版本，檔案名為 `zen.installer.exe` 。

用 7-zip 的檔案管理員，定位到 `zen.installer.exe` 所在的資料夾：

![zen](./starter_practice_4_zen.assets/zen_1.jpg)

右鍵點 `zen.installer.exe`，彈出選單中選擇 `7-Zip` -> `開啟壓縮檔` :

![zen](./starter_practice_4_zen.assets/zen_2.jpg)

壓縮檔的內容，如下：

![zen](./starter_practice_4_zen.assets/zen_3.jpg)

選中 `core` 目錄，右鍵選單中選擇 `複製到(C)...` :

![zen](./starter_practice_4_zen.assets/zen_4.jpg)

彈出對話框中，輸入目標目錄為 `D:\Programs\` :

![zen](./starter_practice_4_zen.assets/zen_5.jpg)

按確定按鈕，開始複製：

![zen](./starter_practice_4_zen.assets/zen_6.jpg)

複製完成後，我們到 `D:\Programs\` 目錄下，把 `core` 子目錄改名為 `zen`， 進入 `zen` 目錄：

![zen](./starter_practice_4_zen.assets/zen_7.jpg)

## 二、製作便攜版

Zen 瀏覽器本身就支援便攜模式。我們在 `D:\Programs\zen` 目錄下建立 `UserData` 子目錄，用於儲存 Zen 瀏覽器的資料。

![zen](./starter_practice_4_zen.assets/zen_8.jpg)

## 三、將 Zen 瀏覽器 放入 Starter 中

滑鼠左鍵點 Starter 的主視窗按鈕，顯示出程式清單：

![starter](./starter_practice_4_zen.assets/starter_1.jpg)

將 `D:\Programs\zen` 目錄下的 `zen.exe` 拖曳到 程式清單中：

![starter](./starter_practice_4_zen.assets/starter_2.jpg)

![starter](./starter_practice_4_zen.assets/starter_3.jpg)

![starter](./starter_practice_4_zen.assets/starter_4.jpg)

然後滑鼠右鍵點 zen 的圖示，彈出選單中選擇`內容`，彈出內容選單：

![starter](./starter_practice_4_zen.assets/starter_5.jpg)

在參數中，輸入 `--profile "D:\Programs\zen\UserData"` ,按 `套用` 按鈕，關閉內容對話框。

在 Starter 的程式清單中，點擊 Zen 的圖示，就以便攜方式執行了：

![zen](./starter_practice_4_zen.assets/zen_9.jpg)

設定完精靈後，進入 Zen 瀏覽器的主介面：

![zen](./starter_practice_4_zen.assets/zen_10.jpg)

Zen 瀏覽器的頁面標籤，不是在視窗頂部，而是在左側垂直排列，這是一個使用習慣上最大的不同，需要稍微適應一下。

實際使用過程中，Zen 瀏覽器執行穩定，速度很快，佔用資源確實很少，又極其注重保護使用者隱私，值得大家去試用。


------
Starter 3.0 免費版發布： https://github.com/kinsight12/starter

