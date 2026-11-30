# Environment and PATH
export DOTFILES_DIR="$HOME/.dotfiles"
export TERRAFORM_DIR="$HOME/Code/terraform"
export TFENV_ARCH=amd64
export GODEBUG=asyncpreemptoff=1
export ENABLE_LOCAL_TF_DOCS=1
export GOOS=darwin
export GOARCH=arm64
export EDITOR='code -w'
export KUBE_EDITOR='code -w'
export RACK_TIMEOUT=120
export TERM=xterm-256color
export UNICORN_TIMEOUT=1000
export GPG_TTY=$(tty)
setopt NO_ERREXIT

export PATH="$PATH:$HOME/bin"
export PATH="$PATH:$HOME/.dotfiles/bin"
export PATH="$HOME/.yarn/bin:$PATH"
export PATH="$PATH:$HOME/.local/bin"
export PATH="/usr/local/opt/openssl/bin:$PATH"
export PATH="/usr/local/opt/coreutils/libexec/gnubin:$PATH"
export PATH="/usr/local/opt/libpq/bin:$PATH"
export PATH="$PATH:/Applications/Visual Studio Code.app/Contents/Resources/app/bin"
export PATH="${KREW_ROOT:-$HOME/.krew}/bin:$PATH"
export PATH=/usr/local/bin:$PATH
export PATH="$PATH:/Applications/Docker.app/Contents/Resources/bin/"
export PATH=$HOME/.istioctl/bin:$PATH

# Mise: https://mise.jdx.dev/
eval "$(~/.local/bin/mise activate zsh)"
export PATH="$PATH:$(go env GOPATH)/bin"

# Shell behavior
ulimit -n 10240

DISABLE_UNTRACKED_FILES_DIRTY="true"
unsetopt correct_all correct
setopt autocd autopushd
setopt NO_CASE_GLOB

bindkey '^u' backward-kill-line

HISTFILE=${ZDOTDIR:-$HOME}/.zsh_history
SAVEHIST=5000
HISTSIZE=2000
unsetopt share_history
unsetopt INC_APPEND_HISTORY
setopt EXTENDED_HISTORY

# Plugins and completions
export ZSH_CACHE_DIR=$HOME/.oh-my-zsh/cache
mkdir -p $ZSH_CACHE_DIR/completions

source /opt/homebrew/opt/antidote/share/antidote/antidote.zsh
source <(antidote init)

fpath+=~/.zfunc
fpath=(~/.zsh/completion $fpath)
autoload -U +X bashcompinit && bashcompinit
autoload -Uz +X compinit && compinit

# Utilities include completion definitions; load them after compinit.
autoload -U add-zsh-hook
for util in "$DOTFILES_DIR"/utils/*(ND.); do
  source "$util"
done

antidote bundle <<EOBUNDLES
  zsh-users/zsh-syntax-highlighting
  zsh-users/zsh-completions
  
  # Bundle OMZ plugins using annotations
  ohmyzsh/ohmyzsh path:plugins/magic-enter

  # Bundle with a git URL
  https://github.com/zsh-users/zsh-history-substring-search
  
  ohmyzsh/ohmyzsh path:plugins/command-not-found
  ohmyzsh/ohmyzsh path:plugins/docker
  ohmyzsh/ohmyzsh path:plugins/history
  ohmyzsh/ohmyzsh path:plugins/git
  ohmyzsh/ohmyzsh path:plugins/kubectl
EOBUNDLES

export ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE=''
_zsh_autosuggest_highlight_apply() {
  # No-op: Do nothing
}

source <(istioctl completion zsh)
source <(kubectl completion zsh)
source <(stern --completion=zsh)
source "$DOTFILES_DIR/argo-completion.sh"
test -e "./kind-completion.zsh" && source "./kind-completion.zsh"

# Load mise completions.
if command -v mise &> /dev/null; then
  source <(mise completion zsh)
fi

# Aliases and functions

alias source_zsh='source-zsh'
alias la='ls -a'
alias a=argo
alias pboard_reset="ps aux | grep pboard | grep -v grep | awk '{ print $2 }' | xargs kill"

function ngrok-localhost {
  cd && ngrok http "http://localhost:$1" -subdomain=wuta
}

function source-zsh {
  echo "sourcing ~/.zshrc"
  source "$HOME/.zshrc"
}

# Integrations

test -e "$HOME/.autojump/etc/profile.d/autojump.sh" && source "$HOME/.autojump/etc/profile.d/autojump.sh"
eval "$(jump shell)"
eval "$(direnv hook zsh)"
. "$HOME/.config/op/plugins.sh"
test -e "${HOME}/.iterm2_shell_integration.zsh" && source "${HOME}/.iterm2_shell_integration.zsh"
eval "$(starship init zsh)"
