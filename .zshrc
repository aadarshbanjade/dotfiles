# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# Path to your oh-my-zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Theme
ZSH_THEME=""
source /opt/homebrew/opt/powerlevel10k/share/powerlevel10k/powerlevel10k.zsh-theme

# Plugins
plugins=(git zsh-autosuggestions)

# Load Oh My Zsh
[[ -f "$ZSH/oh-my-zsh.sh" ]] && source "$ZSH/oh-my-zsh.sh"

# Load Powerlevel10k config
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# Environment & Editor
export EDITOR='nvim'
export VIRTUAL_ENV_DISABLE_PROMPT=1
export EZA_THEME="$HOME/.config/eza/theme.yml"

# Homebrew environment
eval "$(/opt/homebrew/bin/brew shellenv)"

# Combined PATH
export PATH="/opt/homebrew/opt/e2fsprogs/sbin:/opt/homebrew/opt/e2fsprogs/bin:/opt/homebrew/Cellar/ghidra/12.1.3/libexec/support:/opt/homebrew/opt/dotnet@6/bin:$HOME/.local/bin:$HOME/.antigravity/antigravity/bin:$HOME/.opencode/bin:$HOME/.codeium/windsurf/bin:/opt/homebrew/opt/openjdk@21/bin:/opt/homebrew/opt/openjdk/bin:/usr/local/texlive/2025basic/bin/universal-darwin:/Applications/WebStorm.app/Contents/MacOS:$HOME/.bun/bin:/opt/homebrew/opt/postgresql@15/bin:/Applications/Wireshark.app/Contents/MacOS:/Applications/Ghostty.app/Contents/MacOS:$HOME/boot_dev/worldbanc/private/bin:$PATH"

# pnpm
export PNPM_HOME="$HOME/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac

# Bun setup
export BUN_INSTALL="$HOME/.bun"
[ -s "$HOME/.bun/_bun" ] && source "$HOME/.bun/_bun"

# Autosuggestions fallback
[ -f "$(brew --prefix)/share/zsh-autosuggestions/zsh-autosuggestions.zsh" ] && source "$(brew --prefix)/share/zsh-autosuggestions/zsh-autosuggestions.zsh"

# Aliases - eza
alias ls='eza --icons --group-directories-first --color=auto'
alias ll='eza -l --icons --group-directories-first --color=auto'
alias la='eza -la --icons --group-directories-first --color=auto'
alias vim=nvim
alias ssh='ghostty +ssh --'


# Docker completions
if [ -d "$HOME/.docker/completions" ]; then
  fpath=($HOME/.docker/completions $fpath)
  autoload -Uz compinit
  compinit
fi
eval "$(zoxide init zsh)"
source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# Aliases - cd

alias t="tmux-sessionizer"
# Generated for envman. Do not edit.
[ -s "$HOME/.config/envman/load.sh" ] && source "$HOME/.config/envman/load.sh"
bindkey -v
bindkey -s '^f' 'tmux-sessionizer\n'

