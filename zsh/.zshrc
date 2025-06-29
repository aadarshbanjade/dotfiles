export EDITOR='nvim'

eval "$(/opt/homebrew/bin/brew shellenv)"
export PATH="/opt/homebrew/opt/openjdk/bin:$PATH"
export PATH="/Users/none/.gem/ruby/2.6.0/bin: $PATH"

export VIRTUAL_ENV_DISABLE_PROMPT=1
eval "$(starship init zsh)"
# STARSHIP_CONFIG=/dev/null eval "$(starship init zsh)"

# source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
source $(brew --prefix)/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source ~/.zsh/catppuccin_mocha-zsh-syntax-highlighting.zsh

# Use eza instead of ls
alias ls='eza --icons --group-directories-first --color=auto'
alias ll='eza -l --icons --group-directories-first --color=auto'
alias la='eza -la --icons --group-directories-first --color=auto'
export EZA_THEME="$HOME/.config/eza/theme.yml"

# c++ stuffs
# export CXXFLAGS="-std=c++20"
# alias g++="g++ -std=c++20"

alias rsha='head -n 4096 /dev/urandom | openssl sha1 | awk "{print \$2}"'

#alias for git commands
alias gs='git status'
alias ga='git add'
alias gc='git commit'
alias gp='git push'

# The following lines have been added by Docker Desktop to enable Docker CLI completions.
fpath=(/Users/none/.docker/completions $fpath)
autoload -Uz compinit
compinit
# End of Docker CLI completions

# Added by Windsurf
export PATH="/Users/none/.codeium/windsurf/bin:$PATH"
export PATH="/opt/homebrew/opt/postgresql@15/bin:$PATH"
export PATH="~/.bun/bin:$PATH"

# bun completions
[ -s "/Users/none/.bun/_bun" ] && source "/Users/none/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

# Added by Windsurf
export PATH="/Users/none/.codeium/windsurf/bin:$PATH"
export PATH="/Applications/WebStorm.app/Contents/MacOS:$PATH"

# pnpm
export PNPM_HOME="/Users/none/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end
