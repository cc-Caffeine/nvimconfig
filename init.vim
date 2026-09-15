call plug#begin()

Plug 'tpope/vim-surround'
Plug 'tpope/vim-repeat'
Plug 'tpope/vim-commentary'
Plug 'Raimondi/delimitMate'
Plug 'windwp/nvim-autopairs'

Plug 'junegunn/fzf'
Plug 'junegunn/fzf.vim'

Plug 'neovim/nvim-lspconfig'

call plug#end()

" lsp
lua << EOF
vim.lsp.enable('pyright')
vim.lsp.enable('clangd')
vim.lsp.enable('bashls')
vim.lsp.enable('rust_analyzer')
vim.lsp.enable('html')
EOF

" delimitMate
let delimitMate_matchpairs = "(:),[:],{:}"

" mapping
let mapleader = " "

" completion selecting
inoremap <M-n> <C-n>
inoremap <M-p> <C-p>
inoremap <M-y> <C-y>

" rust
autocmd Filetype rust nnoremap <buffer> <leader>r :Crun<CR>

" for coding
set nocompatible
filetype plugin indent on
syntax enable
set encoding=utf-8
set showmatch
set wildmenu
set wildmode=longest:full,full
set nowrap
" set updatetime=500
set signcolumn=yes
set foldcolumn=1

" completion
set autocomplete
set complete=.,w,b,u,t,i,o
set completeopt=menuone,noselect
set autocompletedelay=200
set pumheight=12

" number
" set number
" set relativenumber

" visual
set scrolloff=5
set sidescrolloff=5
set list
set listchars=tab:»\ ,trail:·,nbsp:␣
set laststatus=2
set termguicolors
" set mouse=
set wrap
set linebreak
set breakindent
set showbreak=↪\

" Tab
set tabstop=4
set shiftwidth=4
set softtabstop=4
set expandtab
set autoindent
set smartindent

" searching
set ignorecase
set smartcase
set incsearch
set hlsearch
set incsearch

" clipboard
set clipboard=unnamedplus

" persistent undo
set undofile
set undodir=~/.vim/undo

" no swap
set noswapfile
set nobackup
set nowritebackup

" vim-plug
lua << EOF
require("nvim-autopairs").setup {}
EOF
