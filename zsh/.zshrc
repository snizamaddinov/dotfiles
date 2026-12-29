export DOTFILES="$HOME/dotfiles"

for file in "$DOTFILES/zsh/zshrc.d/"*.zsh; do
  [ -r "$file" ] && source "$file"
done


# bun completions
[ -s "/Users/bkmobil/.bun/_bun" ] && source "/Users/bkmobil/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

# pyenv 
export PYENV_ROOT="$HOME/.pyenv"
[[ -d "$PYENV_ROOT/bin" ]] && export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init - zsh)"

# Hermes Agent command
case ":$PATH:" in *":$HOME/.local/bin:"*) ;; *) export PATH="$HOME/.local/bin:$PATH" ;; esac

# opencode
export PATH=/Users/bkmobil/.opencode/bin:$PATH

# VoiceStudio terminal command
case ":$PATH:" in
    *":$HOME/.local/bin:"*) ;;
    *) export PATH="$HOME/.local/bin:$PATH" ;;
esac
