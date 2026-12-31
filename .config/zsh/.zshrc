# =====================================================
# -----------------------------------------------------
# ZSH SHELL CONFIGURATION
#    Jason Bradberry (2026)
# -----------------------------------------------------
# =====================================================

# -----------------------------------------------------
# KEYS
# -----------------------------------------------------
# Use vim key bindings
bindkey -v

# Vim mode cursor configuration
# Default cursor: vertical bar
function zle-keymap-select {
    case $KEYMAP in
    vicmd)
        echo -ne '\e[2 q' # Block cursor
        ;;
    viins | main)
        echo -ne '\e[6 q' # Beam cursor
        ;;
    esac
}

# Restore cursor when returning to the shell prompt
function zle-line-init {
    echo -ne '\e[6 q'
}

zle -N zle-keymap-select
zle -N zle-line-init

# -----------------------------------------------------
# PLUGINS
# -----------------------------------------------------
eval "$(starship init zsh)"

function set_win_title() {
    echo -ne "\033]0; $USER@$HOST:${PWD/$HOME/~} \007"
}
precmd_functions+=(set_win_title)

# History substring search
source /usr/share/zsh/plugins/zsh-history-substring-search/zsh-history-substring-search.zsh

# # Autocomplete
# source /usr/share/zsh/plugins/zsh-autocomplete/zsh-autocomplete.plugin.zsh

# Autosuggestions
source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh

# Syntax highlighting MUST be loaded last
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# Arch Linux command-not-found support, you must have package pkgfile installed
# https://wiki.archlinux.org/index.php/Pkgfile#.22Command_not_found.22_hook
[[ -e /usr/share/doc/pkgfile/command-not-found.zsh ]] && source /usr/share/doc/pkgfile/command-not-found.zsh

# -----------------------------------------------------
# -----------------------------------------------------
## Options section
setopt nobeep                 # No beep
setopt correct                # Auto correct mistakes
setopt nocaseglob             # Case insensitive globbing
setopt extendedglob           # Extended globbing. Allows using regular expressions with *
setopt rcexpandparam          # Array expension with parameters
setopt nocheckjobs            # Don't warn about running processes when exiting
setopt numericglobsort        # Sort filenames numerically when it makes sense
setopt autocd nomatch         # if only directory path is entered, cd there.
setopt auto_pushd             # Push the previous directory onto the directory stack.
setopt pushd_ignore_dups      # Avoid duplicate entries in the directory stack.
setopt pushd_minus            # Exchange the meanings of + and - in stack indices.
setopt interactive_comments   # Allow comments in interactive shells.
setopt auto_list              # List choices after an ambiguous completion.
setopt appendhistory          # Immediately append history instead of overwriting
setopt extended_history       # Save timestamps and command durations.
setopt histignorealldups      # If a new command is a duplicate, remove the older one
setopt sharehistory           # Import and append commands across active sessions.
setopt hist_find_no_dups      # Do not display an entry already found in a search.
setopt hist_ignore_space      # Do not record commands that start with a space.
setopt hist_reduce_blanks     # Remove extra blanks from stored commands.
setopt hist_ignore_dups       # Do not record an entry identical to the previous one.
setopt hist_expire_dups_first # Expire duplicates first when trimming history.

# -----------------------------------------------------
# Completion
# -----------------------------------------------------
autoload -Uz compinit
compinit
zstyle :compinstall filename '~/.config/zsh/.zshrc'

zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'
zstyle ':completion:*' rehash true
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' completer _expand _complete _ignored _approximate _files
zstyle ':completion:*' menu select
zstyle ':completion:*' select-prompt '%SScrolling active: current selection at %p%s'
zstyle ':completion:*:descriptions' format '%U%F{cyan}%d%f%u'

# Speed up completions
zstyle ':completion:*' accept-exact '*(N)'
zstyle ':completion:*' use-cache on
zstyle ':completion:*' cache-path ~/.cache/zcache

# automatically load bash completion functions
autoload -U +X bashcompinit && bashcompinit

HISTFILE=~/.config/zsh/.zhistory
HISTSIZE=50000
SAVEHIST=10000

