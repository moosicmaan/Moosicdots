## Path section
# Set $PATH if ~/.local/bin exist
if [ -d "$HOME/.local/bin" ]; then
    export PATH=$HOME/.local/bin:$PATH
fi

eval "$(starship init zsh)"
function set_win_title(){
    echo -ne "\033]0; $USER@$HOST:${PWD/$HOME/~} \007"
}
precmd_functions+=(set_win_title)


## Plugins section: Enable fish style features
# Use syntax highlighting
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# Use autosuggestion
source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh

# Use history substring search
source /usr/share/zsh/plugins/zsh-history-substring-search/zsh-history-substring-search.zsh

# Arch Linux command-not-found support, you must have package pkgfile installed
# https://wiki.archlinux.org/index.php/Pkgfile#.22Command_not_found.22_hook
[[ -e /usr/share/doc/pkgfile/command-not-found.zsh ]] && source /usr/share/doc/pkgfile/command-not-found.zsh


## Options section
setopt correct                                                  # Auto correct mistakes
setopt extendedglob                                             # Extended globbing. Allows using regular expressions with *
setopt nocaseglob                                               # Case insensitive globbing
setopt rcexpandparam                                            # Array expension with parameters
setopt nocheckjobs                                              # Don't warn about running processes when exiting
setopt numericglobsort                                          # Sort filenames numerically when it makes sense
setopt nobeep                                                   # No beep
setopt appendhistory                                            # Immediately append history instead of overwriting
setopt histignorealldups                                        # If a new command is a duplicate, remove the older one
setopt autocd nomatch                                           # if only directory path is entered, cd there.
setopt auto_pushd
setopt pushd_ignore_dups
setopt pushdminus

# Completion.
zstyle :compinstall filename '~/.config/zsh/.zshrc'
autoload -Uz compinit
compinit
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'       # Case insensitive tab completion
zstyle ':completion:*' rehash true                              # automatically find new executables in path
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"         # Colored completion (different colors for dirs/files/etc)
zstyle ':completion:*' completer _expand _complete _ignored _approximate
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


## Keys
# Use vim key bindings
bindkey -v

# [PageUp] - Up a line of history
if [[ -n "${terminfo[kpp]}" ]]; then
  bindkey -M emacs "${terminfo[kpp]}" up-line-or-history
  bindkey -M viins "${terminfo[kpp]}" up-line-or-history
  bindkey -M vicmd "${terminfo[kpp]}" up-line-or-history
fi
# [PageDown] - Down a line of history
if [[ -n "${terminfo[knp]}" ]]; then
  bindkey -M emacs "${terminfo[knp]}" down-line-or-history
  bindkey -M viins "${terminfo[knp]}" down-line-or-history
  bindkey -M vicmd "${terminfo[knp]}" down-line-or-history
fi

# Start typing + [Up-Arrow] - fuzzy find history forward
if [[ -n "${terminfo[kcuu1]}" ]]; then
  autoload -U up-line-or-beginning-search
  zle -N up-line-or-beginning-search

  bindkey -M emacs "${terminfo[kcuu1]}" up-line-or-beginning-search
  bindkey -M viins "${terminfo[kcuu1]}" up-line-or-beginning-search
  bindkey -M vicmd "${terminfo[kcuu1]}" up-line-or-beginning-search
fi
# Start typing + [Down-Arrow] - fuzzy find history backward
if [[ -n "${terminfo[kcud1]}" ]]; then
  autoload -U down-line-or-beginning-search
  zle -N down-line-or-beginning-search

  bindkey -M emacs "${terminfo[kcud1]}" down-line-or-beginning-search
  bindkey -M viins "${terminfo[kcud1]}" down-line-or-beginning-search
  bindkey -M vicmd "${terminfo[kcud1]}" down-line-or-beginning-search
fi

# [Home] - Go to beginning of line
if [[ -n "${terminfo[khome]}" ]]; then
  bindkey -M emacs "${terminfo[khome]}" beginning-of-line
  bindkey -M viins "${terminfo[khome]}" beginning-of-line
  bindkey -M vicmd "${terminfo[khome]}" beginning-of-line
fi
# [End] - Go to end of line
if [[ -n "${terminfo[kend]}" ]]; then
  bindkey -M emacs "${terminfo[kend]}"  end-of-line
  bindkey -M viins "${terminfo[kend]}"  end-of-line
  bindkey -M vicmd "${terminfo[kend]}"  end-of-line
fi

# [Shift-Tab] - move through the completion menu backwards
if [[ -n "${terminfo[kcbt]}" ]]; then
  bindkey -M emacs "${terminfo[kcbt]}" reverse-menu-complete
  bindkey -M viins "${terminfo[kcbt]}" reverse-menu-complete
  bindkey -M vicmd "${terminfo[kcbt]}" reverse-menu-complete
