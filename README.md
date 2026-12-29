## Copy-Pasta Vim setup (mvim + viMproved battle-tested)
```
# vundle install
git clone https://github.com/VundleVim/Vundle.vim.git ~/.vim/bundle/Vundle.vim

# .vimrc + Install Plugins
git clone https://github.com/DanBradbury/dotfiles && sudo mv dotfiles/vimrc ~/.vimrc && vim -c ":PluginInstall"

# install custom airline theme
sudo mv dotfiles/goducks.vim ~/.vim/bundle/vim-airline/autoload/airline/themes/goducks.vim
```

## Neovim setup
> Under construction while I figure out if `Lazyvim` is the way forward
1. For latest install instructions go to https://www.lazyvim.org/
2. Install the additional config + keymaps.lua into their respective folders (`~/.config/nvim/lua/config|plugins`)
3. Have fun


Vim plugins in `vimrc`, listed in the same order as configured:

- [vim-floaterm](https://github.com/voldikss/vim-floaterm)
- [github-actions.vim](https://github.com/DanBradbury/github-actions.vim)
- [copilot-chat.vim](https://github.com/DanBradbury/copilot-chat.vim)
- [bluloco.vim](https://github.com/DanBradbury/bluloco.vim)
- [clever-f.vim](https://github.com/rhysd/clever-f.vim)
- [vader.vim](https://github.com/junegunn/vader.vim)
- [scratch.vim](https://github.com/mtth/scratch.vim)
- [vim-airline](https://github.com/bling/vim-airline)
- [vim-poi](https://github.com/DanBradbury/vim-poi)
- [nerdcommenter](https://github.com/scrooloose/nerdcommenter)
- [monokai](https://github.com/lsdr/monokai)
- [vim-colors-solarized](https://github.com/altercation/vim-colors-solarized)
- [vim-trailing-whitespace](https://github.com/bronson/vim-trailing-whitespace)
- [gist-vim](https://github.com/mattn/gist-vim)
- [nerdtree](https://github.com/scrooloose/nerdtree)
- [molokai](https://github.com/tomasr/molokai)
- [vim-dispatch](https://github.com/tpope/vim-dispatch)
- [vim-abolish](https://github.com/tpope/vim-abolish)
- [vim-endwise](https://github.com/tpope/vim-endwise)
- [vim-eunuch](https://github.com/tpope/vim-eunuch)
- [vim-fugitive](https://github.com/tpope/vim-fugitive)
- [vim-repeat](https://github.com/tpope/vim-repeat)
- [vim-speeddating](https://github.com/tpope/vim-speeddating)
- [vim-unimpaired](https://github.com/tpope/vim-unimpaired)
- [vim-vividchalk](https://github.com/tpope/vim-vividchalk)
- [vim-surround](https://github.com/tpope/vim-surround)
- [goyo.vim](https://github.com/junegunn/goyo.vim)
- [vim-gitgutter](https://github.com/airblade/vim-gitgutter)
- [pland.vim](https://github.com/DanBradbury/pland.vim)
- [prettyview.vim](https://github.com/DanBradbury/prettyview.vim)
- [tokyonight.vim](https://github.com/DanBradbury/tokyonight.vim) (local development)
- [poplar.vim](https://github.com/ycm/poplar.vim) (local development)
- [herdr.vim](https://github.com/DanBradbury/herdr.vim) (local development)
- [obsidian.vim](https://github.com/DanBradbury/obsidian.vim) (local development)
- [chess.vim](https://github.com/DanBradbury/chess.vim) (local development)
- [pureline](https://github.com/Petesta/pureline) (local development)