# -----------------------------------------------------
# USEFUL ALIASES
# -----------------------------------------------------
# Replace ls with eza (eza)
if command -v eza >/dev/null 2>&1; then
    # add colors and file type extensions
    alias ls='eza -ah -F --group-directories-first'
    # wide listing format
    alias lw='eza -xah -F --group-directories-first'
    # long listing format
    alias ll='eza -lhg -F --group-directories-first'
    # show hidden files long format
    alias la='eza -Alhg --group-directories-first --git-repos'
    # only Dotfiles/dirs
    alias l.='eza -aldhg --group-directories-first .*'
    # pipe through 'more'
    alias lm='eza -alhg --group-directories-first | more'
    # tree listing
    alias lT='eza -aTh --color=always --group-directories-first --icons | more'
    # recursive ls
    # alias lr='eza -lRhg --group-directories-first | more'
    alias lr='eza -aAlhg --group-directories-first --follow-symlinks *'
    # sort by alphabetical
    alias labc='eza -lahg --sort=name'
    # sort by extension
    alias lx='eza -lXBhg --sort=extension'
    # sort by size
    alias lk='eza -lSrhg --sort=size'
    # sort by change time
    alias lc='eza -Alhg --changed --sort=changed'
    # sort by access time
    alias lu='eza -Alhg --accessed --sort=accessed'
    # sort by date modified
    alias ld='eza -Alhg --sort=date'
    # only files
    alias lf="eza -ah --color=always --follow-symlinks --only-files --icons"
    # only directories
    alias ldir="eza -ah --color=always --follow-symlinks --only-dirs --icons"
    # only Hidden Files recursive long
    alias lla='eza -aAlhg --group-directories-first --follow-symlinks .*'
    # Only Hidden Files recursive
    alias lls='eza -aAhg --group-directories-first --follow-symlinks .*'
else
    alias la='ls -Alhg --color=always' # show hidden files
    alias ls='ls -aFh --color=always'  # add colors and file type extensions
    alias lx='ls -lXBh'                # sort by extension
    alias lk='ls -lSrh'                # sort by size
    alias lc='ls -ltcrh'               # sort by change time
    alias lu='ls -lturh'               # sort by access time
    alias lr='ls -lRh'                 # recursive ls
    alias ld='ls -ltrh'                # sort by date
    alias lm='ls -alh |more'           # pipe through 'more'
    alias lw='ls -xAh'                 # wide listing format
    alias ll='ls -Fls'                 # long listing format
    alias lf="ls -l | egrep -v '^d'"   # files only
    alias ldir="ls -l | egrep '^d'"    # directories only
    alias lla='ls -Al'                 # List and Hidden Files
    alias las='ls -A'                  # Hidden Files
    alias lls='ls -l'                  # List
    alias le='tree -aC'                # tree listing
    alias l.='ls -ald .*'              # show only dotfiles
fi

# Replace some more things with better alternatives
if command -v bat >/dev/null 2>&1; then
    alias cat='bat --style header --style snip --style changes --style header'
    # Use bat for man pages
    export MANPAGER="sh -c 'col -bx | bat -l man -p'"
    export MANROFFOPT=-c
fi
# use paru instead of yay to as a aur-helper
[ ! -x /usr/bin/yay ] && [ -x /usr/bin/paru ] && alias yay='paru'

# Common use
alias ps='ps auxf'
alias less='less -R -C'
alias grubup="sudo update-grub"
alias mkdir='mkdir -p'
alias cp='cp -i'
alias mv='mv -i'
alias rm='rm -i'
alias tarnow='tar -azcf '
alias untar='tar -zxvf '
alias wget='wget -c '
alias psmem='ps auxf | sort -nr -k 4'
alias psmem10='ps auxf | sort -nr -k 4 | head -10'
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias .....='cd ../../../..'
alias ......='cd ../../../../..'
# cd into the old directory like "cd -"
alias bd='cd "$OLDPWD"'
alias dir='dir --color=auto'
alias vdir='vdir --color=auto'
alias hw='hwinfo --short'
alias ip='ip -color'
alias hl='rg --passthru'

