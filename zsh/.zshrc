# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time Oh My Zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME="powerlevel10k/powerlevel10k"

# Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in $ZSH/themes/
# If set to an empty array, this variable will have no effect.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# Case-sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment one of the following lines to change the auto-update behavior
# zstyle ':omz:update' mode disabled  # disable automatic updates
# zstyle ':omz:update' mode auto      # update automatically without asking
# zstyle ':omz:update' mode reminder  # just remind me to update when it's time

# Uncomment the following line to change how often to auto-update (in days).
# zstyle ':omz:update' frequency 13

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# You can also set it to another string to have that shown instead of the default red dots.
# e.g. COMPLETION_WAITING_DOTS="%F{yellow}waiting...%f"
# Caution: this setting can cause issues with multiline prompts in zsh < 5.7.1 (see #5765)
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(
  git
  zsh-autosuggestions
  zsh-syntax-highlighting
  web-search
  fzf-tab
  zsh-interactive-cd
)

source $ZSH/oh-my-zsh.sh

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='nvim'
# fi

# Compilation flags
# export ARCHFLAGS="-arch $(uname -m)"

# Set personal aliases, overriding those provided by Oh My Zsh libs,
# plugins, and themes. Aliases can be placed here, though Oh My Zsh
# users are encouraged to define aliases within a top-level file in
# the $ZSH_CUSTOM folder, with .zsh extension. Examples:
# - $ZSH_CUSTOM/aliases.zsh
# - $ZSH_CUSTOM/macos.zsh
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"
#
#
#------------------------------------------------------------------------------
# ADDITIONAL CONFIGS
#------------------------------------------------------------------------------

# Keybindings
bindkey -e
bindkey '^p' history-search-backward
bindkey '^n' history-search-forward

# History
HISTSIZE=100000
HISTFILE="$HOME/.zsh_history"
SAVEHIST=$HISTSIZE
HISTDUP=erase
setopt APPEND_HISTORY
setopt SHARE_HISTORY
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_SPACE
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_EXPIRE_DUPS_FIRST
setopt HIST_FIND_NO_DUPS
setopt HIST_SAVE_NO_DUPS

# Shell behavior
setopt AUTOCD
setopt NOBEEP
setopt NUMERIC_GLOB_SORT

# Shell Integrations
eval "$(fzf --zsh)"

# Give zsh-interactive-cd ownership of Tab
bindkey '^I' zic-completion
eval "$(zoxide init --cmd cd zsh)"

# Configure fzf
export FZF_DEFAULT_COMMAND="rg --files --follow --hidden --glob '!.git'"
export FZF_DEFAULT_OPTS="--highlight-line --info=inline-right --ansi --layout=reverse --border=none"
export FZF_CTRL_T_OPTS="--preview='less {}' --height=100% --bind shift-up:preview-page-up,shift-down:preview-page-down"

# Completion styling
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' menu no
zstyle ':fzf-tab:*' use-fzf-default-opts yes
# zstyle ':fzf-tab:complete:cd:*' fzf-preview "ls --color=always \${realpath}"

#------------------------------------------------------------------------------
# Editor
#------------------------------------------------------------------------------
export EDITOR="nvim"
export VISUAL="nvim"
alias vim='nvim'

#------------------------------------------------------------------------------
# WIDGETS
#------------------------------------------------------------------------------

autoload -Uz edit-command-line
zle -N edit-command-line
bindkey '^x^e' edit-command-line

#------------------------------------------------------------------------------
# TMUX ALIASES
#------------------------------------------------------------------------------

# Sessions
alias tmls='tmux ls'
alias tmatt='tmux attach -t'
alias tmnew='tmux new -As'
alias tmkill='tmux kill-session -t'

# Attach / switch
alias tma='tmux attach'
alias tms='tmux switch-client -t'

# Kill
alias tmkillall='tmux kill-server'

#------------------------------------------------------------------------------
# REX ALIASES
#------------------------------------------------------------------------------

# Execute commands for the Debian Homelab server
alias rxhl='rex -S homelab'

