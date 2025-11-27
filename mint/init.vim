" Basic settings
let mapleader=" "
set number
set relativenumber
set tabstop=4
set shiftwidth=4
set expandtab
set termguicolors
set updatetime=300

" vim-plug plugin manager
call plug#begin('~/.local/share/nvim/plugged')
  " Git
  Plug 'tpope/vim-fugitive'
  Plug 'airblade/vim-gitgutter'
  
  " File tree
  Plug 'nvim-tree/nvim-tree.lua'
  Plug 'nvim-tree/nvim-web-devicons'
  
  " LSP and installer
  Plug 'neovim/nvim-lspconfig'
  Plug 'williamboman/mason.nvim'
  Plug 'williamboman/mason-lspconfig.nvim'
  
  " Autocomplete
  Plug 'hrsh7th/nvim-cmp'
  Plug 'hrsh7th/cmp-nvim-lsp'
  Plug 'hrsh7th/cmp-buffer'
  Plug 'hrsh7th/cmp-path'
  Plug 'L3MON4D3/LuaSnip'
  Plug 'saadparwaiz1/cmp_luasnip'
  Plug 'rafamadriz/friendly-snippets'
  
  " Treesitter
  Plug 'nvim-treesitter/nvim-treesitter', {'do': ':TSUpdate'}
  
  " Optional UI
  Plug 'nvim-lualine/lualine.nvim'
  Plug 'ellisonleao/gruvbox.nvim'
call plug#end()

" nvim-tree configuration
lua << EOF
require("nvim-tree").setup({
  view = { width = 30 },
  filters = { dotfiles = false },
  git = { enable = true },
})
EOF

" nvim-tree keymap
nnoremap <leader>e :NvimTreeToggle<CR>

" Mason + LSP configuration for Go
lua << EOF
require("mason").setup()
require("mason-lspconfig").setup({
  ensure_installed = { "gopls" },
  automatic_installation = true
})

local capabilities = require("cmp_nvim_lsp").default_capabilities()

-- Using new vim.lsp.config API (Neovim 0.11+)
if vim.lsp.config then
  vim.lsp.config.gopls = {
    cmd = { "gopls" },
    filetypes = { "go", "gomod", "gowork", "gotmpl" },
    root_markers = { "go.work", "go.mod", ".git" },
    capabilities = capabilities,
    settings = {
      gopls = {
        gofumpt = true,
        usePlaceholders = true,
        staticcheck = true,
      }
    }
  }
  vim.lsp.enable("gopls")
else
  -- Fallback to old API for older Neovim versions
  require("lspconfig").gopls.setup({
    capabilities = capabilities,
    settings = {
      gopls = {
        gofumpt = true,
        usePlaceholders = true,
        staticcheck = true,
      }
    }
  })
end
EOF

" Treesitter configuration
lua << EOF
require("nvim-treesitter.configs").setup({
  ensure_installed = { "go", "lua", "bash", "json", "yaml", "markdown" },
  highlight = { enable = true },
  indent = { enable = true },
})
EOF

" nvim-cmp autocomplete configuration
lua << EOF
local cmp = require("cmp")
local luasnip = require("luasnip")
require("luasnip.loaders.from_vscode").lazy_load()

cmp.setup({
  snippet = {
    expand = function(args)
      luasnip.lsp_expand(args.body)
    end
  },
  mapping = cmp.mapping.preset.insert({
    ["<C-b>"] = cmp.mapping.scroll_docs(-4),
    ["<C-f>"] = cmp.mapping.scroll_docs(4),
    ["<C-Space>"] = cmp.mapping.complete(),
    ["<C-e>"] = cmp.mapping.abort(),
    ["<CR>"] = cmp.mapping.confirm({ select = true }),
    ["<Tab>"] = function(fallback)
      if cmp.visible() then
        cmp.select_next_item()
      elseif luasnip.expand_or_jumpable() then
        luasnip.expand_or_jump()
      else
        fallback()
      end
    end,
    ["<S-Tab>"] = function(fallback)
      if cmp.visible() then
        cmp.select_prev_item()
      elseif luasnip.jumpable(-1) then
        luasnip.jump(-1)
      else
        fallback()
      end
    end,
  }),
  sources = cmp.config.sources({
    { name = "nvim_lsp" },
    { name = "luasnip" },
  }, {
    { name = "buffer" },
    { name = "path" },
  })
})
EOF

" ========== 快捷鍵設定 ==========

" === 基礎操作 ===
" 快速儲存
nnoremap <leader>w :w<CR>
" 快速退出
nnoremap <leader>q :q<CR>
" 強制退出
nnoremap <leader>Q :q!<CR>
" 儲存並退出
nnoremap <leader>x :wq<CR>

" === 視窗導航 ===
" 使用 Ctrl+h/j/k/l 在視窗間移動
nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l
" 分割視窗
nnoremap <leader>sv :vsplit<CR>
nnoremap <leader>sh :split<CR>
" 關閉其他視窗
nnoremap <leader>so :only<CR>

