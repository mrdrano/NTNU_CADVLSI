# NTNU CAD VLSI 課程實作成果（Lab 1 – Lab 4）

本專案整理了國立臺灣師範大學（NTNU）**CAD VLSI** 課程的 Lab 1 至 Lab 4 實作內容，涵蓋組合邏輯設計、循序暫存器串接、有限狀態機（FSM）與雙埠記憶體控制，以及基於細胞自動機（Cellular Automata）的 64-bit 亂數產生器與擲骰子電路（含 VHDL 與 Verilog 雙版本）。

---

## 開發與模擬環境

- **EDA 合成工具**：Altera Quartus II 9.0 SP2 Web Edition（Target Family: Stratix II）
- **模擬工具**：
  - Quartus II Vector Waveform Simulator（`.vwf`，用於 Lab 1 – Lab 3）
  - ModelSim-Altera（Testbench 模擬，用於 Lab 4）
- **硬體描述語言**：VHDL（Lab 1 – Lab 4）、Verilog HDL（Lab 4 對照版本）

---

## 專案目錄結構

```text
ntnu_CADVLSI/
├── Lab1/                     # 組合邏輯運算單元（Combinational ALU）
│   └── Lab1/                 # Quartus 專案與 VHDL 原始碼（Lab1_VHDL.vhd）
├── Lab2/                     # 循序暫存器串接 + Lab1 運算單元
│   └── Lab2_M11415040_蔡劭威/ # Quartus 專案與 VHDL 原始碼（VHDL_Lab2.vhd）
├── Lab3/                     # FSM 控制器與雙埠 RAM 系統
│   └── Lab3/                 # Quartus 專案與 VHDL 原始碼（HW3_top.vhd）
└── Lab4/                     # 64-bit CA 亂數產生器與擲骰子電路
    ├── Lab4/                 # VHDL 完整系統（HW4_top.vhd + tb_HW4_top.vhd）
    ├── Lab4_1/               # VHDL RNG_64 亂數輸出匯出測試（output_data.txt）
    ├── Lab4_verilog/         # Verilog 完整系統對照實作（HW4_top.v）
    └── Lab4_verilog1/        # Verilog RNG_64 亂數輸出匯出測試（output_data.txt）
```

> 各 `Lab1/`～`Lab4/` 資料夾中皆附有對應的實驗報告 PDF。

---

## 各 Lab 功能說明

### Lab 1：組合邏輯運算單元（`Lab1_VHDL.vhd`）
- **輸入**：`A`（17-bit ID 驗證碼）、`B`（4-bit）、`C`（4-bit）、`D`（2-bit 模式選擇）
- **輸出**：`Y`（4-bit）
- **功能**：當 `A` 符合預設 ID 常數時，依 `D` 執行對應運算（否則輸出 `"0000"`）：
  | `D` | 運算功能 |
  | :---: | :--- |
  | `"00"` | 取 `B`、`C` 無號數最小值（`min(B, C)`） |
  | `"01"` | 位元邏輯 AND（`B and C`） |
  | `"10"` | 4-bit 無號數加法（`B + C`） |
  | `"11"` | `B` 向左循環移位 1 bit（`B(2 downto 0) & B(3)`） |

### Lab 2：循序暫存器串接設計（`VHDL_Lab2.vhd`）
- 在 Lab 1 的組合邏輯前端加入由 `clk` 正緣觸發的輸入暫存器：
  - `Reg_1`、`Reg_2` 串接成兩級移位暫存器，分別保存當前與前一拍的 `D_in`
  - `Reg_3` 鎖存 17-bit `ID`
- 將三個暫存器輸出接至 `VHDL_Lab1` 模組計算最終結果 `Y`。

### Lab 3：FSM 控制器與雙埠記憶體（`HW3_top.vhd`）
- **`Controller_HW3.vhd`**：17 狀態有限狀態機（`IDLE`、`WSTATE1`–`WSTATE8`、`RSTATE1`–`RSTATE8`）。當 `ID` 驗證吻合時，依 `Write`（優先）或 `Read` 訊號依序產生 8 筆連續位址（`000`–`111`）與對應致能訊號。
- **`RAM_2port.vhd`**：8 × 8-bit 同步雙埠記憶體，於時脈正緣依 `W_En` / `R_En` 執行寫入與讀取。
- **`HW3_top.vhd`**：整合控制器與 RAM，並拉出 `R_Addr_dbg`、`W_Addr_dbg`、`W_En_dbg`、`R_En_dbg` 方便波形除錯。

