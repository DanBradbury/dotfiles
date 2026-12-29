vim9script

source $VIMRUNTIME/mswin.vim

# Folder with my own plugin checkouts. Machines without it use the published plugins.
const dev_path = expand('~')->substitute('\\', '/', 'g') .. '/Documents/GitHub'

def HasWorkingCopy(repo: string): bool
  return isdirectory(dev_path .. '/' .. fnamemodify(repo, ':t'))
enddef

# Packview plugin manager
# Prefer the working copy. Otherwise Vim loads the one installed in
# pack/local/start/packview.vim under ~/.vim (~/vimfiles on Windows).
if HasWorkingCopy('packview.vim')
  execute 'set runtimepath^=' .. fnameescape(dev_path .. '/packview.vim')
endif
g:packview_dev_path = dev_path
g:packview_lock = expand(has('win32') ? '~/vimfiles/packview.json.lock' : '~/.vim/packview.json.lock')
g:packview_plugins = [
  {repo: 'voldikss/vim-floaterm'},
  {repo: 'DanBradbury/github-actions.vim'},
  {repo: 'DanBradbury/copilot-chat.vim'},
  {repo: 'DanBradbury/bluloco.vim'},
  {repo: 'rhysd/clever-f.vim'},
  {repo: 'junegunn/vader.vim'},
  {repo: 'mtth/scratch.vim'},
  {repo: 'bling/vim-airline'},
  {repo: 'DanBradbury/vim-poi'},
  {repo: 'scrooloose/nerdcommenter'},
  {repo: 'lsdr/monokai'},
  {repo: 'altercation/vim-colors-solarized'},
  {repo: 'bronson/vim-trailing-whitespace'},
  {repo: 'mattn/gist-vim'},
  {repo: 'scrooloose/nerdtree'},
  {repo: 'tomasr/molokai'},
  {repo: 'tpope/vim-dispatch'},
  {repo: 'tpope/vim-abolish'},
  {repo: 'tpope/vim-endwise'},
  {repo: 'tpope/vim-eunuch'},
  {repo: 'tpope/vim-fugitive'},
  {repo: 'tpope/vim-repeat'},
  {repo: 'tpope/vim-speeddating'},
  {repo: 'tpope/vim-unimpaired'},
  {repo: 'tpope/vim-vividchalk'},
  {repo: 'tpope/vim-surround'},
  {repo: 'junegunn/goyo.vim'},
  {repo: 'airblade/vim-gitgutter'},
  {repo: 'DanBradbury/pland.vim'},
  {repo: 'DanBradbury/prettyview.vim'},
]
# Load the working copy if there is one, otherwise install from GitHub
for repo in ['DanBradbury/tokyonight.vim', 'ycm/poplar.vim', 'DanBradbury/herdr.vim']
  add(g:packview_plugins, {repo: repo, dev: HasWorkingCopy(repo)})
endfor
# Not publicly readable, and one failed clone aborts the whole install, so only
# declare these where a working copy exists
for repo in ['DanBradbury/obsidian.vim', 'DanBradbury/chess.vim', 'Petesta/pureline']
  if HasWorkingCopy(repo)
    add(g:packview_plugins, {repo: repo, dev: true})
  endif
endfor

g:obsidian_vault = expand('~')->substitute('\\', '/', 'g') .. '/Documents/coding'
g:statusline_config = {
  theme: 'native',
  options: {
    icons: 'nerdfont',
    separators: 'round',
  },
}

def ApplyPluginColors(name: string)
  var scheme = name
  if scheme ==# 'atom-dark' && empty(globpath(&runtimepath, 'colors/atom-dark.vim'))
    scheme = 'bluloco'
  endif
  try
    execute 'colorscheme ' .. scheme
  catch /E954:/
    autocmd packview_startup VimEnter * ++once ApplyPluginColors('default')
  catch /E185:/
    # The theme is not installed yet, so keep the default until :PackviewInstall
  endtry
enddef
augroup packview_startup
  autocmd!
augroup END

###############################################################################
#                                 Vim Configurations
###############################################################################
filetype plugin on
au! FileType haml set noet
if has('win32')
  set guifont=Hack_Nerd_Font_Mono:h9:cANSI:qDRAFT
elseif has('gui_macvim')
  silent! set guifont=Hack_Nerd_Font_Mono:h12
elseif has('gui_gtk')
  set guifont=Hack\ Nerd\ Font\ Mono\ 9
