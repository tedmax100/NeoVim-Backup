# Neovim Go 開發快捷鍵速查表

> **Leader 鍵**: `Space`（空格鍵）

## 🔥 最常用快捷鍵

| 快捷鍵 | 功能 | 使用情境 |
|--------|------|----------|
| `Space + e` | 切換檔案樹 | 瀏覽專案檔案 |
| `Space + w` | 儲存 | 儲存當前檔案 |
| `Space + f` | 格式化 | 格式化程式碼 |
| `gd` | 跳到定義 | 查看函式實作 |
| `gr` | 查找引用 | 看哪裡用了這個函式 |
| `K` | 查看文件 | 顯示函式說明 |
| `Space + rn` | 重新命名 | 重構變數/函式名稱 |
| `]d` / `[d` | 下/上一個錯誤 | 快速定位問題 |
| `Space + gr` | 執行 Go 程式 | 測試程式執行 |
| `Space + gt` | 執行測試 | 跑單元測試 |

---

## 📁 檔案與視窗管理

### 檔案樹（nvim-tree）
```
Space + e       切換檔案樹
a              建立新檔案
d              刪除檔案
r              重新命名
x              剪下
c              複製
p              貼上
?              顯示說明
```

### 視窗操作
```
Ctrl + h/j/k/l  移動到左/下/上/右視窗
Space + sv      垂直分割
Space + sh      水平分割
Space + so      關閉其他視窗
```

### 緩衝區
```
Space + bn      下一個檔案
Space + bp      上一個檔案
Space + bd      關閉檔案
Space + bl      列出所有開啟的檔案
```

---

## 💻 程式碼編輯

### LSP 導航
```
gd             跳到定義
gr             查找所有引用
gt             查看型別定義
gi             查看介面實作
K              顯示文件
Ctrl + k       顯示函式簽名
```

### LSP 操作
```
Space + rn     重新命名
Space + ca     程式碼操作選單
Space + f      格式化程式碼
Space + gim    整理 imports
```

### 錯誤診斷
```
]d             下一個錯誤/警告
[d             上一個錯誤/警告
Space + d      顯示錯誤詳情
Space + dl     開啟錯誤列表
```

---

## 🐹 Go 專用功能

### 執行與測試
```
Space + gr      執行當前檔案         go run main.go
Space + gt      執行測試             go test
Space + gtv     執行測試(詳細)       go test -v
Space + gtf     執行特定測試         go test -v -run <函式名>
Space + gb      建置                go build
Space + gi      安裝                go install
```

### Go 工具
```
Space + gim     整理 imports
Space + gd      查看文件            go doc <套件>
Space + gmt     整理依賴            go mod tidy
```

---

## 🔍 自動補全

```
Ctrl + Space    觸發補全
Enter          確認選擇
Tab            下一個選項 / 展開程式碼片段
Shift + Tab    上一個選項
Ctrl + b/f     捲動補全文件
Ctrl + e       取消補全
```

---

## 📝 編輯增強

### 選取與移動
```
Space + a       全選
J (視覺模式)    向下移動選取行
K (視覺模式)    向上移動選取行
< (視覺模式)    向左縮排並保持選取
> (視覺模式)    向右縮排並保持選取
```

### 剪貼簿
```
Space + y (視覺模式)    複製到系統剪貼簿
Space + p               從系統剪貼簿貼上
```

---

## 🔧 Git 操作

### 基本 Git
```
Space + gs      Git 狀態
Space + gc      Git commit
Space + gp      Git push
Space + gpl     Git pull
Space + gdf     Git diff
Space + gb      Git blame
```

### Git Hunk 導航
```
]h             下一個變更區塊
[h             上一個變更區塊
Space + hp     預覽變更
Space + hu     撤銷變更
```

---

## 🖥️ 終端機

```
Space + th     開啟終端機（水平）
Space + tv     開啟終端機（垂直）
Esc            終端機模式 → 正常模式
Ctrl + h/j/k/l 終端機內切換視窗
```

---

## 🔍 搜尋

```
Space + nh     清除搜尋高亮
Space + *      搜尋游標下的字詞
/              向下搜尋
?              向上搜尋
n              下一個搜尋結果
N              上一個搜尋結果
```

---

## 🚀 快速工作流程

### 新專案開發
```
1. Space + e          # 開啟檔案樹
2. a                  # 建立新檔案
3. Space + w          # 儲存
4. Space + gr         # 執行
```

### 測試驅動開發
```
1. Space + sv         # 垂直分割視窗
2. Ctrl + h/l         # 切換檔案/測試
3. Space + w          # 儲存
4. Space + gt         # 執行測試
5. ]d                 # 跳到錯誤
6. Space + d          # 查看錯誤詳情
```

### 程式碼重構
```
1. gd                 # 跳到定義
2. gr                 # 查看引用
3. Space + rn         # 重新命名
4. Space + gim        # 整理 imports
5. Space + f          # 格式化
```

### Git 提交流程
```
1. Space + gdf        # 查看變更
2. ]h / [h           # 瀏覽變更
3. Space + gs         # Git 狀態
4. Space + gc         # 提交
5. Space + gp         # 推送
```

---

## 💡 進階技巧

### 快速儲存並執行
```bash
# 組合快捷鍵
Space + w             # 先儲存
Space + gr            # 再執行
```

### 並排查看定義
```bash
Space + sv            # 垂直分割
gd                    # 在新視窗開啟定義
Ctrl + h/l            # 來回切換
```

### 快速測試單一函式
```bash
Space + gtf TestMyFunction<Enter>
# 只測試 TestMyFunction
```

### 整合終端機工作流程
```bash
Space + th            # 開啟終端機
# 在終端機執行 go run main.go
Esc                   # 回到編輯
# 修改程式碼
Space + w             # 儲存
Ctrl + j              # 回到終端機
# 按上箭頭 + Enter 重新執行
```

---

## 📌 記憶技巧

- `g` 開頭通常是「go to」（跳轉）：`gd`（定義）、`gr`（引用）、`gt`（型別）
- `]` 和 `[` 用於導航：`]d`（下個錯誤）、`]h`（下個變更）
- `Space + g` 開頭是 Go 或 Git 相關
- `Space + 字母` 大多是常用操作：`w`（寫入）、`q`（退出）、`f`（格式化）

---

**提示**: 將此檔案列印出來或設為桌面背景，幫助記憶！
