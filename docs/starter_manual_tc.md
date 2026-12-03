# <center>Starter 產品使用文檔</center>
<center>Starter V3.0.0</center>

## 開始使用

Starter 通過zip 格式發佈軟件包，本次發佈有兩個軟件包：
| 軟件包 | 大小 | 說明 |
| ------ | ---- | ---- |
| starter_x86.zip | 0.07M  | 適用x86/x64, 支持操作系統winxp和更高版本Windows |
| starter_x64.zip | 0.2M  | 使用x64, 支持操作系統win7和更高版本Windows, 需VC++ 2005 Redistibutable |

下載後，解壓，只有一個starter.exe 文件，放到任意一個目錄下，如 D:\Programs\Starter\ 目錄下即可。
注意: **不要放到C盤上!** 這一點極為關鍵！
再說一遍：**不要放到C盤上！！**

雙擊 starter.exe 即可啟動，啟動後會在屏幕左上角看到Starter的主界面：

![Start](../img/docs/manual/starter.jpg)

 
## 快速上手

Starter 主界面由2部分構成，見下圖：

![Main Area](../img/docs/manual/tc/main_area.jpg)

先介紹右邊：右邊是拖拽區域，鼠標移動到此區域，鼠標指針會變成拖拽的形狀：

![Drag](../img/docs/manual/drag.jpg)

按下鼠標左鍵，按住不放，就可以把Starter拖動到別的位置。
如果新位置距離屏幕邊緣很近，那麼Starter會自動停靠到屏幕邊緣：

![dock](../img/docs/manual/dock.jpg)

屏幕上下左右四邊都可以自動停靠。鼠標移過去，Starter 又會自動顯示出來：

![undock](../img/docs/manual/undock.jpg)

平時，我們通常讓Starter停靠在屏幕邊上，這樣把屏幕空間都騰出來，給工作用。

再來看左邊，左邊區域是個按鈕，鼠標左鍵按下，會彈出應用程序列表：

![proglist](../img/docs/manual/proglist.jpg)

我們第一次運行 Starter時，Starter會默認添加兩個程序：Windows資源管理器和記事本。
鼠標移動到程序圖標上時，程序圖標會自動高亮，同時顯示程序的說明：

![hover](../img/docs/manual/hover.jpg)

鼠標左鍵點擊程序圖標，就會運行這個程序：

![progrun](../img/docs/manual/progrun.jpg)

應用程序運行後，Starter會自動收起程序列表，然後停靠回屏幕邊緣。


我們詳細看一下應用程序列表：

![proglist](../img/docs/manual/tc/proglist_area.jpg)

多個應用程序，被放入一個組中，組前面的文字是組名稱，後面的一排圖標是這個組裡的應用程序。


可以增加新的組：在組名處點鼠標右鍵，

![proglist_menu_add_group](../img/docs/manual/tc/proglist_menu_add_group.jpg)

在彈出的菜單中選擇 "增加組"：

![dlg_add_group](../img/docs/manual/tc/dlg_add_group.jpg)

組名可以自己任意命名，比如，輸入 Tools作為新的組名，按確定按鈕，就會增加一個新組Tools：

![add_group_result](../img/docs/manual/add_group_result.jpg)

這個組目前沒有任何成員。我們可以把任意一個文件拖拽到這個組內，包括可執行文件、目錄、快捷方式、各種文檔、圖片等等。
比如，我們想把Windows的計算器程序，放到Tools組中：在C:\Windows\System32 目錄下找到 calc.exe ，鼠標左鍵按下拖拽它：

![drag_calc](../img/docs/manual/drag_calc.jpg)

拖拽到Tools組的程序列表區：

![drag_calc](../img/docs/manual/drag_calc2.jpg)

鬆開鼠標左鍵，計算機程序就被加到Tool組中了：

![drag_calc3](../img/docs/manual/drag_calc3.jpg)


通過增加組、拖拽程序方式，可以非常容易地組織我們的工作臺，同類的程序和文檔放在一個組內，減少到資源管理器中層層查找的時間，顯著提供工作效率，讓我們把時間專注在工作內容上，而不是找程序、找文檔上。

經過有效組織後，某個用戶的程序列表就是這樣的：

![proglist](../img/docs/manual/starter_proglist.jpg)


