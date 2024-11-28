" vim-plug
call plug#begin('~/.dotfiles/vim/plugged')
Plug 'nanotech/jellybeans.vim'
Plug 'tomasiser/vim-code-dark'
call plug#end()

" visual
set t_Co=256
set t_ut=
colorscheme jellybeans
set relativenumber
set laststatus=2 cursorline
set hlsearch incsearch showmatch
set scrolloff=5 sidescrolloff=5

" behavior
set tabstop=3 shiftwidth=3 autoindent
set clipboard=unnamedplus
set ignorecase smartcase wrapscan
syntax enable

