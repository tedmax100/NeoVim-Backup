# Neovim 配置說明

這是一個針對 Go 開發優化的 Neovim 配置檔案，包含了現代化的 LSP、自動補全、檔案樹等功能。

## 功能特性

- **LSP 支援**: 使用 Mason 和 nvim-lspconfig 提供 Go 語言智慧提示
- **自動補全**: 基於 nvim-cmp 的強大自動補全系統
- **檔案樹**: nvim-tree 提供直觀的檔案瀏覽器
- **語法高亮**: Treesitter 提供更精確的語法高亮
- **Git 整合**: vim-fugitive 和 vim-gitgutter 提供 Git 操作支援
- **美觀介面**: Gruvbox 主題 + Lualine 狀態列

## 安裝步驟

### 1. 安裝 Neovim (Linux Mint + Zsh)

```bash
# 下載最新版 Neovim
curl -LO https://github.com/neovim/neovim/releases/latest/download/nvim-linux-x86_64.tar.gz

# 刪除舊版本（如果存在）
sudo rm -rf /opt/nvim-linux-x86_64

# 解壓到 /opt 目錄
sudo tar -C /opt -xzf nvim-linux-x86_64.tar.gz

# 建立軟連結到系統路徑
sudo ln -sf /opt/nvim-linux-x86_64/bin/nvim /usr/local/bin/nvim

# 清理下載的壓縮檔（可選）
rm nvim-linux-x86_64.tar.gz
```

驗證安裝：
```bash
nvim --version
```

### 2. 安裝相依套件

```bash
# 安裝必要的工具
sudo apt update
sudo apt install -y git curl nodejs npm ripgrep fd-find

# Go 開發需要安裝 Go（如果尚未安裝）
# 訪問 https://go.dev/dl/ 下載最新版本
```

### 3. 安裝配置檔案

```bash
# 建立 Neovim 配置目錄
mkdir -p ~/.config/nvim

# 複製或連結 init.vim 到配置目錄
# 方式一：直接複製
cp init.vim ~/.config/nvim/init.vim

# 方式二：建立軟連結（推薦，方便管理）
ln -sf $(pwd)/init.vim ~/.config/nvim/init.vim
```

### 4. 安裝 vim-plug 外掛管理器

```bash
sh -c 'curl -fLo "${XDG_DATA_HOME:-$HOME/.local/share}"/nvim/site/autoload/plug.vim --create-dirs \
       https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim'
```

### 5. 安裝外掛

首次開啟 Neovim 會有一些錯誤提示，這是正常的，因為外掛還未安裝。

```bash
# 開啟 Neovim
nvim

# 在 Neovim 中執行以下指令安裝外掛
:PlugInstall

# 等待所有外掛安裝完成後，重啟 Neovim
:qa

# 再次開啟 Neovim，配置應該正常運作了
nvim
```

### 6. 安裝 LSP 伺服器（gopls）

首次開啟 Go 檔案時，Mason 會自動安裝 gopls，或者你可以手動安裝：

```bash
# 在 Neovim 中執行
:Mason

# 在 Mason 介面中找到 gopls 並按 'i' 安裝
# 或者直接執行
:MasonInstall gopls
```

## 配置說明

### 基礎設定

```vim
let mapleader=" "        " 設定 Leader 鍵為空格
set number               " 顯示行號
set relativenumber       " 顯示相對行號
set tabstop=4           " Tab 寬度為 4
set shiftwidth=4        " 縮排寬度為 4
set expandtab           " 使用空格代替 Tab
set termguicolors       " 啟用真彩色
set updatetime=300      " 更新時間 300ms
```

### 外掛列表

#### Git 相關
- **vim-fugitive**: Git 指令整合
- **vim-gitgutter**: 顯示 Git 差異標記

#### 檔案管理
- **nvim-tree**: 檔案樹瀏覽器
- **nvim-web-devicons**: 檔案圖示支援

#### LSP 和補全
- **nvim-lspconfig**: LSP 客戶端配置
- **mason.nvim**: LSP 伺服器管理器
- **mason-lspconfig.nvim**: Mason 和 lspconfig 橋接
- **nvim-cmp**: 自動補全引擎
- **cmp-nvim-lsp**: LSP 補全來源
- **cmp-buffer**: 緩衝區補全來源
- **cmp-path**: 路徑補全來源
- **LuaSnip**: 程式碼片段引擎
- **cmp_luasnip**: LuaSnip 補全來源
- **friendly-snippets**: 預定義程式碼片段集合

#### 語法和高亮
- **nvim-treesitter**: 語法解析和高亮

#### UI 美化
- **lualine.nvim**: 狀態列
- **gruvbox.nvim**: Gruvbox 主題

## 快捷鍵說明

**注意**: `<Leader>` 鍵設定為 `Space`（空格鍵）

### 基礎操作
| 快捷鍵 | 功能 |
|--------|------|
| `<Leader>w` | 快速儲存檔案 |
| `<Leader>q` | 快速退出 |
| `<Leader>Q` | 強制退出（不儲存） |
| `<Leader>x` | 儲存並退出 |
| `<Leader>e` | 切換檔案樹 |

