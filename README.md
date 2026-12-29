## Vim setup

Works with Vim and gVim on Windows, macOS (MacVim) and Linux. Plugins are managed by [packview.vim](https://github.com/DanBradbury/packview.vim), which asks for Vim 9.2 or later (this vimrc was also tested on 9.1). You need Git on your PATH.

These commands overwrite an existing vimrc, so back yours up first.

### macOS / Linux
```sh
git clone https://github.com/DanBradbury/dotfiles
git clone https://github.com/DanBradbury/packview.vim ~/.vim/pack/local/start/packview.vim

cp dotfiles/vimrc ~/.vimrc

# custom airline theme
mkdir -p ~/.vim/autoload/airline/themes
cp dotfiles/goducks.vim ~/.vim/autoload/airline/themes/
```

### Windows (PowerShell)
```powershell
git clone https://github.com/DanBradbury/dotfiles
git clone https://github.com/DanBradbury/packview.vim "$HOME/vimfiles/pack/local/start/packview.vim"

Copy-Item dotfiles/vimrc "$HOME/_vimrc"

# custom airline theme
New-Item -ItemType Directory -Force "$HOME/vimfiles/autoload/airline/themes" | Out-Null
Copy-Item dotfiles/goducks.vim "$HOME/vimfiles/autoload/airline/themes/"
```

### Install the plugins
Open Vim, run `:PackviewInstall`, then restart Vim. `:Packview` opens the dashboard and `:PackviewUpdate` updates the plugins. To add or remove one, edit `g:packview_plugins` in `vimrc`.

The first start after that asks you to sign in to GitHub Copilot, because of `copilot-chat.vim`. The gVim font is [Hack Nerd Font Mono](https://www.nerdfonts.com/font-downloads).

### Working copies
If `~/Documents/GitHub` holds a checkout of `packview.vim`, `tokyonight.vim`, `poplar.vim` or `herdr.vim`, Vim loads that folder instead of the published version. `obsidian.vim`, `chess.vim` and `pureline` are not publicly readable, so they load only from there and are skipped on other machines. The Obsidian vault path is `~/Documents/coding`.

## Neovim setup
> Under construction while I figure out if `Lazyvim` is the way forward
1. For latest install instructions go to https://www.lazyvim.org/
2. Install the additional config + keymaps.lua into their respective folders (`~/.config/nvim/lua/config|plugins`)
3. Have fun


vim plugins in `vimrc` with links
--------
- [vim-floaterm](https://github.com/voldikss/vim-floaterm) - Terminal in a floating window (`<F10>`)
- [github-actions.vim](https://github.com/DanBradbury/github-actions.vim) - Work with GitHub Actions from Vim
- [copilot-chat.vim](https://github.com/DanBradbury/copilot-chat.vim) - GitHub Copilot chat in Vim
- [bluloco.vim](https://github.com/DanBradbury/bluloco.vim) - Bluloco colorscheme
- [clever-f.vim](https://github.com/rhysd/clever-f.vim) - Repeat `f`, `F`, `t` and `T` with the same key
- [vader.vim](https://github.com/junegunn/vader.vim) - A simple Vimscript test framework
- [scratch.vim](https://github.com/mtth/scratch.vim) - Unobtrusive scratch window (`:Scratch`)
- [vim-airline](https://github.com/bling/vim-airline) - Status line and tab line
- [vim-poi](https://github.com/DanBradbury/vim-poi) - Highlight lines of code for increased visibility
- [nerdcommenter](https://github.com/scrooloose/nerdcommenter) - Commenting
- [monokai](https://github.com/lsdr/monokai) - Monokai colorscheme
- [vim-colors-solarized](https://github.com/altercation/vim-colors-solarized) - "Precision" colorscheme
- [vim-trailing-whitespace](https://github.com/bronson/vim-trailing-whitespace) - Highlights trailing whitespace in red and provides `:FixWhitespace` to fix it
- [gist-vim](https://github.com/mattn/gist-vim) - Create and edit gists (`:Gist`)
- [nerdtree](https://github.com/scrooloose/nerdtree) - A tree explorer plugin
- [molokai](https://github.com/tomasr/molokai) - Molokai colorscheme
- [vim-dispatch](https://github.com/tpope/vim-dispatch) - Asynchronous build and test dispatcher
- [vim-abolish](https://github.com/tpope/vim-abolish) - Substitute and convert variants of a word
- [vim-endwise](https://github.com/tpope/vim-endwise) - Adds `end` and similar closers automatically
- [vim-eunuch](https://github.com/tpope/vim-eunuch) - Unix shell commands such as `:Rename` and `:Delete`
- [vim-fugitive](https://github.com/tpope/vim-fugitive) - Git commands in Vim (`:Git`)
- [vim-repeat](https://github.com/tpope/vim-repeat) - Lets `.` repeat plugin maps
- [vim-speeddating](https://github.com/tpope/vim-speeddating) - `<C-A>` and `<C-X>` for dates
- [vim-unimpaired](https://github.com/tpope/vim-unimpaired) - Paired `[` and `]` mappings
- [vim-vividchalk](https://github.com/tpope/vim-vividchalk) - Vivid Chalk colorscheme
- [vim-surround](https://github.com/tpope/vim-surround) - Change surrounding quotes, brackets and tags
- [goyo.vim](https://github.com/junegunn/goyo.vim) - Distraction-free writing (`:Goyo`)
- [vim-gitgutter](https://github.com/airblade/vim-gitgutter) - Shows a git diff in the sign column and stages/reverts hunks
- [pland.vim](https://github.com/DanBradbury/pland.vim) - Planning and notes inspired by orgmode
- [prettyview.vim](https://github.com/DanBradbury/prettyview.vim) - Read rendered Markdown inside Vim
- [tokyonight.vim](https://github.com/DanBradbury/tokyonight.vim) - Tokyo Night colorscheme (used in gVim)
- [poplar.vim](https://github.com/ycm/poplar.vim) - File tree in a popup (`<C-\>`)
- [herdr.vim](https://github.com/DanBradbury/herdr.vim) - Dashboard for the Herdr Core CLI (`:Herdr`)