#------------------------------------------------------------------------------
# DOCKER
#------------------------------------------------------------------------------
alias dps='sudo docker ps'            # List all containers (running)
alias dpst='sudo docker ps --format "table {{.Names}}\t{{.State}}\t{{.Status}}\t{{.Ports}}" | (sed -u 1q; sort)'
alias dpsa='sudo docker ps -a'        # LIst all containers (running and stopped)
alias dpss='sudo docker ps -a --format "table {{.Names}}\t{{.State}}\t{{.Status}}\t{{.Ports}}" | (sed -u 1q; sort)'
alias ddf='sudo docker system df'     # Show Docker disk usage for containers, images, and volumes
alias dexec='sudo docker exec -it'    # Execute command in running container (interactive mode)
alias dkomodo='sudo docker compose --env-file compose.env -f mongo.compose.yaml'

# Docker Logs and Monitoring
alias dlogs='sudo docker logs -tf --tail="50"'
alias dlogsize='sudo du -ch $(sudo docker isnpect --format '{{.LogPath}}''
alias dips='sudo docker ps -q | xargs -n 1 sudo docker inspect -f '{{.Name}}%tab%{{range .NetworkSettings.Networks}}{{.IPAddress}}%tab%{{end}}''

# Docker Container Management
alias dstop='sudo docker stop'
alias dstopall='sudo docker stop $(sudo docker ps -aq)'
alias drm='sudo docker rm $(sudo docker ps -a -q)'

# Docker Cleanup and Maintenance
alias dprunevol='sudo docker volume prune'
alias dprunesys='sudo docker system prune -a'
alias ddelimages='sudo docker rmi $(sudo docker images -q)'
alias derase='dstopall ; drm ; ddelimages ; dprunevol ; dprunesys'
alias dprune='ddelimages ; dprunevol ; dprunesys'

#------------------------------------------------------------------------------
# SYSTEM ADMINISTRATION
#------------------------------------------------------------------------------

# File System Navigation
alias cd..='cd ..'      # Fix common typo of cd.. instead of cd ..
alias ..='cd ..'        # Move up one directory level
alias ...='cd ../..'    # Move up two directory levels
alias .3='cd ../../..'  # Move up three directory levels
alias .4='cd ../../../..'  # Move up four directory levels
alias .5='cd ../../../../..'  # Move up five directory levels
alias up='cd ..'        # Alternative way to move up one directory
alias back='cd -'       # Return to previous directory (toggles between last two directories)
alias home='cd ~'       # Navigate to home directory
alias c='clear'         # Clear terminal contents
alias cdh='cd /home/sbrazo/docker' # Navigate to the Docker folder
alias cdda='cd /home/sbrazo/docker/data' # Navigate to the Data folder
alias cdst='cd /home/sbrazo/docker/stacks' # Navigate to the Stacks folder
alias cdse='cd /home/sbrazo/docker/secrets' # Navigate to the Stacks folder

alias venv='source .venv/bin/activate'
alias lg='lazygit'

#------------------------------------------------------------------------------
# GLOBAL ALIASES
#------------------------------------------------------------------------------
alias -g C='| pbcopy'

#------------------------------------------------------------------------------
# MODERN CLI REPLACEMENTS
#------------------------------------------------------------------------------
alias ff='fastfetch'

alias ls='eza --icons=auto'
alias ll='eza -lh --icons --git'
alias la='eza -lah --icons --git'
alias tree='eza --tree --icons --level'
compdef eza=ls

# Better cat (batcat on Ubuntu)
if command -v bat >/dev/null 2>&1; then
  alias cat='bat'
elif command -v batcat >/dev/null 2>&1; then
  alias bat='batcat'
  alias cat='batcat'
fi

if command -v fdfind >/dev/null 2>&1; then
  alias fd='fdfind'
fi

alias grep='rg --color=auto'
alias df='df -h'
alias diff='diff --color=auto'

# Universal aliases
alias mkdir='mkdir -pv'      # Create parent directories as needed, verbose output
alias cp='cp -iv'      # Interactive and verbose copy
alias mv='mv -iv'      # Interactive and verbose move

