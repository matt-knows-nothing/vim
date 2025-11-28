set shiftwidth=2
set softtabstop=2
set tabstop=2
call plug#begin()

Plug 'ghifarit53/tokyonight-vim'
Plug 'tribela/vim-transparent'
Plug 'neoclide/coc.nvim', {'branch': 'release'}
" Plug 'vim-airline/vim-airline'
Plug 'preservim/nerdtree'
Plug 'junegunn/fzf'
Plug 'junegunn/fzf.vim'
Plug 'jiangmiao/auto-pairs'
Plug 'itchyny/lightline.vim'
Plug 'liuchengxu/vim-clap'

call plug#end()

syntax on
set termguicolors
set laststatus=2
filetype plugin indent on
set signcolumn=yes
set updatetime=300
set nobackup
set nowritebackup
set noswapfile
set expandtab
set shiftwidth=2
set softtabstop=2
set tabstop=2
set number
set relativenumber
set smartindent
set showmatch
set cursorline
set backspace=indent,eol,start
set encoding=utf-8
set completeopt=menuone,noinsert,noselect
set pumheight=12
syntax on

let mapleader = " "
nnoremap <leader>cd :Ex<CR>
colorscheme tokyonight

let g:transparent_groups_add = [
      \ 'SignColumn',
      \ 'ALEErrorSign',
      \ 'ALEWarningSign',
      \ 'ALEInfoSign',
      "\ 'ALEStyleErrorSign',
      "\ 'ALEStyleWarningSign'
      \ ]

let g:airline#extensions#tabline#enabled = 1
nnoremap <leader>n :NERDTreeFocus<CR>
nnoremap <C-t> :NERDTree<CR>
nnoremap <C-n> :NERDTreeToggle<CR>
nnoremap <C-f> :NERDTreeFind<CR>
" TAB = accept selection
inoremap <silent><expr> <Tab> coc#pum#visible() ? coc#pum#confirm() : "\<Tab>"

" C-j = next item
inoremap <silent><expr> <C-j> coc#pum#visible() ? coc#pum#next(1) : "\<C-j>"

" C-k = previous item
inoremap <silent><expr> <C-k> coc#pum#visible() ? coc#pum#prev(1) : "\<C-k>"

" Trigger completion manually (optional)
inoremap <silent><expr> <C-Space> coc#refresh()

nnoremap <leader>ff :Files<CR>
nnoremap <leader>fg :Rg<CR>
nnoremap <leader>fb :Buffers<CR>
nnoremap <leader>fh :Helptags<CR>

" GoTo code navigation
nmap <silent><nowait> gd <Plug>(coc-definition)
nmap <silent><nowait> gy <Plug>(coc-type-definition)
nmap <silent><nowait> gi <Plug>(coc-implementation)
nmap <silent><nowait> gr <Plug>(coc-references)

" Use K to show documentation in preview window
nnoremap <silent> K :call ShowDocumentation()<CR>

function! ShowDocumentation()
  if CocAction('hasProvider', 'hover')
    call CocActionAsync('doHover')
  else
    call feedkeys('K', 'in')
  endif
endfunction

" Highlight the symbol and its references when holding the cursor
autocmd CursorHold * silent call CocActionAsync('highlight')

" Symbol renaming
nmap <leader>rn <Plug>(coc-rename)

" Formatting selected code
xmap <leader>f  <Plug>(coc-format-selected)
nmap <leader>f  <Plug>(coc-format-selected)

let g:airline_powerline_fonts = 1
let g:airline_left_sep = ''
let g:airline_left_alt_sep = ''
let g:airline_right_sep = ''
let g:airline_right_alt_sep = ''

" nnoremap <F5> :make <CR>:cclose<CR>:botright 12split | terminal ./main<CR>
let g:lightline = {
      \ 'colorscheme': 'tokyonight',
      \ }
autocmd FileType * setlocal shiftwidth=2 tabstop=2 softtabstop=2 expandtab

set shiftwidth=2
set softtabstop=2
set tabstop=2
