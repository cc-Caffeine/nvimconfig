call plug#begin()

Plug 'tpope/vim-surround'
Plug 'tpope/vim-repeat'
Plug 'tpope/vim-commentary'
Plug 'Raimondi/delimitMate'
Plug 'windwp/nvim-autopairs'

Plug 'junegunn/fzf'
Plug 'junegunn/fzf.vim'

Plug 'neovim/nvim-lspconfig'
Plug 'rust-lang/rust.vim'
Plug 'fatih/vim-go'

Plug '/home/u0/Projects/nvim/chn-char-movement'
call plug#end()

lua require('chn-char-movement').setup()

" lsp
lua << EOF
vim.lsp.enable('pyright')
vim.lsp.enable('clangd')
vim.lsp.enable('bashls')
vim.lsp.enable('rust_analyzer')
vim.lsp.enable('html')
vim.lsp.enable('gopls')
EOF

" delimitMate
let delimitMate_matchpairs = "(:),[:],{:}"

" mapping
let mapleader = " "

" completion selecting
inoremap <M-n> <C-n>
inoremap <M-p> <C-p>
inoremap <M-y> <C-y>

" leader mapping
nnoremap <leader>f :FZF<CR>
autocmd FileType go nnoremap <buffer> <leader>f :lua vim.lsp.buf.format({ async = true })<CR>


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
set complete=.,o,w,b,u,t,i
set completeopt=menuone,noselect
set autocompletedelay=200
set pumheight=12

" number
" set number
" set relativenumber

" visual
set scrolloff=5
set sidescrolloff=5
" set list
" set listchars=trail:·,nbsp:␣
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
