# Starter 實戰(1)：Chrome

本文介紹如何把Google Chrome瀏覽器，與作業系統解耦，放入Starter中進行管理。


## 一、提取Chrome檔案


從下面的位址下載Chrome最新版的離線安裝包：

| 作業系統 | 版本 | 下載連結 |
| --- | --- | --- |
| Windows | 64位元版本 | [ChromeStandaloneSetup64.exe](https://dl.google.com/chrome/install/ChromeStandaloneSetup64.exe) |
| Windows | 32位元版本 | [ChromeStandaloneSetup.exe](https://dl.google.com/chrome/install/ChromeStandaloneSetup.exe) |

我們需要從Chrome離線安裝包中直接把Chrome可執行檔及相關支援檔案都提取出來，需要工具：7zip.
從下面的位址下載7zip的最新版：

| 作業系統 | 版本 | 下載連結 |
| --- | --- | --- |
| Windows | 64位元版本 | [7z2606-x64.exe](https://www.7-zip.org/a/7z2606-x64.exe) 或 [7z2606-x64.exe](https://github.com/ip7z/7zip/releases/download/26.06/7z2606-x64.exe) |
| Windows | 32位元版本 | [7z2606.exe](https://www.7-zip.org/a/7z2606.exe) 或 [7z2606.exe](https://github.com/ip7z/7zip/releases/download/26.06/7z2606.exe) |


下面都以 64位元版本為例進行介紹。32位元版本的程式，只是檔案名稱不同，操作步驟都是完全一樣的。

執行 `7z2606-x64.exe` ，安裝介面如下：

![7zip安裝](./starter_practice_1_chrome.assets/7zip_1.jpg)

安裝目錄預設為 `C:\Program Files\7-Zip\`， 我們改為 `D:\Programs\7-Zip\`,  點 Install 按鈕安裝，然後出現安裝完成介面：

![7zip安裝](./starter_practice_1_chrome.assets/7zip_2.jpg)

點`Close`按鈕，完成安裝。

從Windows 的開始功能表中，找到 `7-Zip File Manager` ，點擊運行，出現7Zip 檔案管理器主介面，在這個介面中，把目錄切換到 chrome離線安裝包所在的目錄，選中它：

![chrome](./starter_practice_1_chrome.assets/7zip_3.jpg)

滑鼠右鍵點Chrome安裝包檔案，彈出選單中選擇 `7-Zip`，彈出的二級選單中選擇 `開啟壓縮包` ：

![chrome](./starter_practice_1_chrome.assets/7zip_4.jpg)

然後彈出如下視窗：

![chrome](./starter_practice_1_chrome.assets/7zip_5.jpg)

滑鼠左鍵雙擊 updater.7z 檔案，出現如下介面：

![chrome](./starter_practice_1_chrome.assets/7zip_6.jpg)

滑鼠左鍵雙擊bin目錄，逐層進入子目錄 Offline\{99ea5295-a5f3-4478-8d6e-e95ae01ac825}\{8A69D345-D564-463c-AFF1-A69D9E530F96}，最終介面如下：

![chrome](./starter_practice_1_chrome.assets/7zip_7.jpg)

右鍵點那個 chrome_installer.exe ，彈出選單中選擇 `目前視窗開啟` ：

![chrome](./starter_practice_1_chrome.assets/7zip_8.jpg)

出現如下介面：

![chrome](./starter_practice_1_chrome.assets/7zip_9.jpg)

右鍵點 chrome.7z, 彈出選單中選擇 `目前視窗開啟` ：

![chrome](./starter_practice_1_chrome.assets/7zip_10.jpg)

經過7zip解壓後，顯示如下介面：

![chrome](./starter_practice_1_chrome.assets/7zip_11.jpg)

選中 Chrome-bin 目錄，點工具列中的解壓按鈕，彈出的對話框中，把解壓的目的目錄設定為   `D:\Programs\` ：

![chrome](./starter_practice_1_chrome.assets/7zip_12.jpg)

按確定按鈕。然後關閉7zip的全部視窗。



## 二、把Chrome做成可攜版


用Windows檔案總管開啟 `D:\Programs\`， 把下面的`Chrome-bin` 目錄改名為 `Chrome`, 然後進入到`Chrome`目錄下：

![chrome](./starter_practice_1_chrome.assets/chrome_1.jpg)

滑鼠右鍵按住chrome.exe, 往目前目錄下的空白處拖曳：

![chrome](./starter_practice_1_chrome.assets/chrome_2.jpg)

放開滑鼠右鍵，在彈出的選單中選擇 `在目前位置建立捷徑` ：

![chrome](./starter_practice_1_chrome.assets/chrome_3.jpg)

然後把捷徑的檔案名稱從 `chrome.exe` 改為 `chrome` ，再建立一個 `UserData` 子目錄：

![chrome](./starter_practice_1_chrome.assets/chrome_4.jpg)

滑鼠右鍵點 chrome捷徑，彈出的選單中選擇 `屬性` ：

![chrome](./starter_practice_1_chrome.assets/chrome_5.jpg)

在目標的文字框中，增加參數，最後變為：
```
D:\Programs\Chrome\chrome.exe --disable-infobars --user-data-dir=D:\Programs\Chrome\UserData
```

![chrome](./starter_practice_1_chrome.assets/chrome_6.jpg)

按確定按鈕，關閉屬性對話框。

滑鼠左鍵雙擊 chrome的捷徑，運行chrome：

![chrome](./starter_practice_1_chrome.assets/chrome_7.jpg)

此時chrome 已經是可攜版了，它的資料都會儲存到 UserData 子目錄下。


## 三、把Chrome放入Starter中


滑鼠移動到 Starter 停靠區，按Starter主介面的按鈕，彈出程式列表：

![starter](./starter_practice_1_chrome.assets/starter_1.jpg)

在Windows檔案總管中，滑鼠左鍵按住 chrome捷徑，向Stater的程式列表中拖曳：

![starter](./starter_practice_1_chrome.assets/starter_2.jpg)

拖曳進Starter的程式列表中：

![starter](./starter_practice_1_chrome.assets/starter_3.jpg)

放開滑鼠，chrome就會被加入到 Starter的程式列表中：

![starter](./starter_practice_1_chrome.assets/starter_4.jpg)

在 Starter的程式列表中，滑鼠右鍵點chrome圖示，彈出的選單選擇 `屬性`，可以看到捷徑被正確解析出來了 ：

![starter](./starter_practice_1_chrome.assets/starter_5.jpg)

現在就可以在 Starter中，點擊 Chrome 圖示，來運行它了！

![starter](./starter_practice_1_chrome.assets/starter_6.jpg)

