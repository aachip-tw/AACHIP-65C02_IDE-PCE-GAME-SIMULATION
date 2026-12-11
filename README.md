# AACHIP-65C02_IDE-PCE-GAME-SIMULATION
AACHIP 65C02_IDE PCE GAME SIMULATION
# AACHIP 65C02 / C6280 IDE

**V1.0 · AACHIP TECHNOLOGY CO LTD TAIWAN 合合科技有限公司 台灣**

官方網站：[www.aachip.com.tw](https://www.aachip.com.tw/)

最新軟體下載:https://github.com/aachip-tw/AACHIP-65C02_IDE-PCE-GAME-SIMULATION/releases/tag/V1.0

65C02_IDE 是 Windows 上的 C／組合語言整合開發環境，整合 65C02／C6280 程式開發、（PCE）軟體模擬、FPGA 除錯，以及音樂與圖像製作工具。可從編輯原始碼開始，編譯成 `.pce`，再使用軟體模擬器或相容 FPGA 硬體執行。

## 主要功能

- **C／ASM 開發**：可直接修改原始碼；編譯前先存檔，成功後產生與原始碼同名的 `.pce`。C 編譯亦產生 `.asm`。
- **CPU 除錯**：執行、暫停、重設、ASM 單步、C 單步，以及 W1／W2／W3 三個獨立硬體中斷點。
- **狀態檢視**：暫存器、MPR 記憶體映射、反組譯、程式記憶體與 8 KB WorkRAM。
- **PCE 軟體模擬**：在電腦上執行遊戲並輸出畫面及聲音，方便開發驗證。
- **FPGA 操作**：FTDI USB SPI 通訊、Quartus／JTAG SOF 下載，以及獨立 PCE ROM 上傳。
- **圖像工具**：地圖、Tile／Sprite、Metasprite 編輯器與 VRAM 場景檢視。
- **音樂工具**：HuC6280 六聲道 PSG、音效編輯器、MIDI Studio 與音訊轉換工具。
- **介面選項**：中文／英文及明亮／深色主題。

> 編輯器啟動時保持空白。軟體模擬與編譯可獨立使用；USB 硬體功能需要相容硬體、驅動程式及有效授權。

## 安裝與執行

### 安裝版

執行發行包中的 `AACHIP_65C02_IDE_V1.0_Setup.exe`，預設安裝位置為：

```text
C:\AACHIP\65C02_IDE
```

安裝程式建立開始功能表捷徑，可選擇桌面捷徑，並提供解除安裝功能。更新時會嘗試關閉舊版程式。安裝目錄需具備目前使用者的寫入權限。

### 單一執行檔

Windows x64 發行版提供單一 `65C02_IDE.exe`，包含 .NET 執行環境，不需要另外安裝 .NET。


## 快速開始

1. 開啟或建立 C／ASM 原始碼，選擇對應的編輯模式。
2. 按 **Ctrl+B** 編譯。程式先儲存原始碼；新檔案需先指定檔名及位置。
3. 編譯成功後取得同名 `.pce`；若失敗，依輸出視窗的錯誤訊息修正。
4. 使用 PCE 模擬器功能測試遊戲畫面與聲音；需要 CPU 除錯時，使用暫存器、反組譯及單步功能。
5. 使用 FPGA 時，先下載相容 SOF，再另行選擇並上傳要執行的 `.pce`。

內建 C 編譯器提供本專案支援的語法與目標功能，使用範例前請確認其相容性；不應假設所有桌面 C 程式或標準函式庫都能直接編譯。

## FPGA：SOF 與遊戲分開下載

SOF 是 FPGA 硬體邏輯，`.pce` 是遊戲程式，兩者分開選擇及下載：

1. 安裝 FTDI D2XX 驅動程式與 Quartus Programmer。
2. 連接相容 FPGA，選擇正確的 FTDI 通道及 JTAG 下載線。
3. 下載與板子 IO 配置、通訊協定相符的 SOF。
4. 選擇 `.pce` 並上傳；ROM 完成驗證及提交後，再啟動遊戲。

配套設計不將預設遊戲綁入 SOF；未完成 ROM 上傳前，FPGA CPU 保持重設。需使用本公司生產專用的JTAG FT2232H 配置使用 **A 通道作為 JTAG、B 通道作為 SPI**，實際仍以板子接線為準。

W1／W2／W3 可設定三個硬體中斷點。此功能需要配套 FPGA 邏輯支援，不能只靠更新 IDE 啟用。SOF 下載前會嘗試靜音，成功後配合音訊啟用／淡入流程降低突波；效果取決於使用的 SOF 與音訊硬體。

## 音樂與音效

音樂功能以 **C6280 六聲道 PSG** 為目標，可製作背景音樂及遊戲音效。MIDI Studio 亦支援透過相容 FPGA 音訊協定獨立播放，不需要先載入遊戲 ROM；FPGA 必須先下載支援音訊功能的 SOF。

錄音以實際發出的音符累計事件，可在播放位置或選取列插入音符，後續事件向後移動。預設播放一次，也可選擇循環。配套音訊協定包含 CRC、ACK 與 watchdog；即時波形及控制功能需配合相容韌體使用。

## 快捷鍵

| 按鍵 | 功能 |
| --- | --- |
| Ctrl+B | 依目前 C／ASM 模式編譯 |
| Ctrl+S | 儲存原始碼 |
| F5 | 執行目前 CPU 除錯目標 |
| F6 | 暫停 |
| F8 | 重設 |
| F9 | 切換中斷點 |
| F10 | ASM 單步 |
| F11 | C 單步 |
| Ctrl+M | 地圖編輯器 |
| Ctrl+T | Tile／Sprite 編輯器 |
| Ctrl+J | Metasprite 編輯器 |
| Ctrl+K | VRAM 場景檢視 |
| Ctrl+W | 音效編輯器 |
| Ctrl+Shift+M | MIDI Studio |
| Ctrl+N | 音訊轉換工具 |
| Ctrl+P | PCE 模擬器 |

F5 控制目前 CPU 除錯目標；遊戲的完整影音播放請使用 PCE 模擬器功能。


本機授權檔位置：
只有和硬體FPGA 開發板及本公司生產專用的JTAG 才需要授權 ,軟體免費使用可以搭配軟體SIMULATION 來玩遊戲
```text
C:\AACHIP\license\license.ini
```


配套 FPGA 專案 `pce_ep4ce40_jtag_debug`，以及遊戲範例 `galaga_pce`、`breakout_pce`、`rally_pce`，位於開發工作區的同層目錄，不一定隨本 IDE 專案提供。

## 常見問題

**SOF 下載成功，為什麼還沒有遊戲？**  
請另外選擇並上傳 `.pce`，完成後再啟動。

**找得到 FTDI，卻無法讀寫？**  
確認 D2XX 驅動、通道／序號、EEPROM 與本機金鑰檢查結果，以及裝置是否被其他程式占用。

**Quartus 出現 `Can't access JTAG chain`？**  
確認板子供電、JTAG 接線及下載線選擇，並排除其他程式占用。可列舉下載線不代表整個 JTAG 傳輸穩定；自訂 MPSSE 驅動亦需確認其時脈與板子相容。

**軟體模擬正常，FPGA 表現不同？**  
確認 IDE／SOF 協定版本、CPU 速度、硬體時序與音訊設定。軟體模擬結果不代表所有遊戲在 FPGA 上都具備相同相容性或效能。

## 發布與使用條款

本專案未指定開放原始碼授權。使用、散布及商業授權條件，請向 AACHIP 確認；第三方元件及遊戲素材另依其授權條款使用。

公開原始碼前，應將原生核心中的私人授權常數移至私人建置流程；請勿提交實際金鑰、`license.ini`、混淆對照表或私人偵錯產物。

Copyright © AACHIP TECHNOLOGY CO LTD TAIWAN 合合科技有限公司 台灣


商標聲明與免責條款：
Z80® 與 Zilog® 為 Zilog, Inc.（Littelfuse, Inc. 旗下公司）之註冊商標。
65C02™ 與 W65C02S® 為 The Western Design Center, Inc. (WDC) 之商標或註冊商標。

本整合開發環境（IDE）及相關工具為獨立開發之產品，與 Zilog, Inc.、Littelfuse, Inc. 或 The Western Design Center, Inc. 均無隸屬、授權或贊助關係。文中所提及之其他產品名稱與商標均分屬其各自所有者，僅用於說明硬體架構相容性之用途。