if command -v ugrep >/dev/null 2>&1; then
    alias grep='ugrep --color=auto'
    alias fgrep='ugrep -F --color=auto'
    alias egrep='ugrep -E --color=auto'
fi

# Alias's to show disk space and space used in a folder
alias diskspace="du -S | sort -n -r |more"
alias folders='du -h --max-depth=1'
alias folderssort='find . -maxdepth 1 -type d -print0 | \
                   xargs -0 du -sk | sort -rn'
alias tree='tree -CAhF --dirsfirst'
alias treed='tree -CAFd'
alias mountedinfo='df -hT'
alias paths='echo "$PATH" | tr : "\n" | sort'

# Show all logs in /var/log
alias logs="sudo find /var/log -type f -exec file {} \; | \
            grep 'text' | cut -d' ' -f1 | sed -e's/:$//g' | \
            grep -v '[0-9]$' | xargs tail -f"

# Get the error messages from journalctl
alias jctl="journalctl -p 3 -xb"
alias pipupdate="python -m pip install --upgrade pip"
alias pipfreeze="pip freeze | cut -d= -f1 | xargs -n1 pip install --upgrade"
## PACMAN
# Get fastest mirrors
alias mirror="sudo reflector -f 30 -l 30 --number 10 --verbose --save /etc/pacman.d/mirrorlist"
alias mirrord="sudo reflector --latest 50 --number 20 --sort delay --save /etc/pacman.d/mirrorlist"
alias mirrors="sudo reflector --latest 50 --number 20 --sort score --save /etc/pacman.d/mirrorlist"
alias mirrora="sudo reflector --latest 50 --number 20 --sort age --save /etc/pacman.d/mirrorlist"
# Basically pacman -Syu with additional checks
alias upd='/usr/bin/garuda-update'
# Sort installed packages according to size in MB (expac must be installed)
alias big="expac -H M '%m\t%n' | sort -rh | nl | less"
# List amount of -git packages
alias gitpkgs='pacman -Q | grep -i "\-git" | wc -l'
alias fixpacman="sudo rm /var/lib/pacman/db.lck"
alias rmpkg="sudo pacman -Rsv"

# Help people new to Arch
alias apt='man pacman'
alias apt-get='man pacman'
alias please='sudo'
alias tb='nc termbin.com 9999'
alias helpme='cht.sh --shell'
alias pacdiff='sudo -H DIFFPROG=meld pacdiff'

# Cleanup orphaned packages
alias cleanup='sudo pacman -Rns $(pacman -Qtdq)'

# Recent installed packages
alias rip="expac --timefmt='%Y-%m-%d %T' '%l\t%n %v' | sort | tail -200 | nl | less"

# >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
# JDB ---> User Configs
# -----------------------------------------------------

# -----------------------------------------------------
# Binds
# -----------------------------------------------------
# bind '"<key>": <command>'
bindkey "^N" "nf"
# bind -x '"\C-\A-n":nf'
bindkey "^L" "clear-screen"
# bind -x '"\C-A-l":clear'
bindkey "^Y" "yy"
# bind -x '"\C-\A-y":yy'
# Restore DEL key functions
bindkey '\e[3~' delete-char
# Open buffer line in editor
autoload -Uz edit-command-line
zle -N edit-command-line
bindkey '^e' edit-command-line

# -----------------------------------------------------
# Functions
# -----------------------------------------------------
# Extracts any archive(s) (if unp isn't installed)
extract() {
    for archive in "$@"; do
        if [ -f "$archive" ]; then
            case $archive in
            *.tar.bz2) tar xvjf "$archive" ;;
            *.tar.gz) tar xvzf "$archive" ;;
            *.bz2) bunzip2 "$archive" ;;
            *.rar) rar x "$archive" ;;
            *.gz) gunzip "$archive" ;;
            *.tar) tar xvf "$archive" ;;
            *.tbz2) tar xvjf "$archive" ;;
            *.tgz) tar xvzf "$archive" ;;
            *.zip) unzip "$archive" ;;
            *.Z) uncompress "$archive" ;;
            *.7z) 7z x "$archive" ;;
            *) echo "don't know how to extract '$archive'..." ;;
            esac
        else
            echo "'$archive' is not a valid file!"
        fi
    done
}

