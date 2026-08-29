if status is-interactive
    # Starship prompt
    starship init fish | source

    # Zoxide (умный cd с командой z)
    zoxide init fish | source

    # Useful aliases (eza with icons)
    alias ls="eza --icons=auto"
    alias ll="eza -lah --icons=auto --git"
    alias la="eza -a --icons=auto"
    alias lt="eza --tree --icons=auto --level=2"
    alias cat="bat --style=auto"
    alias grep="grep --color=auto"
    alias df="df -h"
    alias du="du -h"
    alias ..="cd .."
    alias ...="cd ../.."

    # Git aliases
    alias gs="git status"
    alias ga="git add"
    alias gc="git commit"
    alias gp="git push"
    alias gl="git log --oneline -10"
    alias gd="git diff"
    alias lg="lazygit"
end