### 視窗管理
| 快捷鍵 | 功能 |
|--------|------|
| `Ctrl+h` | 移到左邊視窗 |
| `Ctrl+j` | 移到下方視窗 |
| `Ctrl+k` | 移到上方視窗 |
| `Ctrl+l` | 移到右邊視窗 |
| `<Leader>sv` | 垂直分割視窗 |
| `<Leader>sh` | 水平分割視窗 |
| `<Leader>so` | 關閉其他視窗 |

### 緩衝區導航
| 快捷鍵 | 功能 |
|--------|------|
| `<Leader>bn` | 下一個緩衝區 |
| `<Leader>bp` | 上一個緩衝區 |
| `<Leader>bd` | 關閉當前緩衝區 |
| `<Leader>bl` | 列出所有緩衝區 |

### LSP 程式碼導航
| 快捷鍵 | 功能 |
|--------|------|
| `gd` | 跳轉到定義 |
| `gr` | 查找所有引用 |
| `gt` | 查看型別定義 |
| `gi` | 查看介面實作 |
| `K` | 顯示懸浮文件（游標下的符號） |
| `Ctrl+k` | 顯示函式簽名提示 |
| `<Leader>rn` | 重新命名符號 |
| `<Leader>ca` | 程式碼操作選單 |
| `<Leader>f` | 格式化程式碼 |

### 診斷（錯誤/警告）
| 快捷鍵 | 功能 |
|--------|------|
| `]d` | 跳到下一個診斷 |
| `[d` | 跳到上一個診斷 |
| `<Leader>d` | 顯示診斷詳細訊息 |
| `<Leader>dl` | 開啟診斷列表 |

### Go 專用功能
| 快捷鍵 | 功能 | 範例 |
|--------|------|------|
| `<Leader>gr` | 執行當前 Go 檔案 | `go run main.go` |
| `<Leader>gt` | 執行測試 | `go test` |
| `<Leader>gtv` | 執行測試（詳細模式） | `go test -v` |
| `<Leader>gtf` | 執行特定測試函式 | 輸入函式名如 `TestMyFunc` |
| `<Leader>gb` | 建置當前套件 | `go build` |
| `<Leader>gi` | 安裝當前套件 | `go install` |
| `<Leader>gim` | 自動整理 imports | 新增/刪除未使用的 import |
| `<Leader>gd` | 查看 Go 文件 | 需輸入套件名 |
| `<Leader>gmt` | 執行 go mod tidy | 整理 go.mod 依賴 |

### Git 操作
| 快捷鍵 | 功能 |
|--------|------|
| `<Leader>gs` | Git 狀態 |
| `<Leader>gc` | Git commit |
| `<Leader>gp` | Git push |
| `<Leader>gpl` | Git pull |
| `<Leader>gdf` | Git diff |
| `<Leader>gb` | Git blame（查看誰改的） |
| `]h` | 下一個 Git 變更區塊 |
| `[h` | 上一個 Git 變更區塊 |
| `<Leader>hp` | 預覽 Git 變更 |
| `<Leader>hu` | 撤銷 Git 變更 |

### 搜尋功能
| 快捷鍵 | 功能 |
|--------|------|
| `<Leader>nh` | 清除搜尋高亮 |
| `<Leader>*` | 搜尋游標下的字詞 |

### 終端機
| 快捷鍵 | 功能 |
|--------|------|
| `<Leader>th` | 開啟終端機（水平分割） |
| `<Leader>tv` | 開啟終端機（垂直分割） |
| `Esc`（終端機模式） | 回到正常模式 |
| `Ctrl+h/j/k/l`（終端機模式） | 在視窗間移動 |

### 編輯增強
| 快捷鍵 | 功能 |
|--------|------|
| `<Leader>a` | 全選 |
| `<Leader>y`（視覺模式） | 複製到系統剪貼簿 |
| `<Leader>p` | 從系統剪貼簿貼上 |
| `J`（視覺模式） | 向下移動選取的行 |
| `K`（視覺模式） | 向上移動選取的行 |
| `<`（視覺模式） | 向左縮排並保持選取 |
| `>`（視覺模式） | 向右縮排並保持選取 |

### 自動補全
| 快捷鍵 | 功能 |
|--------|------|
| `Ctrl+Space` | 觸發補全 |
| `Enter` | 確認選擇 |
| `Tab` | 下一個補全項 / 展開程式碼片段 |
| `Shift+Tab` | 上一個補全項 |
| `Ctrl+b` | 向上捲動補全文件 |
| `Ctrl+f` | 向下捲動補全文件 |
| `Ctrl+e` | 取消補全 |

## Go 開發工作流程範例

### 範例 1: 建立新的 Go 專案
```vim
" 1. 開啟檔案樹
Space + e

" 2. 在檔案樹中建立新檔案 main.go
按 'a' 然後輸入檔名

" 3. 開始編寫程式碼，自動補全會自動觸發
" 或按 Ctrl+Space 手動觸發

" 4. 儲存檔案
Space + w

" 5. 執行程式
Space + gr
```

