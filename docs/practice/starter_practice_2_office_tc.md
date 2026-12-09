# Starter 實戰(2)：Office

本文介紹如何把Microsoft Office，與作業系統解耦，放入Starter中進行管理。

Microsoft Office，是大家常用的辦公軟體。我們希望作業系統啟動完成後，Office軟體就立刻處於可用狀態。
因此，我們需要Starter在隨作業系統啟動的過程中，就把Microsoft Office 自動注入到系統中，無需我們再做任何額外的動作。

本文詳細介紹如何實現這樣的效果。


## 一、提取Office檔案


我們可以從網路上下載Office 綠色精簡版，這樣體積比較小，常用的功能基本都有，完全能夠滿足日常辦公的需要。
這裡，以Office 2010為例進行介紹。

原始軟體包：Office 2010四合一綠色精簡版
檔案名稱：Office2010_4in1_20241205.7z
大小：85MB

用Winrar或者7-zip軟體，開啟Office軟體包，將裡面的Office2010目錄直接拖曳到 `D:\Programs\` 目錄下，然後進入Office2010子目錄：

![office](./starter_practice_2_office.assets/office_1.jpg)

目錄下有2個批次檔：
`!)inst.cmd` 是用於綠化安裝的，`-)unist.cmd` 是用於卸載的。
這裡我們只需要 `!)inst.cmd`, 把它改名為 install.cmd 。

我們先雙擊 install.cmd 運行它，觀察它的安裝行為：

![office](./starter_practice_2_office.assets/office_2.jpg)

它打開了一個新的主控台視窗，設定了視窗背景，視窗中有報錯資訊："系統找不到指定的檔案"，最後在桌面上只建立了word和excel的捷徑，沒有Powerpoint和Access的捷徑。

下面，我們就需要修改 install.cmd, 把這些問題都解決掉。

先重啟作業系統，這樣還原軟體就能把我們剛才安裝的痕跡都清除掉。


## 二、install.cmd 腳本修改


我們修改`install.cmd`安裝腳本，要實現如下目標：
1. 腳本執行過程中，與使用者無任何互動
2. 不要打開新的命令列視窗。如果當前就是在命令列視窗中運行的，那麼就直接輸出到當前視窗中。
3. 不要對現有的命令列視窗外觀做任何修改。
4. 解決掉報錯的問題
5. 補齊功能：把Office四件套的捷徑都在桌面上建立


因此，我們需要懂一些 Windows批次檔的命令，這樣才能對`install.cmd`的程式碼進行閱讀和修改。

具體如下：

1. 腳本執行過程中，與使用者無互動
   - 註解掉第17行

![office](./starter_practice_2_office.assets/office_3.jpg)

2. 不打開新的命令列視窗：
   - 刪除第一行後半部分的 `&title ★ office2010sp2 綠色精簡版 ★`
   - 註解掉第5、150行

![office](./starter_practice_2_office.assets/office_4.jpg)

![office](./starter_practice_2_office.assets/office_5.jpg)

3. 不修改命令列視窗的外觀：
   - 刪除第一行後半部分的 `&title ★ office2010sp2 綠色精簡版 ★`
   - 註解掉第2、8、36、37行

![office](./starter_practice_2_office.assets/office_6.jpg)

![office](./starter_practice_2_office.assets/office_7.jpg)

4. 解決掉報錯的問題
   - 是第54行報的錯，因為根本沒有 data\system 子目錄。把這行註解掉

![office](./starter_practice_2_office.assets/office_8.jpg)

5. 補齊功能：把Office四件套的捷徑都在桌面上建立
   - 第91、92行在桌面上建立了Word和Excel的捷徑，我們把這兩行複製一下，貼到後面，修改成如下：
```
mshta VBScript:Execute("Set a=CreateObject(""WScript.Shell""):Set b=a.CreateShortcut(a.SpecialFolders(""Desktop"") & ""\PowerPnt2010.lnk""):b.TargetPath=""%~dp0Office14\POWERPNT.exe"":b.WorkingDirectory=""%~dp0"":b.Arguments=""/q"":b.Save:close")&SET E=完成!
mshta VBScript:Execute("Set a=CreateObject(""WScript.Shell""):Set b=a.CreateShortcut(a.SpecialFolders(""Desktop"") & ""\Access2010.lnk""):b.TargetPath=""%~dp0Office14\MSACCESS.exe"":b.WorkingDirectory=""%~dp0"":b.Save:close")&SET E=完成!
```


儲存檔案。

現在我們右鍵點Windows開始按鈕，彈出選單中選擇 "執行"，輸入 cmd 回車，進入命令列介面，切換到 D:\Programs\Office2010目錄，執行 install.cmd :

![office](./starter_practice_2_office.assets/office_9.jpg)

可以看到，修改的目標都已經實現，桌面上Office 4件套的捷徑都成功建立。
至此， install.cmd 修改完畢。改好後的文件，放在[這裡](./starter_practice_2_office.assets/install.cmd)，供大家參考。


## 三、將Office 放入Starter中


我通常把 starter.exe 放到 D:\Programs\Starter\ 目錄下，我們在這個目錄下建立一個 `run.bat` 檔案，內容如下：

```bat
@echo off

call D:\Programs\Office2010\install.cmd
```

然後在 Starter 的主視窗中，點右鍵，選擇"選項"選單：

![starter](./starter_practice_2_office.assets/starter_1.jpg)

在執行的文字框中，輸入 run.bat ，並且確認 "隨系統啟動" 已經被勾選上，按確定按鈕。
這樣，Starter在隨Windows啟動過程中，就會自動執行 run.bat 檔案，完成Office 的自動注入過程。

另外，還可以給Starter 新建一個組,組名叫Office，把桌面上的四個捷徑都拖曳進去，完成後如下圖所示：

![starter](./starter_practice_2_office.assets/starter_2.jpg)

至此，每次我們開機進入Windows系統，Office軟體都自動就緒，我們雙擊Office檔案可以直接調起對應的Office軟體來開啟它，我們也可以透過點擊Starter中的Office程式圖示來運行它，非常便捷。


------
Starter 3.0 免費版發布： https://github.com/kinsight12/starter
