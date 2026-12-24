#
# ~/.zshrc
#

# ╭──────────────────────────────────────────────────────────────────────────────────────────────────╮
# │ FUNCTIONS                                                                                        │
# ╰──────────────────────────────────────────────────────────────────────────────────────────────────╯

function git_current_branch() {
  git branch --show-current
}

function git_develop_branch() {
  command git rev-parse --git-dir &>/dev/null || return
  local branch
  for branch in dev devel development; do
    if command git show-ref -q --verify refs/heads/$branch; then
      echo $branch
      return
    fi
  done
  echo develop
}

function git_main_branch() {
  command git rev-parse --git-dir &>/dev/null || return
  local ref
  for ref in refs/{heads,remotes/{origin,upstream}}/{main,trunk,mainline,default}; do
    if command git show-ref -q --verify $ref; then
      echo ${ref:t}
      return
    fi
  done
  echo master
}

function zsh-backward-kill-word () {
  local WORDCHARS=''
  zle -f kill
  zle backward-kill-word
}

# ╭──────────────────────────────────────────────────────────────────────────────────────────────────╮
# │ ENVIRONMENT                                                                                      │
# ╰──────────────────────────────────────────────────────────────────────────────────────────────────╯

export HISTFILE=~/.zsh_history
export HISTFILESIZE=100000
export HISTSIZE=100000
export SAVEHIST=100000

export EDITOR="nvim"
export LANG="en_US.UTF-8"
export PAGER="less"
export SUDO_EDITOR="nvim"

[[ -n "$WAYLAND_DISPLAY" ]] && export GDK_BACKEND="wayland"
export QT_QPA_PLATFORM="wayland;xcb"

export ATUIN_CONFIG_DIR="$HOME/.local/share/dotfiles/atuin"
export ATUIN_THEME_DIR="$HOME/.local/share/dotfiles/atuin/themes"
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_CONFIG_HOME="$HOME/.config"
export XDG_STATE_HOME="$HOME/.local/state"
export XDG_CACHE_HOME="$HOME/.cache"
export XDG_CONFIG_DIRS="/etc/xdg"

export PATH="$HOME/.bun/bin:$PATH"
export PATH="$HOME/.local/bin:$PATH"

hash -d cfg="$HOME/.config"
hash -d dl="$HOME/Downloads"
hash -d docs="$HOME/Documents"
hash -d pics="$HOME/Pictures"
hash -d repos="$HOME/repos"
hash -d vids="$HOME/Videos"

# ╭──────────────────────────────────────────────────────────────────────────────────────────────────╮
# │ SOURCES                                                                                          │
# ╰──────────────────────────────────────────────────────────────────────────────────────────────────╯

fpath+=~/.zsh/zsh-completions
autoload -Uz compinit && compinit -u

for plugin in zsh-autosuggestions zsh-syntax-highlighting zsh-history-substring-search; do
  for plugin_dir in /usr/share/zsh/plugins /usr/share ~; do
    if [[ -f "$plugin_dir/$plugin/$plugin.zsh" ]]; then
      source "$plugin_dir/$plugin/$plugin.zsh"
      break
    fi
  done
done
unset plugin plugin_dir

command -v starship >/dev/null && eval "$(starship init zsh)"
command -v zoxide >/dev/null && eval "$(zoxide init zsh)"
command -v fnm >/dev/null && eval "$(fnm env --use-on-cd --shell zsh)"
command -v atuin >/dev/null && eval "$(atuin init zsh --disable-up-arrow)"

[[ -f "$HOME/.config/vite-plus/env" ]] && . "$HOME/.config/vite-plus/env"

# ╭──────────────────────────────────────────────────────────────────────────────────────────────────╮
# │ OPTIONS                                                                                          │
# ╰──────────────────────────────────────────────────────────────────────────────────────────────────╯