組的順序可以調整：比如要把Tools組放到Program組的前面，可以在Tools組名的區域按下鼠標左鍵，向Program組方向拖拽：

![GroupMove](../img/docs/manual/group_move_1.jpg)

如果鼠標位置還在本組區域內，則鼠標指針顯示為一個紅色的禁止標誌。當鼠標移動到其它組區域，鼠標指針會變化：

![GroupMove](../img/docs/manual/group_move_2.jpg)

這時鬆開鼠標左鍵，組就會被放到新的位置上：

![GroupMove](../img/docs/manual/group_move_3.jpg)


組的背景顏色也可以修改：
在組名的區域，按鼠標右鍵，在彈出的菜單中選擇 "背景" :

![GroupBG](../img/docs/manual/tc/group_bg_1.jpg)

會彈出顏色選擇對話框：

![GroupBG](../img/docs/manual/group_bg_2.jpg)

選擇一個新的顏色，按確定，組的背景就修改了。

![GroupBG](../img/docs/manual/group_bg_3.jpg)

應用程序的位置可以通過拖拽方式進行任意調整：
鼠標放在應用程序圖標上，左鍵按下，保持按下狀態，向目標位置進行拖拽：

![AppMove](../img/docs/manual/app_move_1.jpg)

拖拽的方向會出現一根豎線，提示應用程序的新位置。這裡演示拖拽到另一個組中：

![AppMove](../img/docs/manual/app_move_2.jpg)

放開鼠標，應用程序就會被放置到新的位置上：

![AppMove](../img/docs/manual/app_move_3.jpg)

組內應用程序位置移動，操作方法相同。


## 配置選項

在Starter主窗口上，點鼠標右鍵，在彈出菜單中選擇 "選項"：

![Options](../img/docs/manual/tc/options_1.jpg)

彈出選項界面：

![Options](../img/docs/manual/tc/options_2.jpg)

裡面的選項，介紹如下：
- 語言：設置界面顯示的語言，支持三種：英文、簡體中文、繁體中文。更改後界面會立即切換。

![Options](../img/docs/manual/tc/options_3.jpg)

- 背景：設置Starter 主界面的背景色。點擊顏色塊，會彈出顏色設置窗口進行設置。
- 圖標大小：設置應用程序列表中圖標的大小，可以設置大中小三種。
- 顯示組名：勾選，則程序列表中會顯示組名。取消勾選，則組名不顯示，這樣可以節省顯示空間，更為簡潔。
- 隨系統啟動：默認勾選，代表隨操作系統啟動。取消，則不自動啟動。
- 運行：可以配置一個腳本文件，Starter啟動時會自動運行這個腳本文件。通常寫一個bat或cmd批處理文件，實現應用程序的批量注入。



## 高階部分

應用列表中，在應用程序的圖標上點右鍵，彈出菜單中選擇 "屬性"：

![Options](../img/docs/manual/tc/app_properties_1.jpg)

會顯示屬性界面：

![Options](../img/docs/manual/tc/app_properties_2.jpg)

各個屬性，介紹如下：
- 程序：要運行的應用程序，也可以是腳本、文檔、圖片，各種文件都可以。如果不是可執行的文件或腳本，那麼會啟動關聯的應用程序來打開它。
支持絕對路徑和相對路徑。如果是相對路徑，那麼必須提供工作目錄，是相對工作目錄的路徑。
如果按最右邊的按鈕，會打開文件對話框，選擇自己需要運行的程序。
- 參數：應用程序運行的參數。可選，沒有可以不填。參數最右邊的按鈕，是用來打開程序所在的目錄的。
- 工作目錄：運行程序的工作目錄。可選，不設置的話，則工作目錄為應用程序所在的目錄。
- 圖標文件：可以指定一個文件，作為顯示圖標。這個文件可以是任意文件，會獲取其在Windows資源管理器中默認顯示的圖標。可選。按最右邊的按鈕，會打開文件選擇對話框進行文件選取。
- 初始命令：運行程序之前，需要先運行這個初始命令。可選。通常用於對程序進行初始化工作，比如向系統中複製一些文件，寫入註冊表等等。
- 退出程序，退出命令：這兩個選項是相關的。有些程序會把配置文件、緩存、數據等放到 %APPDATA% 或者 %LOCALAPPDATA% 目錄下的某個子目錄下，因此我們需要在應用程序退出時將這些數據備份出來，免得Windows操作系統重啟，這些新的數據都丟失了。退出命令就是配置一個腳本，用來將數據備份出來。
對應的初始命令，就是把這些數據再複製到系統中對應的目錄中，這樣操作系統重啟，應用程序的數據依然是最新的。
一次Windows會話中，一個程序被多次啟動和退出，初始命令只會執行一次。
退出程序是指要監控哪個程序退出。默認就是運行的那個程序。但有些場景，運行的程序是個腳本，腳本中會再啟動其他應用程序，因此這種情況下要被監控的退出程序就不是啟動的那個程序。
- 註釋：對應用程序的註釋說明。當鼠標停在應用程序圖標上時，這些註釋會顯示出來。
- 單實例：這個應用程序只能啟動一個實例。
- 管理員：需要管理員權限來啟動這個程序。
- 殺掉：Starter退出時，這個被監控的程序也要被強行結束。

