#!/bin/bash

eval "$(dircolors -b ~/.dotfiles/bash/.dircolors)"

export PS1='[\[\e[94m\]\u\[\e[0m\]@\[\e[94m\]\h\[\e[0m\] \[\e[98m\]\W\[\e[0m\]]\[\e[97m\]\$\[\e[0m\]'
alias ls='ls -lAhF --group-directories-first --color=auto'
alias grep='grep --color=auto'

export EDITOR=vim
export VISUAL="$EDITOR"
