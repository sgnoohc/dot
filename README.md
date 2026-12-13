Manually link dot files to your home area.  
After linking ~/dot/vim -> ~/.vim/, install NeoBundle.  
The repository for the NeoBundle: https://github.com/Shougo/neobundle.vim  
The install command is in the README.md of the repository.

Or run `./setup.sh` to link everything (bashrc, zshrc, vimrc, tmux, ssh,
git, Rex `init.lua`, Claude Code `settings.json`). It replaces any existing
files at those paths with symlinks into this repo, and runs `rex skill setup`
if Rex is installed.
