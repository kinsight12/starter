# Starter 實戰(6)：WinRAR

本文介紹如何把 `WinRAR`，與作業系統解耦，放入`Starter`中進行管理。

`WinRAR` 是一款非常流行的壓縮解壓縮軟體，功能易用、介面整潔，因此得到了廣泛的使用。
本文介紹如何把`WinRAR`本身進行綠化，放入`Starter`中進行管理。


## 一、安裝 `WinRAR`


我們先下載 `WinRAR` 軟體，把它安裝一次，觀察它的安裝行為。（在系統還原軟體的防護下，重新開機即可清除掉安裝痕跡）

WinRAR的官網位址為：www.win‑rar.com
從官網下載WinRAR的最新版 7.23 繁體中文版，https://www.rarlab.com/rar/winrar‑x64‑723sc.exe
檔案名為 winrar‑x64‑723sc.exe 。按兩下這個檔案，開始安裝：

![WinRAR](./starter_practice_6_winrar.assets/winrar_1.jpg)

安裝的目標資料夾預設是 `C:\Program Files\WinRAR`，咱們改成 `D:\Programs\WinRAR`，按`安裝`按鈕繼續：

![WinRAR](./starter_practice_6_winrar.assets/winrar_2.jpg)

在`外殼整合`中，選取 `層的關聯功能表`，按`確定`按鈕繼續：

![WinRAR](./starter_practice_6_winrar.assets/winrar_3.jpg)

出現安裝完成介面，按`完成`按鈕結束安裝。

在Windows的開始功能表中，已經出現了 `WinRAR` 程式集，執行其中的 `WinRAR`，出現主介面：

![WinRAR](./starter_practice_6_winrar.assets/winrar_4.jpg)

點功能表 `選項` → `設定` ：

![WinRAR](./starter_practice_6_winrar.assets/winrar_5.jpg)

顯示設定介面:

![WinRAR](./starter_practice_6_winrar.assets/winrar_6.jpg)

設定介面中，可以依據自己的喜好進行設定。我通常會切換到`路徑`頁面，設定解壓檔案的預設路徑為 `D:\Temp` :

![WinRAR](./starter_practice_6_winrar.assets/winrar_7.jpg)

設定好後，按`確定`按鈕，關閉設定介面。然後關閉WinRAR 程式。


我們設定好的資訊，被WinRAR儲存到哪裡了呢？

我們先到WinRAR的安裝目錄 D:\Programs\WinRAR 目錄下看一下：

![WinRAR](./starter_practice_6_winrar.assets/winrar_8.jpg)

依時間反向排序，只有 rarnew.dat 和 zipnew.dat 兩個檔案是剛產生的，並且這兩個檔案不像是用來儲存咱們剛才設定的設定資訊的。

因此，咱們進行追查，去C槽使用者目錄下看看。

在使用者目錄下，只找到了一個 WinRAR 目錄：

![WinRAR](./starter_practice_6_winrar.assets/winrar_9.jpg)

這個目錄下，有一個新產生的 version.dat 檔案。也不像是用於儲存設定資訊的。
(這裡的WinRAR目錄所在的父目錄，對應的環境變數是 APPDATA)


那就只有最後一個地方了：Windows登錄檔！

在登錄檔中，找到了WinRAR 儲存的各種資訊：

![WinRAR](./starter_practice_6_winrar.assets/winrar_10.jpg)

登錄檔的其它地方，還有WinRAR的資訊，包括檔案類型的關聯、檔案總管右鍵功能表的整合等。

到這裡，我們就搞明白了。如果要在一個沒有WinRAR的系統中，快速匯入WinRAR，只需要：
‑ 復原C槽中WinRAR在使用者目錄下的檔案
‑ 匯入WinRAR的登錄檔資訊

因此，下面我們就開始做這兩方面的工作。


## 二、製作WinRAR可攜版


我們先在 D:\Programs\WinRAR 下新建install 子目錄，把WinRAR在登錄檔中的資訊匯出來，存成 winrar.reg 檔案，放到 install子目錄下。

![WinRAR](./starter_practice_6_winrar.assets/winrar_11.jpg)

然後，在install 子目錄下建立 AppData 子目錄，把使用者目錄下找到的那個 WinRAR目錄複製到 AppData 目錄下：

![WinRAR](./starter_practice_6_winrar.assets/winrar_12.jpg)

最後，在 install 子目錄下，新建  install.bat 檔案，內容如下：

```bat
@echo off
set mydir=%~dp0
set mydir=%mydir:~0,-1%

xcopy /s /y /q /f "%mydir%\AppData\*.*" "%APPDATA%"
regedit /s "%mydir%\winrar.reg"
```

至此，WinRAR 可攜版需要的檔案，就都做好了。我放在這裡，供大家參考：[winrar.reg](./starter_practice_6_winrar.assets/winrar.reg) 和 [install.bat](./starter_practice_6_winrar.assets/install.bat)


## 三、用 Starter 注入 WinRAR


我們希望 Windows 啟動完成後，WinRAR 就處於可用狀態：按兩下壓縮檔案就能呼叫 WinRAR 打開，Windows 檔案總管中滑鼠右鍵功能表中有 WinRAR 的操作功能表。
因此，我們需要把 WinRAR 的注入，放到 Starter 的啟動注入指令稿中。

我通常把 Starter.exe 放到 D:\Programs\Starter\ 目錄下，我們在這個目錄下建立一個 run.bat 檔案，內容如下：

```
@echo off

call D:\Programs\WinRAR\install\install.bat
```

如果已經有run.bat 檔案， 就把最後一行新增到run.bat檔案的末尾即可。


現在我們重新開機，讓系統還原軟體清除掉我們安裝的 WinRAR，等重新進入 Windows 後，我們來檢驗 Starter 是否成功把 WinRAR 注入到系統中。

![WinRAR](./starter_practice_6_winrar.assets/winrar_13.jpg)

可以看到，環境變數 APPDATA 目錄下的 WinRAR 目錄已經被正確注入，並且整合的右鍵功能表也正確。
說明 Starter 已經成功注入了 WinRAR。
這樣，我們就有了 WinRAR 可攜版，可以用 Starter 來注入，也可以隨時解除注入，讓軟體與作業系統解耦開，非常靈活。


--------
Starter V3.0 免費版釋出： https://github.com/kinsight12/starter