setopt always_to_end
setopt append_history
setopt auto_cd
setopt auto_list
setopt auto_menu
setopt auto_pushd
setopt complete_in_word
setopt correct
setopt extended_glob
setopt extended_history
setopt hist_find_no_dups
setopt hist_ignore_dups
setopt hist_ignore_all_dups
setopt hist_reduce_blanks
setopt hist_save_no_dups
setopt inc_append_history
setopt menu_complete
setopt pushd_ignore_dups

autoload -Uz up-line-or-beginning-search
autoload -Uz down-line-or-beginning-search
_comp_options+=(globdots)

zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
zle -N zsh-backward-kill-word

zstyle ':completion:*' accept-exact '*(N)'
zstyle ':completion:*' use-cache on
zstyle ':completion:*' cache-path ~/.cache/zcache
zstyle ':completion:*:*:*:*:*' menu select
zstyle ':completion:*' special-dirs true
zstyle ':completion:*' list-colors ''
zstyle ':completion::complete:*' gain-privileges 1

if [[ "$CASE_SENSITIVE" = true ]]; then
  zstyle ':completion:*' matcher-list 'r:|=*' 'l:|=* r:|=*'
else
  if [[ "$HYPHEN_INSENSITIVE" = true ]]; then
    zstyle ':completion:*' matcher-list 'm:{[:lower:][:upper:]-_}={[:upper:][:lower:]_-}' 'r:|=*' 'l:|=* r:|=*'
  else
    zstyle ':completion:*' matcher-list 'm:{[:lower:][:upper:]}={[:upper:][:lower:]}' 'r:|=*' 'l:|=* r:|=*'
  fi
fi

unset CASE_SENSITIVE HYPHEN_INSENSITIVE

bindkey -e
bindkey "^[[3~" delete-char
bindkey "^[[5~" beginning-of-buffer-or-history
bindkey "^[[6~" end-of-buffer-or-history
bindkey "^[[H" beginning-of-line
bindkey "^[[F" end-of-line
bindkey "^[[1;5C" forward-word
bindkey "^[[1;5D" backward-word
bindkey '^w' zsh-backward-kill-word
bindkey "^p" up-line-or-beginning-search
bindkey "^n" down-line-or-beginning-search

if (( $+functions[history-substring-search-up] )); then
  zle -N history-substring-search-up
  zle -N history-substring-search-down
  bindkey '\e[A' history-substring-search-up
  bindkey '\e[B' history-substring-search-down
  bindkey '\eOA' history-substring-search-up
  bindkey '\eOB' history-substring-search-down
  bindkey '^[[1;5A' history-substring-search-up
  bindkey '^[[1;5B' history-substring-search-down
fi

# ╭──────────────────────────────────────────────────────────────────────────────────────────────────╮
# │ ALIASES                                                                                          │
# ╰──────────────────────────────────────────────────────────────────────────────────────────────────╯

# git
alias gaa='git add --all'
alias gac='git add --all && git commit -m'
alias gb="git branch --format='%(HEAD) %(color:yellow)%(refname:short)%(color:reset) - %(contents:subject) %(color:green)(%(committerdate:relative)) [%(authorname)]' --sort=-committerdate"
alias gbd='git branch -D'
alias gbD='git push origin --delete'
alias gcam='git add . && git commit --amend'
alias gcb='git checkout -b'
alias gco='git checkout'
alias gcod='git checkout $(git_develop_branch)'
alias gcof='git checkout --'
alias gcom='git checkout $(git_main_branch)'
alias gd='git diff'
alias gD="git diff -- . ':!package-lock.json'"
alias gdl="git diff --shortstat main..HEAD"
alias gdn='git diff --name-only'
alias gdt='git diff-tree --no-commit-id --name-status -r'
alias gfa='git fetch --all --prune'
alias ggf='git push --force-with-lease origin $(git_current_branch)'
alias ggp='git push origin $(git_current_branch)'
# alias gl="git log --color --graph --pretty=format:'%Cred%h%Creset -%C(yellow)%d%Creset %s %Cgreen(%cr) %C(bold blue)<%an>%Creset' --abbrev-commit"
alias gl="serie"
alias gp='git push'
alias gpf='git push --force-with-lease'
alias grb='git rebase'
alias grhm='git reset --hard origin/main'
alias grm='git reset --hard origin/$(git_main_branch)'
alias gro='git reset --hard origin/$(git_develop_branch)'
alias gsb='git status -sb'
alias gst='git stash'
alias loc='git ls-files | xargs wc -l';

