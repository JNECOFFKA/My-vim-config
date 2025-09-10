set number
set tabstop=4
set softtabstop=4
set smarttab
set termguicolors
set expandtab
syntax on
set clipboard=unnamedplus
set mouse=a
set shiftwidth=4
set vb
set cursorline  
set updatetime=300
set signcolumn=yes




let data_dir = has('nvim') ? stdpath('data') . '/site' : '~/.vim'

if empty(glob(data_dir . '/autoload/plug.vim'))
          silent execute '!curl -fLo '.data_dir.'/autoload/plug.vim --create-dirs  https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim'
endif

call plug#begin()
Plug 'https://github.com/preservim/nerdtree'
Plug 'shime/vim-livedown'
Plug 'https://github.com/morhetz/gruvbox'
Plug 'https://github.com/rafi/awesome-vim-colorschemes'
Plug 'scrooloose/syntastic'
Plug 'https://github.com/tpope/vim-surround'
Plug 'vim-airline/vim-airline'
Plug 'sbdchd/neoformat'
Plug 'https://github.com/jiangmiao/auto-pairs'
Plug 'https://github.com/cocopon/iceberg.vim'
Plug 'prettier/vim-prettier', { 'do': 'yarn install --frozen-lockfile--production' }
Plug 'vim-airline/vim-airline-themes'
Plug 'menisadi/kanagawa.vim'
Plug 'https://github.com/ghifarit53/tokyonight-vim'
Plug 'https://github.com/tpope/vim-sensible'
Plug 'https://github.com/joshdick/onedark.vim'
Plug 'prabirshrestha/vim-lsp'
Plug 'mattn/vim-lsp-settings'
Plug 'ryanoasis/vim-devicons'
Plug 'prabirshrestha/asyncomplete.vim'
Plug 'prabirshrestha/asyncomplete-lsp.vim'
call plug#end()


colorscheme oceanicnext 

" hotkeys
 nnoremap <Space>m :LivedownToggle<CR>
 nnoremap <leader>t :tabnext<CR>
 nnoremap <Space>r :tabp
nnoremap <Space>t :NERDTreeFocus<CR>
 nnoremap <Space>n :NERDTreeToggle<CR>
inoremap <expr> <C-j>   pumvisible() ? "\<C-n>" : "\<C-j>"
inoremap <expr> <C-k> pumvisible() ? "\<C-p>" : "\<C-k>"
inoremap <expr> <cr>    pumvisible() ? asyncomplete#close_popup() : "\<cr>"



 let g:tokyonight_enable_italic = 1
 let g:airline#extensions#tabline#enabled = 1
 let g:airline_powerline_fonts = 1 "Включить поддержку Powerline шрифтов
 let g:airline#extensions#keymap#enabled = 0 "Не показывать текущий маппинг
 let g:airline_section_z = "\ue0a1:%l/%L Col:%c" "Кастомная графа положения курсора
 let g:Powerline_symbols='unicode' "Поддержка unicode
 let g:airline#extensions#xkblayout#enabled = 0 "Про это позже расскажу
