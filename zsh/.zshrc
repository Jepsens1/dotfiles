eval "$(starship init zsh)"
export EDITOR="nvim"
export SUDO_EDITOR="$EDITOR"

HISTFILE=~/.histfile
HISTSIZE=50000
SAVEHIST=50000

setopt SHARE_HISTORY HIST_IGNORE_DUPS HIST_IGNORE_SPACE

autoload -Uz compinit && compinit
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'
source <(fzf --zsh)

alias ls='ls -l --color=auto'
alias ll='ls -la --color=auto'
alias grep='grep --color=auto'
alias lzg='lazygit'

source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

eval "$($HOME/.local/bin/mise activate zsh --shims)" # added by https://mise.run/zsh

# opencode
export PATH=$HOME/.opencode/bin:$PATH

if [[ -t 0 && $SSH_AUTH_SOCK != *1password* ]]; then
    ssh-add -l &>/dev/null
    [[ $? -eq 1 ]] && ssh-add
fi