### Lab 4：64-bit 細胞自動機亂數產生器與擲骰子電路（VHDL / Verilog）
- **`CA.vhd` / `CA.v`**：單一細胞自動機單元（4-input LUT + D Flip-Flop），`sel = 0` 時載入初始種子 `init`，`sel = 1` 時依規則更新狀態。
- **`RNG_64.vhd` / `RNG_64.v`**：串接 64 個 CA 單元（環狀鄰域偏移 `d = 0, -1, +2, +1`）構成 64-bit 偽亂數產生器。
- **`Modulo_Circuit.vhd` / `Modulo_Circuit.v`**：將 64-bit 亂數取 `mod 6`，輸出 3-bit 結果（`0`–`5`）。
- **`Die_Register.vhd` / `Die_Register.v`**：由 `en` 控制的 3-bit 輸出暫存器，鎖存擲骰結果 `tossing_results`。
- **`HW4_top.vhd` / `HW4_top.v`**：整合上述模組並輸出 debug 訊號（`rng_out_dbg`、`mod_result_dbg`）。

---

## 使用與模擬方式

### 1. 取得專案
```bash
git clone https://github.com/mrdrano/ntnu_CADVLSI.git
cd ntnu_CADVLSI
```

### 2. 在 Quartus II 開啟與編譯（Lab 1 – Lab 4）
1. 啟動 **Quartus II**，點選 `File -> Open Project...`。
2. 選擇對應的 `.qpf` 專案檔：
   - **Lab 1**：`Lab1/Lab1/Lab1.qpf`
   - **Lab 2**：`Lab2/Lab2_M11415040_蔡劭威/Lab1.qpf`
   - **Lab 3**：`Lab3/Lab3/Lab3.qpf`
   - **Lab 4（VHDL）**：`Lab4/Lab4/Lab4.qpf`（或 `Lab4/Lab4_1/Lab4_1.qpf`）
   - **Lab 4（Verilog）**：`Lab4/Lab4_verilog/Lab4_verilog.qpf`（或 `Lab4/Lab4_verilog1/Lab4_verilog1.qpf`）
3. 點選 `Processing -> Start Compilation` 進行合成與編譯。

> **路徑注意事項**：Quartus II 9.0 與 ModelSim 對含中文字元的路徑支援較弱。若開啟 `Lab2/Lab2_M11415040_蔡劭威/` 時發生編譯或模擬失敗，建議先將資料夾複製或重新命名為純英文路徑（例如 `Lab2/Lab2/`）後再開啟。

### 3. 波形模擬（Lab 1 – Lab 3：Quartus II Simulator）
1. 開啟專案後，載入對應的波形檔（`Lab1.vwf` 或 `Lab3.vwf`）。
2. 點選 `Processing -> Start Simulation` 檢視輸入激勵與輸出波形。

### 4. Testbench 模擬（Lab 4：ModelSim-Altera）

#### 方式 A：透過 Quartus NativeLink（最快速）
1. 在 Quartus II 開啟 `Lab4/Lab4/Lab4.qpf`（或 `Lab4_1.qpf`、`Lab4_verilog1.qpf`）並完成編譯。
2. 點選 `Tools -> Run Simulation Tool -> RTL Simulation`，系統會自動開啟 ModelSim 並執行已設定的 Testbench。

#### 方式 B：直接在 ModelSim 執行指令
- **VHDL 完整系統模擬**（切換至 `Lab4/Lab4/` 目錄）：
  ```tcl
  vlib work
  vcom CA.vhd RNG_64.vhd Modulo_Circuit.vhd Die_Register.vhd HW4_top.vhd tb_HW4_top.vhd
  vsim work.tb_HW4_top
  add wave *
  run 1000 ns
  ```
- **Verilog 64-bit RNG 亂數匯出測試**（切換至 `Lab4/Lab4_verilog1/` 目錄）：
  ```tcl
  vlib work
  vlog CA.v RNG_64.v tb_RNG_64.v
  vsim work.tb_RNG_64
  add wave *
  run 2200 ns
  ```
  執行 `tb_RNG_64` 後，會在模擬工作目錄下輸出 `output_data.txt`，記錄 64-bit 亂數序列。
