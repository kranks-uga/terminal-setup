if status is-interactive
    # Fastfetch при запуске
    fastfetch

    # Starship prompt
    starship init fish | source

    # Zoxide (умный cd с командой z)
    zoxide init fish | source

    # Useful aliases (eza with icons)
    alias ls="eza --icons"
    alias ll="eza -lah --icons --git"
    alias la="eza -a --icons"
    alias lt="eza --tree --icons --level=2"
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