fi

# [Backspace] - delete backward
bindkey -M emacs '^?' backward-delete-char
bindkey -M viins '^?' backward-delete-char
bindkey -M vicmd '^?' backward-delete-char
# [Delete] - delete forward
if [[ -n "${terminfo[kdch1]}" ]]; then
  bindkey -M emacs "${terminfo[kdch1]}" delete-char
  bindkey -M viins "${terminfo[kdch1]}" delete-char
  bindkey -M vicmd "${terminfo[kdch1]}" delete-char
else
  bindkey -M emacs "^[[3~" delete-char
  bindkey -M viins "^[[3~" delete-char
  bindkey -M vicmd "^[[3~" delete-char

  bindkey -M emacs "^[3;5~" delete-char
  bindkey -M viins "^[3;5~" delete-char
  bindkey -M vicmd "^[3;5~" delete-char
fi

typeset -g -A key
if (( ${+terminfo[smkx]} && ${+terminfo[rmkx]} )); then
	autoload -Uz add-zle-hook-widget
	function zle_application_mode_start { echoti smkx }
	function zle_application_mode_stop { echoti rmkx }
	add-zle-hook-widget -Uz zle-line-init zle_application_mode_start
	add-zle-hook-widget -Uz zle-line-finish zle_application_mode_stop
fi

# Control Left - go back a word
key[Control-Left]="${terminfo[kLFT5]}"
if [[ -n "${key[Control-Left]}"  ]]; then
	bindkey -M emacs "${key[Control-Left]}"  backward-word
	bindkey -M viins "${key[Control-Left]}"  backward-word
	bindkey -M vicmd "${key[Control-Left]}"  backward-word
fi

# Control Left - go forward a word
key[Control-Right]="${terminfo[kRIT5]}"
if [[ -n "${key[Control-Right]}" ]]; then
	bindkey -M emacs "${key[Control-Right]}" forward-word
	bindkey -M viins "${key[Control-Right]}" forward-word
	bindkey -M vicmd "${key[Control-Right]}" forward-word
fi

# Alt Left - go back a word
key[Alt-Left]="${terminfo[kLFT3]}"
if [[ -n "${key[Alt-Left]}"  ]]; then
	bindkey -M emacs "${key[Alt-Left]}"  backward-word
	bindkey -M viins "${key[Alt-Left]}"  backward-word
	bindkey -M vicmd "${key[Alt-Left]}"  backward-word
fi

# Control Right - go forward a word
key[Alt-Right]="${terminfo[kRIT3]}"
if [[ -n "${key[Alt-Right]}" ]]; then
	bindkey -M emacs "${key[Alt-Right]}" forward-word
	bindkey -M viins "${key[Alt-Right]}" forward-word
	bindkey -M vicmd "${key[Alt-Right]}" forward-word
fi

# -----------------------------------------------------
# USEFUL ALIASES
# -----------------------------------------------------
# Replace ls with eza (eza)
if command -v eza >/dev/null 2>&1; then
    alias ls='eza -ah -F --group-directories-first'                              # add colors and file type extensions
    alias lw='eza -xah -F --group-directories-first'                             # wide listing format
    alias ll='eza -lh -F --group-directories-first'                              # long listing format
    alias la='eza -Alh --group-directories-first --git-repos'                    # show hidden files long format
    alias lm='eza -alh --group-directories-first | more'                         # pipe through 'more'
    alias lT='eza -aTh  --color=always --group-directories-first --icons | more' # tree listing
    alias lr='eza -lRh --group-directories-first | more'                         # recursive ls
    alias labc='eza -lah --sort=name'                                            # sort by alphabetical
    alias lx='eza -lXBh --sort=extension'                                        # sort by extension
    alias lk='eza -lSrh --sort=size '                                            # sort by size
    alias lc='eza -Alh --changed --sort=changed'                                 # sort by change time
    alias lu='eza -Alh --accessed --sort=accessed'                               # sort by access time
    alias ld='eza -Alh --sort=date'                                              # sort by date
    alias lf="eza -ah --color=always --follow-symlinks --only-files --icons"     # only files
    alias ldir="eza -ah --color=always --follow-symlinks --only-dirs --icons"    # only directories
    alias lla='eza -aAlh --group-directories-first .*'                           # only Hidden Files recursive long
    alias lls='eza -aAh --group-directories-first .*'                            # Only Hidden Files recursive
    alias l.='eza -aldh --group-directories-first .*'                            # only Dotfiles/dirs
