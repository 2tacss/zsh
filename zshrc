#zmodload zsh/zprof

#if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
#  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
#fi

typeset -g POWERLEVEL9K_INSTANT_PROMPT=off

export P10K_BASE_THEME="$HOME/.config/powerlevel10k/powerlevel10k.zsh-theme"
source "$HOME/.config/zsh/init.sh"

# =============================================
#               Export Commons                 
# =============================================
export LANG=en_US.UTF-8
export LC_ALL=en_US.UTF-8
export PYENV_ROOT="$HOME/.pyenv"
export PWNDBG_NO_AUTOUPDATE=1
export EDITOR=hx
export VISUAL=hx

# =============================================
#              Read External Files             
# =============================================
_load_combined_sources

if [[ "$IS_ZEN" == "1" ]]; then
    [[ ! -f $DOTS/zsh/themes/minimal-term/p10k.zsh ]] || source $DOTS/zsh/themes/minimal-term/p10k.zsh
fi

# =============================================
#                 Initialize                   
# =============================================
export PYENV_ROOT="$HOME/.pyenv"
export PATH="$PYENV_ROOT/bin:$PATH"
_init_cache "pyenv" "pyenv init -"
# for Theme Engine
reload_theme_assets

# =============================================
#                    Hooks                     
# =============================================
autoload -Uz add-zsh-hook
add-zsh-hook precmd _run_startup_logic
source "$THM_CURRENT/zsh/cursor.zsh"
source "$THM_CURRENT/p10k"
zle -N zle-line-pre-redraw _zte_cursor_highlight
zle -N zle-line-init _cursor_off
echo -ne "\033[?25l"
#export POSTEDIT=$'\e[?25l'

# Broot
source $HOME/.config/broot/launcher/bash/br
