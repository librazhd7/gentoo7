# prepend user-local, cargo, and system-wide binary directories to the executable search path
export PATH="$HOME/bin:$HOME/.local/bin:$HOME/.cargo/bin:/usr/local/bin:$PATH"

# define the nvm installation directory and initialize node version management
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"

# load nvm shell completions when the completion script is available
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"

# define the oh my zsh installation directory for framework and plugin discovery
export ZSH="$HOME/.oh-my-zsh"

# select the minimal oh my zsh prompt theme
ZSH_THEME="minimal"

# replace automatic framework updates with periodic update notifications
zstyle ':omz:update' mode reminder

# exclude untracked files from vcs dirty-state checks to reduce status evaluation overhead
DISABLE_UNTRACKED_FILES_DIRTY="true"

# load emoji, git, and kitty integrations through oh my zsh's plugin framework
plugins=(emoji git kitty)

# enable persistent completion caching to reduce repeated completion lookup overhead
zstyle ':completion::complete:*' use-cache 1

# initialize oh my zsh and load the configured theme, plugins, and framework integrations
source "$ZSH/oh-my-zsh.sh"

# initialize command completion and apply the gentoo prompt after framework initialization
autoload -U compinit promptinit
compinit
promptinit
prompt gentoo