應用程序菜單的第二項，是 "定位"：

![Locate](../img/docs/manual/tc/app_locate_1.jpg)

選擇後，會打開應用程序所在的目錄，並且選中所指定的程序。

![Locate](../img/docs/manual/app_locate_2.jpg)


應用程序菜單的第三項，是 "克隆"：

![Clone](../img/docs/manual/tc/app_clone_1.jpg)

選擇後，會在當前程序的右邊增加一個程序，這個新程序的初始屬性設置與當前程序完全相同。會彈出屬性對話框，讓你進一步修改：

![Clone](../img/docs/manual/tc/app_clone_2.jpg)

這個功能，通常用於一個目錄下多個程序加入進來，它們共享一些相同的配置參數。或者一個程序有多個版本，僅僅是目錄位置不同，參數等信息完全相同或接近。


應用程序菜單的第四項，是 "刪除"：

![Delete](../img/docs/manual/tc/app_delete_1.jpg)

選擇後，會直接把這個程序刪除掉，沒有確認。注意，只是從Starter的程序列表中刪除，並沒有將這個程序文件從磁盤上刪除。


## 其它功能

在程序列表的組名區域，點鼠標右鍵，彈出菜單的第一項是 "隱藏"：

![Hide](../img/docs/manual/tc/starter_hide_1.jpg)

選擇後，會把程序列表關閉，Starter 主界面恢復至停靠狀態。

彈出菜單的第二項是 "增加程序"：會在當前鼠標所在的組中，增加一個程序。彈出程序屬性窗口，可以自行填寫。

![AddApp](../img/docs/manual/tc/add_app_1.jpg)


彈出菜單的第三項是 "增加組"，前面已經介紹過了。

彈出菜單的第四項是 "改組名"，選擇後，會彈出修改組名的對話框：

![GroupNameModify](../img/docs/manual/tc/group_name_modify_1.jpg)

輸入新的組名，按確定，即可修改。

彈出菜單的第五項是 "刪除組"，選擇後，會彈出刪除組的確認對話框：

![GroupDelete](../img/docs/manual/tc/group_delete_1.jpg)

按確定按鈕即可刪除，按取消按鈕則放棄刪除。



在Starter主界面，點鼠標右鍵，彈出Starter的主菜單：

![StarterMenu](../img/docs/manual/tc/starter_menu_1.jpg)

彈出菜單的第一項是 "增加組"：功能與程序列表中的增加組完全相同。如果不小心把程序列表中的組全部都刪除掉了，那麼就只能通過這裡來增加第一個組了。

彈出菜單的第二項是 "選項"，前面已經介紹過。

彈出菜單的第三項是 "打賞"，選擇此項，會彈出打賞界面，支持微信和支付寶。如果您使用這個軟件感到滿意，這個軟件確實給您帶來了價值，請給作者打賞，非常感謝！

彈出菜單的第四項是 "關於"，會顯示 Starter軟件的版本信息、作者信息、版權信息等。Starter免費版，面向個人用戶，承諾終生永久免費。但禁止商用。

彈出菜單的第五項是 "離開"。當我們需要離開電腦時，可以選擇此項，會讓Windows進行鎖屏界面，並且顯示器會熄滅，進入節能模式。

彈出菜單的第六項是 "退出"。選擇此項，會退出 Starter。