# Changing the font if in TTY session
if [[ -t 0 && "$(tty)" == /dev/tty* ]]; then
    # my_font=ter-u22b.psf.gz
    # my_font=LatGrkCyr-12x22.psfu.gz
    my_font=LatGrkCyr-12x22.psfu.gz
    # my_font="gr737b-9x16-medieval.psfu.gz"
    font_directory="/usr/share/kbd/consolefonts"
    # setfont "HackNerdFontMonoBold16"
    setfont $font_directory/$my_font
    clear
    fastfetch
fi

# -----------------------------------------------------
# Aliases
# -----------------------------------------------------
# IP address lookup
alias whatsmyip="~/.config/.scripts/ut-whatsmyip"
alias hypr="start-hyprland"
# alias vim="nvim"
alias vi="vim"
config() {
    builtin cd /mnt/data/moosicmaan/CONFIG/ && nvim
}
# play local music and net radio
alias jam="~/.config/.scripts/rofi-beats"
# search/install/run blackarch packages - cli
alias black="~/.config/.scripts/ut-blackmenu"
# to help when system is opening sudoedit with graphical program
alias suedit="VISUAL= sudoedit"
# list the types of files in a directory or list
alias types='~/.config/.scripts/ut-filetypes'
alias lt='~/.config/.scripts/ut-filetypes'
# get the return codes for all parts of a pipe operation
alias pipes='echo "${PIPESTATUS[*]}"'
# open the network manager with the correct colortheme
alias nmtui='NEWT_COLORS_FILE="$HOME/.config/nmtui/palette" nmtui'
# search the env variables with rofi
alias renv='env | sort | rofi -dmenu -config ~/.config/rofi/config-wide.rasi -p "Search ENV"'
# standard gcc compile command
alias gccw="gcc -Wall -Wextra -Wpedantic -Werror -o "
# connect to codeberg through ssh
alias codeberg="ssh-add ~/.ssh/id_ed25519_codeberg"

# -----------------------------------------------------
# Helper Applications
# -----------------------------------------------------
# Zoxide, a better cd
if command -v zoxide >/dev/null 2>&1; then
    eval "$(zoxide init zsh)"
    alias cd='__zoxide_z'
    alias cdi='__zoxide_zi'
fi

# yazi file browser
if command -v yazi >/dev/null 2>&1; then
    yy() {
        local tmp cwd
        tmp="$(mktemp -t "yazi-cwd.XXXXXX")"
        command yazi "$@" --cwd-file="$tmp"
        IFS= read -r -d '' cwd <"$tmp"
        [ "$cwd" != "$PWD" ] && [ -d "$cwd" ] && builtin cd -- "$cwd" || builtin true
        command rm -f -- "$tmp"
    }
    zle -N yy
fi

# fzf fuzzy finder
if command -v fzf >/dev/null 2>&1; then
    # Set up fzf key bindings and fuzzy completion
    eval "$(fzf --zsh)"
    alias ff='fzf-tmux -w 75% -h 75% --reverse --scroll-off=3 --border=rounded \
          --border-label="╢ FZF Select ╟" --height=75% --margin=10%,5% \
          --preview "bat {}" --info=hidden --header="<TAB> for MULTI" \
          --color="dark,border:bright-cyan,header:italic:yellow,prompt:yellow" \
          --preview-window="right,border-double,50%" \
          --preview-label=" ~ Preview ~ " --prompt="FIND ▶ " \
          --pointer="→" --marker="*"'
    nf() {
        local selected
        selected="$(ff)" || return
        [[ -n "$selected" ]] && nvim -- "$selected"
    }
    zle -N nf
fi

# Load Mcfly history database
export MCFLY_FUZZY=true
export MCFLY_RESULTS=20
export MCFLY_INTERFACE_VIEW=BOTTOM
export MCFLY_RESULTS_SORT=LAST_RUN
eval "$(mcfly init zsh)"

# make mcfly use the fzf ui
eval "$(mcfly-fzf init zsh)"

# fastfetch

# SSH agent managed by systemd
# export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/ssh-agent.socket"
# -----------------------------------------------------
# <--- JDB
# <<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
