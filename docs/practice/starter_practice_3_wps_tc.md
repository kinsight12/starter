# Starter 實戰(3)：WPS

本文介紹如何把 `WPS Office`，與作業系統解耦，放入`Starter`中進行管理。

WPS Office，是大家常用的辦公軟體。我們希望作業系統啟動完成後，WPS Office 軟體就立刻處於可用狀態。
因此，我們需要Starter在隨作業系統啟動的過程中，就把WPS Office 自動注入到系統中，無需我們再做任何額外的動作。

本文詳細介紹如何實現這樣的效果。


## 一、提取 WPS 檔案


我們可以從網路上下載 WPS 綠色精簡版，這樣體積比較小，常用的功能基本都有，完全能夠滿足日常辦公的需要。
這裡，以 WPS V10 為例進行介紹。

原始軟體包：WPS綠色純淨版(無聯網功能) v10.1.0.6876
檔案名稱：WPS绿色纯净版(无联网功能) v10.1.0.6876.zip
大小：78.6MB

用Winrar或者Winzip軟體，開啟WPS軟體包，將裡面的`WPS Office.10.1.0.6876(无联网功能)`目錄直接拖曳到 `D:\Programs\` 目錄下，將其改名為 `wps`，然後進入`wps`子目錄：

![wps](./starter_practice_3_wps.assets/wps_1.jpg)

目錄下有 個 `绿化和卸载.bat` 檔案，既能綠化安裝，又能卸載。

我們把這個檔案複製一份，複製出來的檔案改名為 install.bat。

我們先雙擊 install.bat 運行它，觀察它的安裝行為：

![wps](./starter_practice_3_wps.assets/wps_2.jpg)

它打開了一個新的主控台視窗，設定了視窗背景，視窗中3個選項：輸入1，2，3分別對應綠化、建立桌面圖示、卸載。我們輸入數字 1，按回車：

![wps](./starter_practice_3_wps.assets/wps_3.jpg)

順利安裝完成。

下面，我們就需要修改 install.bat, 讓其只負責安裝，並且無需使用者輸入。

先重啟作業系統，這樣還原軟體就能把我們剛才安裝的痕跡都清除掉。


## 二、install.bat 腳本修改


我們修改`install.bat`安裝腳本，要實現如下目標：
1. 只負責安裝
2. 腳本執行過程中，與使用者無任何互動
3. 不要打開新的命令列視窗。如果當前就是在命令列視窗中運行的，那麼就直接輸出到當前視窗中。
4. 不要對現有的命令列視窗外觀做任何修改。


因此，我們需要懂一些 Windows批次檔的命令，這樣才能對`install.bat`的程式碼進行閱讀和修改。

具體如下：

1. 只負責安裝
   - 把裡面的建立桌面圖示、卸載這些功能對應的程式碼都刪掉。
   
2. 腳本執行過程中，與使用者無互動
   - 刪除選單
   - 刪除接收使用者輸入及判斷的程式碼

3. 不打開新的命令列視窗：
   - 刪掉對應的vbs執行碼

4. 不要對現有的命令列視窗外觀做任何修改。
   - 刪掉設定Title、視窗大小、顏色的程式碼

改好後，儲存檔案。

現在我們右鍵點Windows開始按鈕，彈出選單中選擇 "執行"，輸入 cmd 回車，進入命令列介面，切換到 D:\Programs\wps 目錄，執行 install.bat :

![wps](./starter_practice_3_wps.assets/wps_4.jpg)

可以看到，修改的目標都已經實現。

至此， install.bat 修改完畢。我放在[這裡](./starter_practice_3_wps.assets/install.bat)，供大家參考。


## 三、將 wps 放入Starter中


我通常把 starter.exe 放到 D:\Programs\Starter\ 目錄下，我們在這個目錄下建立一個 `run.bat` 檔案，內容如下：

```bat
@echo off

call D:\Programs\wps\install.bat

然後在 Starter 的主視窗中，點右鍵，選擇"選項"選單：

https://./starter_practice_3_wps.assets/starter_1.jpg

在執行的文字框中，輸入 run.bat ，並且確認 "隨系統啟動" 已經被勾選上，按確定按鈕。
這樣，Starter在隨Windows啟動過程中，就會自動執行 run.bat 檔案，完成Office 的自動注入過程。

WPS 辦公套件，包含的核心軟體有：

    文書處理軟體： office6\wps.exe

    試算表軟體: office6\et.exe

    簡報演示軟體： office6\wpp.exe

我們可以給Starter 新建一個組，組名叫WPS，把這三個核心軟體拖曳到WPS組中，完成後如下圖所示：

https://./starter_practice_3_wps.assets/starter_2.jpg

至此，每次我們開機進入Windows系統，WPS軟體都自動就緒，我們雙擊 WPS檔案可以直接調起對應的WPS軟體來開啟它，我們也可以透過點擊Starter中的WPS程式圖示來運行它，非常便捷。


-----
Starter 3.0 免費版發布： https://github.com/kinsight12/starter