" === 緩衝區導航 ===
" 下一個/上一個緩衝區
nnoremap <leader>bn :bnext<CR>
nnoremap <leader>bp :bprevious<CR>
" 關閉緩衝區
nnoremap <leader>bd :bdelete<CR>
" 列出緩衝區
nnoremap <leader>bl :buffers<CR>

" === LSP 快捷鍵 ===
" 跳轉到定義
nnoremap gd :lua vim.lsp.buf.definition()<CR>
" 查找引用
nnoremap gr :lua vim.lsp.buf.references()<CR>
" 查看型別定義
nnoremap gt :lua vim.lsp.buf.type_definition()<CR>
" 查看實作
nnoremap gi :lua vim.lsp.buf.implementation()<CR>
" 顯示懸浮文件
nnoremap K :lua vim.lsp.buf.hover()<CR>
" 顯示函式簽名
nnoremap <C-k> :lua vim.lsp.buf.signature_help()<CR>
" 重新命名
nnoremap <leader>rn :lua vim.lsp.buf.rename()<CR>
" 程式碼操作
nnoremap <leader>ca :lua vim.lsp.buf.code_action()<CR>
" 格式化程式碼
nnoremap <leader>f :lua vim.lsp.buf.format({ async = true })<CR>
vnoremap <leader>f :lua vim.lsp.buf.format({ async = true })<CR>

" === 診斷（錯誤/警告）導航 ===
" 下一個診斷
nnoremap ]d :lua vim.diagnostic.goto_next()<CR>
" 上一個診斷
nnoremap [d :lua vim.diagnostic.goto_prev()<CR>
" 顯示診斷訊息
nnoremap <leader>d :lua vim.diagnostic.open_float()<CR>
" 診斷列表
nnoremap <leader>dl :lua vim.diagnostic.setloclist()<CR>

" === Go 專用快捷鍵 ===
" 執行當前檔案
nnoremap <leader>gr :!go run %<CR>
" 執行當前套件的測試
nnoremap <leader>gt :!go test<CR>
" 執行當前套件的測試（詳細模式）
nnoremap <leader>gtv :!go test -v<CR>
" 執行特定測試函式（需手動輸入函式名）
nnoremap <leader>gtf :!go test -v -run
" 建置當前套件
nnoremap <leader>gb :!go build<CR>
" 安裝當前套件
nnoremap <leader>gi :!go install<CR>
" 整理 imports
nnoremap <leader>gim :lua vim.lsp.buf.code_action({context = {only = {"source.organizeImports"}}, apply = true})<CR>
" 顯示 Go 文件
nnoremap <leader>gd :!go doc
" 執行 go mod tidy
nnoremap <leader>gmt :!go mod tidy<CR>

" === Git 快捷鍵 ===
" Git 狀態
nnoremap <leader>gs :Git<CR>
" Git commit
nnoremap <leader>gc :Git commit<CR>
" Git push
nnoremap <leader>gp :Git push<CR>
" Git pull
nnoremap <leader>gpl :Git pull<CR>
" Git diff
nnoremap <leader>gdf :Git diff<CR>
" Git blame
nnoremap <leader>gb :Git blame<CR>
" 下一個 Git hunk
nnoremap ]h :GitGutterNextHunk<CR>
" 上一個 Git hunk
nnoremap [h :GitGutterPrevHunk<CR>
" 預覽 Git hunk
nnoremap <leader>hp :GitGutterPreviewHunk<CR>
" 撤銷 Git hunk
nnoremap <leader>hu :GitGutterUndoHunk<CR>

" === 搜尋功能 ===
" 清除搜尋高亮
nnoremap <leader>nh :nohlsearch<CR>
" 搜尋當前字詞
nnoremap <leader>* :grep! "\b<C-R><C-W>\b"<CR>:cw<CR>

" === 終端機 ===
" 開啟終端機（水平分割）
nnoremap <leader>th :split<CR>:terminal<CR>
" 開啟終端機（垂直分割）
nnoremap <leader>tv :vsplit<CR>:terminal<CR>
" 終端機模式下按 ESC 回到正常模式
tnoremap <Esc> <C-\><C-n>
" 終端機模式下的視窗導航
tnoremap <C-h> <C-\><C-n><C-w>h
tnoremap <C-j> <C-\><C-n><C-w>j
tnoremap <C-k> <C-\><C-n><C-w>k
tnoremap <C-l> <C-\><C-n><C-w>l

" === 其他實用快捷鍵 ===
" 全選
nnoremap <leader>a ggVG
" 複製到系統剪貼簿
vnoremap <leader>y "+y
" 從系統剪貼簿貼上
nnoremap <leader>p "+p
vnoremap <leader>p "+p
" 移動選取的行（上下）
vnoremap J :m '>+1<CR>gv=gv
vnoremap K :m '<-2<CR>gv=gv
" 保持視覺模式下的縮排
vnoremap < <gv
vnoremap > >gv

" UI configuration
lua << EOF
require("lualine").setup()
vim.cmd("colorscheme gruvbox")
EOF
