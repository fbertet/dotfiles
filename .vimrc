"##############################################################################
"# Plugins                                                                    #
"##############################################################################

" Detect environment for Vim/Neovim compatibility
" Allows to use this configuration on servers without installing Neovim.
if has('nvim')
  let s:plug_dir = '~/.local/share/nvim/plugged'
  let s:plug_autoload = '~/.local/share/nvim/site/autoload/plug.vim'
  let s:undo = expand('~/.local/state/nvim/undo')
  set notermguicolors " Use old-school 256-color mode, I prefer it this way
else
  let s:plug_dir = '~/.vim/plugged'
  let s:plug_autoload = '~/.vim/autoload/plug.vim'
  let s:undo = expand('~/.vim/undodir')
endif

" Create undo directory if missing
if !isdirectory(s:undo)
  call mkdir(s:undo, 'p')
endif

" Install vim-plug if missing
if empty(glob(s:plug_autoload))
  silent execute '!curl -fLo ' . s:plug_autoload .
    \ ' --create-dirs https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim'
  execute 'source ' . s:plug_autoload
endif

" Auto-install missing plugins on startup
autocmd VimEnter * if len(filter(values(g:plugs), '!isdirectory(v:val.dir)'))
  \| PlugInstall --sync | source $MYVIMRC
\| endif

call plug#begin(s:plug_dir)
Plug 'junegunn/fzf.vim'               " Find ...
Plug 'junegunn/fzf'                   " Find ...
Plug 'luochen1990/rainbow'            " Rainbow parenthesis
Plug 'bling/vim-airline'              " Lean & mean status/tabline
Plug 'vim-airline/vim-airline-themes' " Status/tabline themes
Plug 'ap/vim-css-color'               " Enables the coloration of #A3A3FF
Plug 'dense-analysis/ale'             " Linting
Plug 'tpope/vim-fugitive'             " Git in vim
Plug 'preservim/nerdcommenter'        " (De)comment a block
Plug 'preservim/nerdtree'             " Tree (Shift+T)
Plug 'godlygeek/tabular'              " Line up text ':Tab/='
Plug 'vim-scripts/nextval'            " Increment/Decrement value + -
Plug 'preservim/vim-markdown'         " Markdown
Plug 'ervandew/supertab'              " Completion with Tab
Plug 'mg979/vim-visual-multi'         " Multiple selections
Plug 'airblade/vim-gitgutter'         " See git add/edit/remove
Plug 'crusoexia/vim-monokai'          " Monokai color scheme
call plug#end()


"##############################################################################
"# VIM settings                                                               #
"##############################################################################

syntax on
colorscheme monokai
set number
set mouse=a
set noswapfile

" Store undofiles in ~/.vim/undodir
let &undodir = s:undo
set undofile

" Search options
set incsearch
set hlsearch " Highlight search words
set ignorecase
set smartcase
set scrolloff=2

" Update time (Impacts gitgutter and ale)
set updatetime=500

" Vim clipboard = System clipboard
set clipboard=unnamedplus

" Change cursor shape between insert and normal mode in iTerm2.app
if $TERM_PROGRAM =~ "iTerm"
    let &t_SI = "\<Esc>]50;CursorShape=1\x7" " Vertical bar in insert mode
    let &t_EI = "\<Esc>]50;CursorShape=0\x7" " Block in normal mode
endif

" Display tabs, eol ..., column 80
set list
set listchars=tab:>-,eol:¬,nbsp:¤
let &colorcolumn="80"

" Indentation
filetype plugin indent on
set tabstop=4
set shiftwidth=4
set expandtab

" Remove trailing whitespace automatically
augroup trim_trailing_spaces
  autocmd!
  autocmd BufWritePre * :%s/\s\+$//e
augroup END

" Folding
set foldmethod=indent
set foldnestmax=1
set foldlevel=0


"##############################################################################
"# Plugins settings                                                           #
"##############################################################################

" Enable RainbowParentheses
let g:rainbow_active = 1

" NerdTree
nnoremap T :NERDTreeToggle<CR>
let g:NERDTreeQuitOnOpen = 1

" Airline
let g:airline#extensions#tabline#enabled = 1
let g:airline_theme='lucius'

" Vim-markdown
let g:vim_markdown_folding_disabled = 1

" Fzf
let $FZF_DEFAULT_COMMAND = 'rg --files --hidden --follow --glob "!.git/*"'

" Ale - :h ale.txt for help
let g:ale_linters = {
\   'python': ['ruff', 'mypy'],
\   'sh': ['shellcheck'],
\   'dockerfile': ['hadolint'],
\   'terraform': ['tflint'],
\   'java': ['checkstyle', 'spotbugs'],
\   'yaml': ['yamllint', 'actionlint', 'ansible_lint'],
\}
"let g:ale_virtualtext_cursor=0 " Keep messages only in status bar.


"##############################################################################
"# Shortcuts                                                                  #
"##############################################################################

let mapleader = ","
set backspace=indent,eol,start
nnoremap L :bp<CR>
nnoremap M :bn<CR>
" Open fzf navigation window
nnoremap <Leader>o :Files<CR>
" Open the ALE location list
nnoremap <Leader>e :lopen<CR>
