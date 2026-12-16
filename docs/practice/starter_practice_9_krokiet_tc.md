# Starter 實戰(9)：重複文件清理神器 Krokiet

硬盤越用越滿，相冊、素材庫、電子書、軟件目錄、項目文檔裡塞滿大量重複文件，複製備份幾次之後，連自己都分不清哪一份是原版。很多查重工具只比對文件名，很容易漏判、誤判； Krokiet幫你精準揪出所有冗餘文件，乾淨釋放磁盤空間。

`Krokiet` 完全開源免費，基於 Rust 核心引擎，搭配 Slint 界面框架，掃描速度快，資源佔用低，Windows、macOS、Linux 全都支持，同時支持便攜版，解壓即用，在多臺電腦上直接運行，無捆綁、無廣告、不後臺自啟，完全本地運算，不上傳你的任何文件，隱私安全有保障。

`Krokiet`不只是簡單的 “重複文件查找器”，而是一套一站式磁盤冗餘檢測工具箱：
✅ **精準查重文件**：支持按文件名、文件大小、BLAKE3 哈希值多重比對，真正對比文件內容。哪怕兩份文件名字完全不一樣，只要內容一致，就能識別出來，規避普通工具只看文件名的缺陷。
✅ **相似媒體識別**：識別分辨率不同、帶水印、經過裁切壓縮的相似圖片；搭配 FFmpeg 還能檢索相似視頻、音頻，相冊、剪輯素材庫整理神器，非常適合攝影、剪輯創作者。
✅ **批量清掃垃圾文件**：一鍵檢索超大文件、空白文件、空文件夾、臨時緩存文件、損壞無效文件，幫你快速定位佔空間的 “隱形垃圾”，和 TreeSize Free 形成絕佳搭配：TreeSize 看空間分佈，Krokiet 清理重複冗餘。
✅ **靈活的篩選與操作**：掃描完成後可以分組預覽、勾選保留副本、直接打開所在目錄、移動或者刪除文件；掃描過程可控，隨時暫停終止，不會強制清理，所有刪除動作交給你手動確認，最大程度避免誤刪重要資料。


本文介紹如何把 `Krokiet`，放入`Starter`中進行管理。


## 一、安裝 `Krokiet`

`Krokiet`的上一代產品叫 `czkawka`, 現在官方已經停止開發`czkawka`，全面轉向 `Krokiet`了。但github倉庫地址沒變，`czkawka`和`Krokiet`在倉庫的`Release`頁面中都有。
`Krokiet` 下載地址：`https://github.com/qarmin/czkawka/releases/`
最新版本 12.0.2, 我們下載 `windows_krokiet_on_windows_all_backends.zip` ，大小27.4MB。

打開 `windows_krokiet_on_windows_all_backends.zip` 文件：

![Krokiet](./starter_practice_9_krokiet.assets/krokiet_1.jpg)

點工具欄的"解壓到"按鈕，目的地路徑輸入 `D:\Programs\krokiet` ：

![Krokiet](./starter_practice_9_krokiet.assets/krokiet_2.jpg)

按 "確定"按鈕。我們看一下 `D:\Programs\krokiet` 目錄下的文件：

![Krokiet](./starter_practice_9_krokiet.assets/krokiet_3.jpg)

目錄下的 krokiet.exe 是可執行文件，其它都是用於啟動它的腳本。

我們雙擊 `krokiet_winit_software.bat`，`Krokiet`主界面如下：

![Krokiet](./starter_practice_9_krokiet.assets/krokiet_4.jpg)

默認界面是暗色主題，不習慣的話可以改成淺色主題：點左側"掃描"按鈕上方的齒輪圖標，彈出設置界面，去掉暗色主題前面的打勾、按"保存"按鈕即可：

![Krokiet](./starter_practice_9_krokiet.assets/krokiet_5.jpg)

再點左邊的"重複文件"，返回主界面：

![Krokiet](./starter_practice_9_krokiet.assets/krokiet_6.jpg)

Krokiet主界面，可以劃分為5個區域，用序號標註，見下圖：

![Krokiet](./starter_practice_9_krokiet.assets/krokiet_7.jpg)

