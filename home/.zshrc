# ============================
# ZSHRC
# ============================

# IDEMPOTENCY GUARD: Prevents infinite recursion loops (especially for syntax highlighting/autosuggest)
if [[ -z "$ZSHRC_LOADED" ]]; then
    ZSHRC_LOADED=1

    # ----------------------------
    # PATH & ENVIRONMENT
    # ----------------------------
    # Initialize PATH array as unique to prevent bloating on multiple sources
    typeset -gU path

    if [[ -f "/opt/homebrew/bin/brew" ]]; then
        eval "$(/opt/homebrew/bin/brew shellenv)"
    elif [[ -f "/usr/local/bin/brew" ]]; then
        eval "$(/usr/local/bin/brew shellenv)"
    fi

    # Define custom bins in a clean list (replaces redundant string concatenation)
    path=(
        "$HOME/.local/bin"
        "$HOME/bin"
        "/opt/homebrew/opt/openjdk@21/bin"
        $path
    )
    export PATH
    export JAVA_HOME="/opt/homebrew/opt/openjdk@21/libexec/openjdk.jdk/Contents/Home"

    export EDITOR="nvim"
    export VISUAL="nvim"

    # ----------------------------
    # ANTIDOTE PLUGIN MANAGER
    # ----------------------------
    ANTIDOTE_ZSH="$HOMEBREW_PREFIX/opt/antidote/share/antidote/antidote.zsh"
    [[ ! -f "$ANTIDOTE_ZSH" ]] && ANTIDOTE_ZSH="$HOME/.antidote/antidote.zsh"

    if [[ -f "$ANTIDOTE_ZSH" ]]; then
        source "$ANTIDOTE_ZSH"
        # Regenerate plugins if .txt is newer than .zsh
        if [[ ! -f "$HOME/.zsh_plugins.zsh" || "$HOME/.zsh_plugins.txt" -nt "$HOME/.zsh_plugins.zsh" ]]; then
            antidote bundle < "$HOME/.zsh_plugins.txt" > "$HOME/.zsh_plugins.zsh"
        fi
    fi

    # ----------------------------
    # COMPLETION
    # ----------------------------
    # Add custom completions folder to fpath BEFORE compinit
    fpath=(~/.zsh.d/completions $fpath)

    # Speed up completions by caching them
    zstyle ':completion:*' use-cache on
    zstyle ':completion:*' cache-path "${XDG_CACHE_HOME:-$HOME/.cache}/zsh/zcompcache"

    # fzf-tab & UI configuration
    zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
    zstyle ':completion:*' fzf-tab true
    zstyle ':completion:*:git-checkout:*' sort false
    zstyle ':completion:*:descriptions' format '[%d]'
    # Group results by type (e.g. Commands, Files, Aliases)
    zstyle ':completion:*' group-name ''
    zstyle ':fzf-tab:*' group-colors $'\033[32m' $'\033[33m' $'\033[35m' $'\033[31m' $'\033[36m' $'\033[34m'

    # Case-insensitive completion
    zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}' 'r:|[._-]=* r:|=*' 'l:|=* r:|=*'

    ZCOMPDUMP="${XDG_CACHE_HOME:-$HOME/.cache}/zsh/.zcompdump"
    mkdir -p "$(dirname "$ZCOMPDUMP")"

    autoload -Uz compinit
    # Only refresh zcompdump once a day to keep shell fast
    if [[ -n "$ZCOMPDUMP(#qN.m-1)" ]]; then
        compinit -C -d "$ZCOMPDUMP"
    else
        compinit -d "$ZCOMPDUMP"
    fi

    # Load Antidote bundle AFTER compinit so fzf-tab hooks in correctly
    [[ -f "$HOME/.zsh_plugins.zsh" ]] && source "$HOME/.zsh_plugins.zsh"

    # ----------------------------
    # HISTORY SETTINGS
    # ----------------------------
    HISTFILE=~/.zsh_history
    HISTSIZE=50000
    SAVEHIST=50000
    setopt EXTENDED_HISTORY INC_APPEND_HISTORY SHARE_HISTORY \
           HIST_IGNORE_ALL_DUPS HIST_REDUCE_BLANKS HIST_IGNORE_SPACE \
           HIST_VERIFY AUTO_CD NO_BEEP

    # ----------------------------
    # KEYBINDINGS
    # ----------------------------
    bindkey -v  # vi mode

    # Mode Indicator (Normal/Insert)
    zle-keymap-select() {
        RPROMPT=$([[ $KEYMAP == vicmd ]] && echo '%F{green}[N]%f' || echo '')
        zle reset-prompt
    }
    zle -N zle-keymap-select

    # History search
    bindkey '^[[A' history-substring-search-up
    bindkey '^[[B' history-substring-search-down

    # FZF history widget (Ctrl+R)
    if command -v fzf >/dev/null; then
        _fzf_history_widget() {
            BUFFER=$(fc -rl 1 | fzf --tac --reverse --height 40% --border | sed 's/^ *[0-9]* *//')
            CURSOR=$#BUFFER
            zle reset-prompt
        }
        zle -N fh _fzf_history_widget
        bindkey '^r' fh
    fi

    # ----------------------------
    # ALIASES & FUNCTIONS
    # ----------------------------
    alias ..='cd ..'
    alias gs='git status'
    alias g='git'

    if command -v eza >/dev/null; then
        alias ls='eza -1 --color=always --group-directories-first --icons=auto'
        alias lg='eza --color=always --group-directories-first --icons=auto'
        alias ll='eza -la --icons=auto --octal-permissions --group-directories-first'
        alias l='eza -bF --header --git --color=always --group-directories-first --icons=auto'
        alias llm='eza -lb --header --git --sort=modified --color=always --group-directories-first --icons=auto'
        alias la='eza --long --all --group --group-directories-first'
        alias lx='eza -lbhHigUmuSa@ --time-style=long-iso --git --color-scale --color=always --group-directories-first --icons=auto'
        alias lt='eza --tree --level=2 --color=always --group-directories-first --icons=auto'
        alias l.="eza -a | grep -E '^\.'"
    else
        alias ls='command ls -1G'
        alias lg='command ls -CG'
        alias ll='command ls -lah'
        alias l='command ls -F'
    fi

    nano() {
        read -q "REPLY?Did you mean nvim? [Y/n] " || REPLY=y
        echo
        [[ "$REPLY" =~ ^[Yy]?$ ]] && nvim "$@" || /usr/bin/nano "$@"
    }

    # ----------------------------
    # PROMPT & TOOLS (Load after compinit)
    # ----------------------------
    command -v starship >/dev/null && eval "$(starship init zsh)"
    command -v zoxide   >/dev/null && eval "$(zoxide init zsh)"

    # ----------------------------
    # LOCAL, UNTRACKED CONFIG
    # ----------------------------
    # Anything work-specific goes here. This file is NOT in the repo.
    [[ -f "$HOME/.zshrc.local" ]] && source "$HOME/.zshrc.local"

fi # End of ZSHRC_LOADED guard