# shell
alias ..='cd ../'
alias ...='cd ../../'
alias ....='cd ../../../'
alias .....='cd ../../../../'
alias ......='cd ../../../../../'
alias .......='cd ../../../../../../'
alias ........='cd ../../../../../../../'
alias .........='cd ../../../../../../../../'
alias ..........='cd ../../../../../../../../../'
alias ff='fastfetch'
alias iplist='iface=$(ip route | awk '\''/default/ {print $5; exit}'\''); echo "interface=$iface"; sudo arp-scan --interface="$iface" --localnet'
alias pipes='pipes-rs'
alias zed='zeditor'

# dotfiles
alias ng='nvim ~/.local/share/dotfiles/ghostty/config'
alias ns='nvim ~/.local/share/dotfiles/starship.toml'
alias nz='nvim ~/.local/share/dotfiles/.zshrc'

# system
alias asciiquarium='asciiquarium -t'
command -v batcat >/dev/null && alias bat='batcat'
alias batt='bat /sys/class/power_supply/BAT1/capacity'
alias clock='tty-clock -bcsC4 -f %a,\ %b\ %d'
alias cls='clear'
alias copy='wl-copy'
alias df='df -h'
command -v fdfind >/dev/null && alias fd='fdfind'
alias free='free -mth'
alias grep='grep --color=auto'
alias history='history -i'
alias j='z'
if command -v eza >/dev/null; then
  alias ls='eza --all --binary --git --group-directories-first --icons --long'
  alias lt='eza --all --binary --git --group-directories-first --icons --long --tree'
fi
command -v batman >/dev/null && alias man='batman'
alias mkdir='mkdir -p'
alias n='nvim'
alias open='xdg-open'
alias paste='wl-paste'
alias pow='sudo poweroff'
alias reb='sudo reboot'
alias sn='sudo nvim'
alias uuid='lsblk -dno UUID'
alias wtr='curl wttr.in'

# arch
if [[ -f /etc/arch-release ]]; then
  alias pacman='sudo pacman'
  alias pacdel='sudo pacman -Rns'
  alias packill='sudo rm -rf /var/lib/pacman/db.lck'
  alias pacwipe='sudo pacman -Rns $(pacman -Qtdq)'
  alias pacupdate='sudo pacman -Syyu && paru -Syu'
  alias cable='whatcable-linux'
fi

# omarchy
if [[ -d /usr/share/omarchy ]]; then
  alias omu='omarchy update'
  alias omd='omarchy dock visibility'
  alias oms='yay -Ss'
  alias oma='omarchy pkg add'
  alias omre='omarchy pkg drop'
  alias ominstalled='pacman -Qs'
  alias ominfo='pacman -Si'
  alias pkglist='pacman -Qe'
fi

# ubuntu
if [[ -f /etc/debian_version ]]; then
  alias asearch='apt search'
  alias asearchname='apt-cache search --names-only'
  alias ashow='apt show'
  alias apolicy='apt-cache policy'
  alias alist='apt list --installed'
  alias amanual='apt-mark showmanual'
  alias aupgradable='apt list --upgradable'
  alias adepends='apt-cache depends'
  alias ardepends='apt-cache rdepends'
  alias ainstall='sudo apt install'
  alias aremove='sudo apt remove'
  alias apurge='sudo apt purge'
  alias aautoremove='sudo apt autoremove'
  alias update='sudo apt update'
  alias upgrade='sudo apt update && sudo apt upgrade'
  alias aclean='sudo apt clean'
fi