說明如下：
1. 此區域是要掃描哪些目錄和文件。可以同時對多個目錄、文件進行掃描
2. 此區域是要排除哪些目錄和文件
3. 此區域是選擇掃描的目的是要查找什麼，可以查找重複文件、空文件夾、大文件、空文件、臨時文件、相似圖像、相似視頻等等多種。
4. 此區域是操作按鈕
5. 此區域會顯示掃描結果，可以對文件、目錄進行操作

用例子來實際演示一下：掃描E盤的重複文件：

在1區域點"目錄圖標"的按鈕，添加 E盤：

![Krokiet](./starter_practice_9_krokiet.assets/krokiet_8.jpg)

然後點4區域中的掃描按鈕，迅速就顯示了掃描結果：

![Krokiet](./starter_practice_9_krokiet.assets/krokiet_9.jpg)

對這些重複文件，我們點每行前面的選框，然後按4區域中的刪除按鈕。右鍵也能操作。

其它，對空文件夾、大文件、空文件、臨時文件、相似圖像、相似視頻等的操作，與上面非常類似，不再贅述。


## 二、用`Starter`管理`Krokiet`

`Krokiet` 的信息存儲在2個地方：
- 配置信息存儲在 `%APPDATA%\Qarmin\Krokiet` 目錄下
- 緩存信息存儲在 `%LOCALAPPDATA%\Qarmin\Czkawka` 目錄下

如果我們安裝了系統還原軟件，那麼每次操作系統重啟，Krokiet的信息都會丟失。因此我們需要寫2個腳本，用於實現這些信息的備份和恢復。具體如下：
- 寫一個 `backup.bat` 腳本，在`Krokiet`軟件退出的時候進行備份
- 寫一個 `install.bat` 腳本，在`Krokiet`軟件運行之前把備份文件恢復回去

為了避免把`krokiet`的目錄搞亂，我們在`krokiet`目錄中創建一個子目錄`install`, 把腳本和備份數據都放到`install`子目錄中，再級聯創建 `AppData\Qarmin\Krokiet` 和 `LocalAppData\Qarmin\Czkawka` 子目錄結構。完成後的樣子：

![Krokiet](./starter_practice_9_krokiet.assets/krokiet_10.jpg)

`backup.bat` 腳本,如下：

![Krokiet](./starter_practice_9_krokiet.assets/krokiet_11.jpg)

`install.bat` 腳本,如下：

![Krokiet](./starter_practice_9_krokiet.assets/krokiet_12.jpg)

先雙擊 `backup.bat` 腳本,執行一下，看看備份是否成功。

現在我們回到 `D:\Programs\krokiet`目錄，把 `krokiet_winit_software.bat` 文件拖拽到Starter的程序列表中：

![Krokiet](./starter_practice_9_krokiet.assets/krokiet_13.jpg)

然後右鍵點 `krokiet_winit_software.bat`的圖標，彈出菜單中選擇"屬性"：

![Krokiet](./starter_practice_9_krokiet.assets/krokiet_14.jpg)

屬性窗口中，我們需要設置相關信息，如下：

![Krokiet](./starter_practice_9_krokiet.assets/krokiet_15.jpg)

設置信息，包括：
- 圖標文件：設置為 `D:\Programs\krokiet\krokiet.exe`, 這樣程序列表中的圖標會正常顯示出來
- 初始命令：運行程序之前需要執行的腳本，設置為 `install\install.bat`
- 退出程序：監控哪個程序退出，設置為 `D:\Programs\krokiet\krokiet.exe`
- 退出命令：被監控的程序退出了，需要執行哪個腳本。設置為 `install\backup.bat`
- 註釋：改成 `krokiet`

設置好後，按"應用"按鈕，關閉屬性對話框，返回程序列表界面。現在圖標已經可以正常顯示出來了：

![Krokiet](./starter_practice_9_krokiet.assets/krokiet_16.jpg)

重启操作系統，讓還原軟件清除`krokiet`的信息。再次進入系統後，在Starter中點擊 `krokiet`, 看是否可以正常運行，並且之前的配置信息都被正確恢復回來了。


------
Starter V3.0 免費版發佈： https://github.com/kinsight12/starter