else
    alias la='ls -Alh'                # show hidden files
    alias ls='ls -aFh --color=always' # add colors and file type extensions
    alias lx='ls -lXBh'               # sort by extension
    alias lk='ls -lSrh'               # sort by size
    alias lc='ls -ltcrh'              # sort by change time
    alias lu='ls -lturh'              # sort by access time
    alias lr='ls -lRh'                # recursive ls
    alias ld='ls -ltrh'               # sort by date
    alias lm='ls -alh |more'          # pipe through 'more'
    alias lw='ls -xAh'                # wide listing format
    alias ll='ls -Fls'                # long listing format
    alias labc='ls -lap'              # alphabetical sort
    alias lf="ls -l | egrep -v '^d'"  # files only
    alias ldir="ls -l | egrep '^d'"   # directories only
    alias lla='ls -Al'                # List and Hidden Files
    alias las='ls -A'                 # Hidden Files
    alias lls='ls -l'                 # List
    alias le='tree -aC'               # tree listing
    alias l.='ls -ald .*'             # show only dotfiles
fi

# Replace some more things with better alternatives
if command -v bat >/dev/null 2>&1; then
    alias cat='bat --style header --style snip --style changes --style header'
    # Use bat for man pages
    export MANPAGER="sh -c 'col -bx | bat -l man -p'"
    # export MANROFFOPT=-c
fi
# use paru instead of yay to as a aur-helper
[ ! -x /usr/bin/yay ] && [ -x /usr/bin/paru ] && alias yay='paru'

alias dir='dir --color=auto'
alias vdir='vdir --color=auto'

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
alias rmpkg="sudo pacman -Rdd"
alias psmem='ps auxf | sort -nr -k 4'
alias psmem10='ps auxf | sort -nr -k 4 | head -10'
alias upd='/usr/bin/garuda-update'
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias .....='cd ../../../..'
alias ......='cd ../../../../..'
# cd into the old directory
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

# Show all logs in /var/log
alias logs="sudo find /var/log -type f -exec file {} \; | \
            grep 'text' | cut -d' ' -f1 | sed -e's/:$//g' | \
            grep -v '[0-9]$' | xargs tail -f"

# Get the error messages from journalctl
alias jctl="journalctl -p 3 -xb"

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

# Get the error messages from journalctl
alias jctl="journalctl -p 3 -xb"

# Recent installed packages
alias rip="expac --timefmt='%Y-%m-%d %T' '%l\t%n %v' | sort | tail -200 | nl | less"


# >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
# JDB --->
# -----------------------------------------------------

# -----------------------------------------------------
# Binds
# -----------------------------------------------------
# bind '"<key>": <command>'
bindkey "^N" "nf"
# bind -x '"\C-\A-n":nf'
bindkey "^L" "clear"
# bind -x '"\C-A-l":clear'
bindkey "^Y" "yy"
# bind -x '"\C-\A-y":yy'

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
# my_font=ter-u22b.psf.gz
# my_font=LatGrkCyr-12x22.psfu.gz
# font_directory=/usr/share/kbd/consolefonts
if [[ $DISPLAY == "" ]]; then
    setfont "HackNerdFontMonoBold16"
    # setfont $font_directory/$my_font
    # echo " > Font set to: $font_directory/$my_font"
    clear
    fastfetch
fi

# -----------------------------------------------------
# Aliases
# -----------------------------------------------------
# My aliases and prompts - not using starship in bash.
# IP address lookup
alias whatsmyip="~/.config/.scripts/ut-whatsmyip"
# The new way to start hyprland in a tty,,,,I think...
alias hypr="start-hyprland"
# alias vim="nvim"
alias vi="vim"
# alias ec="emacsclient -c -a 'emacs' &"
alias config="cd /mnt/data/moosicmaan/CONFIG/ && bash -c 'nvim'"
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

# -----------------------------------------------------
# Helper Applications
# -----------------------------------------------------
# Zoxide, a better cd
if command -v zoxide >/dev/null 2>&1; then
    eval "$(zoxide init zsh)"
    # alias cd='__zoxide_z;pwd;ls'
    # alias cdi='__zoxide_zi;pwd;ls'
    alias cd='__zoxide_z'
    alias cdi='__zoxide_zi'
fi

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
        nvim $(ff)
    }
    zle -N nf
fi

# Load Mcfly
export MCFLY_FUZZY=true
export MCFLY_RESULTS=20
export MCFLY_INTERFACE_VIEW=BOTTOM
export MCFLY_RESULTS_SORT=LAST_RUN
eval "$(mcfly init zsh)"
eval "$(mcfly-fzf init zsh)"

## Run neofetch
# fastfetch
# -----------------------------------------------------
# <--- JDB
# <<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
