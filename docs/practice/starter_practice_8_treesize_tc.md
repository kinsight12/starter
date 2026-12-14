# Starter 實戰(8)：磁盤空間分析利器TreeSizeFree

是不是經常遇到這樣的情況：Windows 提示磁盤空間不足，C/D/E盤變紅告警，打開資源管理器，卻看不到文件夾真實佔用大小，不知道幾十 G 空間到底被什麼吃掉了。如果你想理性、精準地找回硬盤空間，來自 JAM Software 的 TreeSize Free，就是一款久經口碑驗證的免費磁盤空間分析工具

它最核心的能力，就是把磁盤空間佔用一層一層拆解清楚。選中分區或者單個文件夾開始掃描，以樹狀列表展示每一級目錄，自動統計包含子文件夾在內的總佔用，一路向下穿透，直達單個文件。掃描過程中就可以實時看到結果，不用等全盤跑完再分析；搭配 Treemap 樹狀熱力圖，大塊色塊對應超大文件和文件夾，一眼鎖定 “空間小偷”，隱藏緩存、舊備份、過期錄屏、閒置安裝包全都無處躲藏


本文介紹如何把 `TreeSizeFree`，放入`Starter`中進行管理。


## 一、安裝 `TreeSizeFree`

TreeSizeFree的官網下載地址： https://www.jam-software.com/treesize ，最新版本是4.8.1.160。
但是，版本4.8的體積太大了，安裝後有80多MB！

因此，我們從網上下載 4.4版本，文件名為 TreeSizeFree v4.4.2.514-Portable.zip，這是便攜版，大小為8MB。

打開這個壓縮包文件：

![TreeSize](./starter_practice_8_treesize.assets/treesize_1.jpg)

點工具條中的"解壓到"：

![TreeSize](./starter_practice_8_treesize.assets/treesize_2.jpg)

目的地路徑，填寫 `D:\Programs\TreeSizeFree` ,然後按 "確定" 按鈕。

![TreeSize](./starter_practice_8_treesize.assets/treesize_3.jpg)

雙擊 `TreeSizeFree.exe` 運行它：

![TreeSize](./starter_practice_8_treesize.assets/treesize_4.jpg)

默認界面是英文，但其實它支持多語言界面。點 `Options`,再點 `Language`，彈出語言列表：

![TreeSize](./starter_practice_8_treesize.assets/treesize_5.jpg)

我們選擇 "中文(簡體)"，界面進行了切換：

![TreeSize](./starter_practice_8_treesize.assets/treesize_6.jpg)

點 "文件"，彈出菜單中選擇 "選擇要掃描的目錄"：

![TreeSize](./starter_practice_8_treesize.assets/treesize_7.jpg)

彈出選擇對話框，可以選擇磁盤分區，也可以選擇某個目錄：

![TreeSize](./starter_practice_8_treesize.assets/treesize_8.jpg)

咱們選擇C盤，然後TreeSizeFree會快速展示出C盤下各個目錄及文件的佔用空間大小：

![TreeSize](./starter_practice_8_treesize.assets/treesize_9.jpg)

可以逐級展開目錄，查看每一層的子目錄和文件的佔用空間大小：

![TreeSize](./starter_practice_8_treesize.assets/treesize_10.jpg)

非常直觀，使用起來非常方便。


## 二、用Starter管理TreeSizeFree

要想運行TreeSize，還得打開Windows資源管理器，切換到D盤，進入Programs目錄，再進入TreeSizeFree目錄，然後運行 TreeSizeFree.exe。這個過程太繁瑣了！

我們把TreeSizeFree 放進Starter裡，實現一鍵啟動。具體如下：

直接把 TreeSizeFree.exe 拖拽進Starter的程序列表中即可：

![TreeSize](./starter_practice_8_treesize.assets/starter_treesize_1.gif)

此後，就能在Starter中點擊TreeSizeFree的圖標，實現一鍵啟動了,非常方便！大家去試試吧。


------
Starter V3.0 免費版發佈： https://github.com/kinsight12/starter

