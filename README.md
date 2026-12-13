Manually link dot files to your home area.  
After linking ~/dot/vim -> ~/.vim/, install NeoBundle.  
The repository for the NeoBundle: https://github.com/Shougo/neobundle.vim  
The install command is in the README.md of the repository.

Or run `./setup.sh` to link everything (bashrc, bash_profile, vimrc, tmux, ssh,
git, Rex `init.lua`, Claude Code `settings.json`). It replaces any existing
files at those paths with symlinks into this repo, and runs `rex skill setup`
if Rex is installed.

Machine-specific shell setup (e.g. a `conda init` block with that machine's
path) goes in `~/.bash_profile.local`, which `bash_profile` sources and git
never sees. Note `conda init bash` on macOS writes into `~/.bash_profile`,
i.e. into this repo — move that block to `~/.bash_profile.local` instead.
