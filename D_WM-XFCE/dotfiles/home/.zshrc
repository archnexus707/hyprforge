# .zshrc — D_WM-XFCE cyberpunk shell

export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="powerlevel10k/powerlevel10k"

plugins=(
    git
    sudo
    zsh-autosuggestions
    zsh-syntax-highlighting
    z
    extract
)

[ -f "$ZSH/oh-my-zsh.sh" ] && source "$ZSH/oh-my-zsh.sh" || echo "oh-my-zsh not found — run 03-terminal.sh first" >&2

# ── aliases ───────────────────────────────────────────────────────────────────
alias ls='eza --icons --group-directories-first'
alias ll='eza -lah --icons --group-directories-first'
alias la='eza -a --icons --group-directories-first'
alias tree='eza --tree --icons'
# Debian/Kali ship `bat` as the `batcat` binary; prefer it, fall back gracefully.
if command -v batcat >/dev/null 2>&1; then
  alias cat='batcat --paging=never'
elif command -v bat >/dev/null 2>&1; then
  alias cat='bat --paging=never'
fi
alias top='btop'
alias grep='grep --color=auto'
alias df='df -h'
alias free='free -h'

# ── pokemon + fastfetch greeter on terminal launch ────────────────────────────
# Random pokemon as the fastfetch logo (the archnexus707 signature greeter).
# Falls back to plain fastfetch if pokemon-colorscripts isn't installed.
if [[ $- == *i* ]] && command -v fastfetch >/dev/null 2>&1; then
    if command -v pokemon-colorscripts >/dev/null 2>&1; then
        pokemon-colorscripts --no-title -s -r | fastfetch -c "$HOME/.config/fastfetch/config-pokemon.jsonc" \
            --logo-type file-raw --logo-height 10 --logo-width 5 --logo - 2>/dev/null
    else
        fastfetch
    fi
fi

# ── history (bigger, deduped, shared) ─────────────────────────────────────────
HISTSIZE=50000; SAVEHIST=50000; HISTFILE="$HOME/.zsh_history"
setopt HIST_IGNORE_ALL_DUPS HIST_REDUCE_BLANKS SHARE_HISTORY INC_APPEND_HISTORY
setopt AUTO_CD EXTENDED_GLOB

# ── path ──────────────────────────────────────────────────────────────────────
case ":$PATH:" in *":$HOME/.local/bin:"*) : ;; *) export PATH="$HOME/.local/bin:$PATH" ;; esac

# ── fzf + zoxide (fuzzy find + smart jump) ────────────────────────────────────
[ -f /usr/share/doc/fzf/examples/key-bindings.zsh ] && source /usr/share/doc/fzf/examples/key-bindings.zsh
[ -f /usr/share/doc/fzf/examples/completion.zsh ]   && source /usr/share/doc/fzf/examples/completion.zsh
command -v zoxide >/dev/null 2>&1 && eval "$(zoxide init zsh)" && alias cd='z'
export FZF_DEFAULT_OPTS="--color=fg:#c0caf5,bg:-1,hl:#00ff9c,fg+:#e6f0ff,bg+:#161622,hl+:#00d4ff,prompt:#00ff9c,pointer:#00ff9c,marker:#bb9af7 --height 40% --layout=reverse --border=rounded"

# ── hyprforge shortcuts ───────────────────────────────────────────────────────
alias hf='hyprforge'
alias wall='hyprforge wall pick'
alias theme='hyprforge theme'
alias keys='hyprforge cheatsheet'
alias hfup='hyprforge update --pull'
# git quality of life
alias gs='git status -sb'; alias gl='git log --oneline --graph -20'
alias gd='git diff'; alias ga='git add'; alias gc='git commit'; alias gp='git push'
# safety + speed
alias mkdir='mkdir -p'; alias ..='cd ..'; alias ...='cd ../..'
alias ports='ss -tulpn'; alias myip='curl -s ifconfig.me; echo'

command -v nvim >/dev/null 2>&1 && { export EDITOR=nvim VISUAL=nvim; alias vim=nvim; } || { export EDITOR=nano VISUAL=nano; }