### 範例 2: 撰寫和測試
```vim
" 1. 開啟測試檔案和主檔案
Space + sv          " 垂直分割視窗
Ctrl+h/l            " 在視窗間切換

" 2. 編寫測試後執行
Space + gt          " 執行測試
Space + gtv         " 執行測試（詳細輸出）

" 3. 如果測試失敗，查看錯誤
]d                  " 跳到下一個錯誤
Space + d           " 查看錯誤詳情

" 4. 修正後重新測試
Space + w           " 儲存
Space + gt          " 再次測試
```

### 範例 3: 重構程式碼
```vim
" 1. 跳轉到函式定義
將游標放在函式呼叫上，按 gd

" 2. 查看所有使用該函式的地方
gr                  " 查看引用列表

" 3. 重新命名函式
Space + rn          " 輸入新名稱，所有引用都會更新

" 4. 整理 imports
Space + gim         " 自動新增/移除 import

" 5. 格式化程式碼
Space + f
```

### 範例 4: 除錯工作流程
```vim
" 1. 開啟終端機在下方
Space + th

" 2. 在終端機執行程式觀察輸出
go run main.go

" 3. 發現問題後，按 ESC 回到編輯模式
Esc

" 4. 查看函式文件
將游標放在函式上，按 K

" 5. 查看函式簽名
Ctrl+k

" 6. 跳到實作
gi
```

### 範例 5: Git 工作流程
```vim
" 1. 修改程式碼後查看變更
Space + gdf

" 2. 查看各行的修改記錄
Space + gb          " Git blame

" 3. 在變更區塊間跳躍
]h 和 [h           " 下一個/上一個變更

" 4. 預覽變更
Space + hp

" 5. 提交變更
Space + gs          " 查看狀態
Space + gc          " 提交
Space + gp          " 推送
```

## 使用技巧

### 檔案樹操作（nvim-tree）
開啟檔案樹後（`<Leader>e`）：
- `Enter`: 開啟檔案或目錄
- `a`: 建立新檔案
- `d`: 刪除檔案
- `r`: 重新命名檔案
- `x`: 剪下檔案
- `c`: 複製檔案
- `p`: 貼上檔案
- `?`: 顯示說明

### Mason 管理 LSP
在 Neovim 中執行：
```vim
:Mason          " 開啟 Mason UI
:MasonInstall <server>   " 安裝 LSP 伺服器
:MasonUninstall <server> " 解除安裝 LSP 伺服器
```

### Treesitter 管理
```vim
:TSInstall <language>    " 安裝語言解析器
:TSUpdate               " 更新所有解析器
```

## 故障排查

### 外掛安裝失敗
如果外掛安裝失敗，嘗試：
```bash
# 刪除外掛目錄重新安裝
rm -rf ~/.local/share/nvim/plugged
nvim +PlugInstall +qa
```

### LSP 無法運作
1. 確認 Go 已安裝：`go version`
2. 手動安裝 gopls：`:MasonInstall gopls`
3. 檢查 LSP 狀態：`:LspInfo`

### 圖示顯示為方塊
需要安裝 Nerd Font 字型：
```bash
# 下載並安裝 Nerd Font
mkdir -p ~/.local/share/fonts
cd ~/.local/share/fonts
wget https://github.com/ryanoasis/nerd-fonts/releases/download/v3.1.1/FiraCode.zip
unzip FiraCode.zip
fc-cache -fv
```

然後在終端機設定中將字型改為 "FiraCode Nerd Font"。

## 自訂配置

如果你需要修改配置，可以編輯 `~/.config/nvim/init.vim`：

```bash
nvim ~/.config/nvim/init.vim
```

修改後重啟 Neovim 或執行 `:source ~/.config/nvim/init.vim` 使配置生效。

## 新增其他語言支援

要新增其他語言的 LSP 支援，修改 Mason 配置中的 `ensure_installed`：

```lua
require("mason-lspconfig").setup({
  ensure_installed = { "gopls", "pyright", "tsserver" },  -- 新增更多 LSP
  automatic_installation = true
})
```

並新增相應的 LSP 配置。

## 更新 Neovim

```bash
# 重複安裝步驟即可
curl -LO https://github.com/neovim/neovim/releases/latest/download/nvim-linux-x86_64.tar.gz
sudo rm -rf /opt/nvim-linux-x86_64
sudo tar -C /opt -xzf nvim-linux-x86_64.tar.gz
rm nvim-linux-x86_64.tar.gz

# 檢查版本
nvim --version
```

## 解除安裝

```bash
# 刪除配置檔案
rm -rf ~/.config/nvim
rm -rf ~/.local/share/nvim

# 刪除 Neovim
sudo rm /usr/local/bin/nvim
sudo rm -rf /opt/nvim-linux-x86_64
```

## 授權條款

本配置檔案可自由使用和修改。

## 參考資源

- [Neovim 官方文件](https://neovim.io/doc/)
- [vim-plug](https://github.com/junegunn/vim-plug)
- [Mason.nvim](https://github.com/williamboman/mason.nvim)
- [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig)
- [nvim-cmp](https://github.com/hrsh7th/nvim-cmp)
