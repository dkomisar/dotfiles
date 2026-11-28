# prompt
__git_branch() {
  local b
  b=$(git symbolic-ref --short -q HEAD 2>/dev/null || git rev-parse --short HEAD 2>/dev/null) || return
  printf ' (%s)' "$b"
}
export PS1="\n\[\e[1;36m\]┌──❨ \[\e[1;32m\]\u\[\e[1;34m\]@\h \[\e[1;35m\]\w\[\e[1;33m\]\$(__git_branch) \[\e[1;36m\]❩\n└───► \[\e[0m\]"
export PS2="\[\e[1;36m\]├───► \[\e[0m\]"

# PATH setup
if [[ `uname` == Darwin ]]; then
  PATH="/opt/homebrew/bin:$PATH"
fi
PATH="$HOME/.local/bin:$PATH"

if [[ -d ~/Library/Containers/com.maxgoedjen.Secretive.SecretAgent ]]; then
  # secretive ssh agent
  export SSH_AUTH_SOCK=~/Library/Containers/com.maxgoedjen.Secretive.SecretAgent/Data/socket.ssh
elif [[ -e ~/.bitwarden-ssh-agent.sock ]]; then
  # bitwarden ssh agent
  export SSH_AUTH_SOCK=~/.bitwarden-ssh-agent.sock
fi

# vi
export EDITOR=vim
set -o vi

# aliases
alias ls="ls --color"
alias ll="ls -l"
alias la="ls -a"
alias lal="ls -al"
if [[ `uname` == Darwin ]]; then
  alias chrome='open -a "Google Chrome" --args'
fi

# docker
if [[ -f ~/.docker/init-bash.sh ]]; then
  source ~/.docker/init-bash.sh || true # Added by Docker Desktop
fi

