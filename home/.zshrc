# Completion
autoload -Uz compinit
compinit

zstyle ':completion:*' matcher-list '' 'm:{a-zA-Z}={A-Za-z}'
zstyle ':completion:*' menu select
zstyle ':completion:*' list-colors ''
# Automatically append / to directory completions
zstyle ':completion:*' special-dirs true
zstyle ':completion:*' file-patterns '%p(^-/):globbed-files' '*(-/):directories'

setopt AUTO_MENU
setopt COMPLETE_IN_WORD
setopt ALWAYS_TO_END
setopt PROMPT_SUBST

# Colors
autoload -Uz colors
colors

# Prompt: Agnoster
source ~/.config/zsh/colors.zsh

# Agnoster palette
AGNOSTER_DIR_BG="$ZSH_YELLOW"
AGNOSTER_DIR_FG="$ZSH_BG"

AGNOSTER_GIT_CLEAN_BG="$ZSH_GREEN"
AGNOSTER_GIT_CLEAN_FG="$ZSH_BG"

AGNOSTER_GIT_DIRTY_BG="$ZSH_ORANGE"
AGNOSTER_GIT_DIRTY_FG="$ZSH_BG"

source ~/.config/zsh/agnoster.zsh-theme

# History
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt HIST_IGNORE_DUPS
setopt SHARE_HISTORY

source ~/.config/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh


# Vim-style command history navigation
bindkey -v

autoload -Uz up-line-or-beginning-search
autoload -Uz down-line-or-beginning-search

zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search

# History search: match from beginning of command
bindkey -M viins '^[[A' history-beginning-search-backward
bindkey -M viins '^[[B' history-beginning-search-forward

bindkey -M vicmd '^[[A' history-beginning-search-backward
bindkey -M vicmd '^[[B' history-beginning-search-forward

# Vim keys: history navigation
bindkey -M vicmd 'k' history-beginning-search-backward
bindkey -M vicmd 'j' history-beginning-search-forward

export PATH="$HOME/.local/bin:$PATH"


#ANDROID STUDIO
export ANDROID_HOME="$HOME/Android/Sdk"
export PATH="$PATH:$ANDROID_HOME/platform-tools"
export PATH="$PATH:$ANDROID_HOME/emulator"
export PATH="$PATH:$ANDROID_HOME/cmdline-tools/latest/bin"


# ALIASES

alias ff='hyprctl dispatch '\''hl.dsp.window.fullscreen({ mode = "maximized", action = "unset" })'\'' &&
hyprctl dispatch '\''hl.dsp.window.float({ action = "enable" })'\'' &&
hyprctl dispatch '\''hl.dsp.window.resize({ x = 720, y = 233, relative = false })'\'' &&
fastfetch'

