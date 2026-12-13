
# >>> juliaup initialize >>>

# !! Contents within this block are managed by juliaup !!

path=('/Users/phchang/.juliaup/bin' $path)
export PATH

function jv() {
  source ~/dot/mybashrc
}

function setdisplay() {
  echo $DISPLAY > ~/dot/.display
}

setdisplay

alias slide="cd ~/Google\ Drive/MySlides/2019/8August/"

#eof

export PATH=/Users/phchang/miniconda3/bin:${PATH}



# <<< juliaup initialize <<<


# >>> conda initialize >>>
# !! Contents within this block are managed by 'conda init' !!
__conda_setup="$('/Users/phchang/miniconda3/bin/conda' 'shell.zsh' 'hook' 2> /dev/null)"
if [ $? -eq 0 ]; then
    eval "$__conda_setup"
else
    if [ -f "/Users/phchang/miniconda3/etc/profile.d/conda.sh" ]; then
        . "/Users/phchang/miniconda3/etc/profile.d/conda.sh"
    else
        export PATH="/Users/phchang/miniconda3/bin:$PATH"
    fi
fi
unset __conda_setup
# <<< conda initialize <<<

export GPG_TTY=$(tty)