endif
set hidden                                                # don't unload buffer when switching away
set exrc                                                  # enable per-directory .vimrc files
set secure                                                # disable unsafe commands in local .vimrc files
set encoding=utf-8 fileencoding=utf-8 termencoding=utf-8  # saving and encoding
set nobackup nowritebackup noswapfile autoread            # no backup or swap
set ignorecase smartcase                                  # search
set nomousehide                                           # don't hide the mouse cursor while typing
set mousemodel=popup                                      # right-click pops up context menu
set ruler                                                 # show cursor position in status bar
set number                                                # show absolute line number of the current line
set nofoldenable                                          # I fucking hate code folding
set scrolloff=10                                          # scroll the window so we can always see 10 lines around the cursor
set cursorline                                            # highlight the current line
set cursorcolumn                                          # highlight the current line
set guioptions-=T                                         # turn off GUI toolbar (icons)
set guioptions-=r                                         # turn off GUI right scrollbar
set guioptions-=L                                         # turn off GUI left scrollbar
set winaltkeys=no                                         # turn off stupid fucking alt shortcuts
set laststatus=3                                          # always show status bar

###############################################################################
#                                 Vim Plugin Configurations
###############################################################################
g:poi_colors = ['yellow', 'black', '#18453b', '#fce122' ]

g:scratch_autohide = 0
# " Color name (:help gui-colors) or RGB color
g:limelight_conceal_guifg = 'DarkGray'
g:limelight_conceal_guifg = '#777777'
# " Default: 0.5
g:limelight_default_coefficient = 0.7
g:airline#extensions#tabline#enabled = 1
g:airline_theme = 'goducks'
###############################################################################
#                                 Vim Apperance & Formatting
###############################################################################
syntax on
if has("gui_running")
  # colorscheme molokai
  set background=dark
  autocmd packview_startup VimEnter * ++once ApplyPluginColors('tokyonight')
else
  autocmd packview_startup VimEnter * ++once ApplyPluginColors('atom-dark')
  # colorscheme summerfruit256
endif
filetype plugin indent on
set shiftwidth=2 tabstop=2 softtabstop=2 expandtab autoindent
autocmd filetype c,asm,python,gml setlocal shiftwidth=4 tabstop=4 softtabstop=4 autoindent
# Makefile no expandtab
autocmd FileType make setlocal noexpandtab
set splitbelow
set splitright

###############################################################################
#                                 Vim Mappings
###############################################################################
# middle-click paste
map! <S-Insert> <MiddleMouse>
inoremap jk <esc>
noremap <Leader>cd :lcd %:h<CR>:pwd<CR>
noremap <silent> cp :let @+ = expand("%")<CR>
noremap ' `
map <Space> <Leader>
nnoremap <leader>v :vsplit $MYVIMRC<CR>
map <S-Left> <C-w><
map <S-Down> <C-w>-
map <S-Up> <C-w>+
map <S-Right> <C-w>>
g:gitgutter_max_signs = 5000
map <Leader>op :OpenGithubPullReq<CR><CR>
map <Leader>og :OpenGithubFile<CR><CR>
map <Leader>W :FixWhitespace<CR>
map <Leader>= yypVr=
map <Leader>- yypVr-
map <Leader>s :sort<CR>
map <Leader>ag :Ag
map <Leader>x 500x
map <Leader>S :Scratch<CR>
map <Leader>c :copen<CR>
map <Leader>cq :cclose<CR>
map <Leader>fi :Goyo<CR>
map <Leader>fo :Goyo!<CR>
map <Leader>[ gT
map <Leader>] gt
map <Leader>{ :execute "tabmove" tabpagenr() - 2 <CR>
map <Leader>} :execute "tabmove" tabpagenr() <CR>
map <Leader>q :q<CR>
map <Leader>w :w<CR>
map <Leader>m0 :tabm0<CR>
map <Leader>m1 :tabm1<CR>
map <Leader>nt :tabedit %<CR>

noremap <Leader>bd :set bg=dark<CR>
noremap <Leader>bl :set bg=light<CR>

# move between windows with M-hjkl (urxvt then gvim)
 noremap <Esc>h <C-w>h
 noremap <Esc>j <C-w>j
 noremap <Esc>k <C-w>k
 noremap <Esc>l <C-w>l

# create windows with ease
noremap <Leader>l <C-w>v
noremap <Leader>j <C-w>s

# move around with ease
noremap <D-j> 20j
noremap <D-k> 20k
noremap <C-j> 5j
noremap <C-k> 5k
noremap <C-l> 10l
noremap <C-h> 10h

map <C-Bslash> :Poplar<CR>

vnoremap <Leader>h :PoiLines<CR>
nnoremap <Leader>h :PoiLine<CR>
nnoremap <Leader>hc :PoiClear<CR>

nmap <Leader>f :Ack<Space>
map <C-A-i> :CopilotChatOpen<CR>

if has('win32')
  autocmd GUIEnter * simalt ~x
endif
vmap <leader>a <Plug>CopilotChatAddSelection
autocmd packview_startup VimEnter * ++once if exists(':Packview') == 2 && argc() == 0 && bufname() ==# '' && &buftype ==# '' && !&modified && line('$') == 1 && getline(1) ==# '' | packview#Dashboard() | endif
g:prettyview_remote_images = 1

noremap <F10> :FloatermToggle<CR>
