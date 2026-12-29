#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
alias zip='zip -r'
alias sshcon1='ssh root@ssh.cfgs.esliceu.net -p10622'
alias sshcon2='ssh root@ssh.cfgs.esliceu.net -p13622'
alias sshcon3='ssh root@ssh.cfgs.esliceu.net -p16622'
alias androBuild='docker build -t python-test:zelda .'
alias pip='$PYTHONPATH/pip'
alias python='$PYTHONPATH/python'
PS1='\n\[\e[1m\]    \n\w>>\[\e[0m\]'
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"                   # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion" # This loads nvm bash_completion

# Created by `pipx` on 2025-03-24 10:02:20
export PYTHONPATH="/usr/bin/venv/bin/"