# Quick Configuration Edits
alias reload='source ~/.zshrc'      # Reload bash configuration
alias hosts='nvim /etc/hosts'      # Edit hosts file
alias vimrc='nvim ~/.vimrc'      # Edit default vim configuration file
alias zshrc='nvim ~/.zshrc'      # Edit bash configuration file
alias sshconfig='nvim ~/.ssh/config'

#------------------------------------------------------------------------------
# PAGER
#------------------------------------------------------------------------------

if command -v bat >/dev/null 2>&1; then
  export MANPAGER="bat -l man -p"
elif command -v batcat >/dev/null 2>&1; then
  export MANPAGER="batcat -l man -p"
fi

#------------------------------------------------------------------------------
# CUSTOM zsh-interactive-cd PREVIEW
#------------------------------------------------------------------------------

if (( $+commands[gls] )); then
  ZSH_LS="gls"
else
  ZSH_LS="ls"
fi

_zic_complete() {
  setopt localoptions nonomatch
  local l matches fzf tokens base fzf_bindings preview_cmd

  l=$(_zic_list_generator $@)

  if [ -z "$l" ]; then
    zle ${__zic_default_completion:-expand-or-complete}
    return
  fi

  fzf=$(__zic_fzf_prog)
  fzf_bindings=$(__zic_fzf_bindings)

  # Determine the base directory being completed.
  base="${(Q)@[-1]}"

  # Normalize the base directory.
  if [[ "$base" != */ ]]; then
    if [[ "$base" == */* ]]; then
      base="$(dirname -- "$base")"
      [[ ${base[-1]} != / ]] && base="$base/"
    else
      base=""
    fi
  fi

  # Build the preview command using the actual base path.
  if [[ -n "$base" ]]; then
    preview_cmd="$ZSH_LS --color=always --group-directories-first ${(q)base}"'{}'
  else
    preview_cmd="$ZSH_LS --color=always --group-directories-first "'{}'
  fi

  if [ $(echo $l | wc -l) -eq 1 ]; then
    matches=${(q)l}
  else
    matches=$(echo $l \
      | FZF_DEFAULT_OPTS="--height ${FZF_TMUX_HEIGHT:-40%} \
        --reverse $FZF_DEFAULT_OPTS $FZF_COMPLETION_OPTS \
        --bind '${fzf_bindings}'" \
        ${=fzf} \
        --preview "$preview_cmd" \
        --preview-window=right,40% \
        --bind 'ctrl-b:preview-page-up,ctrl-f:preview-page-down' \
      | while read -r item; do
          echo -n "${(q)item} "
        done)
  fi

  matches=${matches% }

  if [ -n "$matches" ]; then
    tokens=(${(z)LBUFFER})

    LBUFFER="${tokens[1]} "

    if [ -n "$base" ]; then
      base="${(q)base}"

      if [ "${tokens[2][1]}" = "~" ]; then
        base="${base/#$HOME/~}"
      fi

      LBUFFER="${LBUFFER}${base}"
    fi

    LBUFFER="${LBUFFER}${matches}/"
  fi

  zle redisplay
  typeset -f zle-line-init >/dev/null && zle zle-line-init
}

#------------------------------------------------------------------------------
# CUSTOM FUNCTIONS
#------------------------------------------------------------------------------

# Define a helper function to open and disown apps
launch() {
  "$@" >/dev/null 2>&1 &!
}

# Find files/directories in the current directory only
findfile() {
    find "$1" -maxdepth 1 -type f -name "$2" -print | sort
}

finddir() {
    find "$1" -maxdepth 1 -type d -name "$2" -print
}

# Find files/directories recursively
findfileR() {
    find "$1" -type f -name "$2" -print | sort
}

finddirR() {
    find "$1" -type d -name "$2" -print
}

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

function y() {
	local tmp cwd; tmp="$(mktemp -t "yazi-cwd.XXXXXX")"
	command yazi "$@" --cwd-file="$tmp"
	IFS= read -r -d '' cwd < "$tmp"
	[ "$cwd" != "$PWD" ] && [ -d "$cwd" ] && builtin cd -- "$cwd" || builtin true
	command rm -f -- "$tmp"
}


[[ -f "$HOME/.local/bin/env" ]] && source "$HOME/.local/bin/env"
