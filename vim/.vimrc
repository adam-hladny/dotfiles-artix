" vim-plug
call plug#begin('~/.dotfiles/vim/plugged')

call plug#end()

" visual
colorscheme sorbet
set relativenumber
set laststatus=2 cursorline
set hlsearch incsearch showmatch
set scrolloff=5 sidescrolloff=5

" behavior
set tabstop=3 shiftwidth=3 autoindent
set clipboard=unnamedplus
set ignorecase smartcase wrapscan
syntax enable

