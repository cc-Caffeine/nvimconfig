call plug#begin()

Plug 'tpope/vim-surround'
Plug 'tpope/vim-repeat'
Plug 'tpope/vim-commentary'

Plug 'junegunn/fzf'
Plug 'junegunn/fzf.vim'

call plug#end()

let mapleader = " "

" for coding
set nocompatible
filetype plugin indent on
syntax enable
set encoding=utf-8
set showmatch
set wildmenu
set wildmode=longest:full,full
set nowrap
set updatetime=300

" number
set number
set relativenumber

" visual
set scrolloff=5
set sidescrolloff=5
set list
set listchars=tab:»\ ,trail:·,nbsp:␣
set laststatus=2
set termguicolors
" set mouse=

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

