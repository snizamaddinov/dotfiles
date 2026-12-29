if not status is-interactive
    return
end

set -g fish_greeting
set -gx DOTFILES (path dirname (path dirname (path resolve (status filename))))

if test -x /opt/homebrew/bin/brew
    /opt/homebrew/bin/brew shellenv fish | source
end

set -gx HOMEBREW_NO_AUTO_UPDATE 1
set -gx HOMEBREW_NO_ENV_HINTS 1
set -gx EDITOR nvim
set -gx BUN_INSTALL "$HOME/.bun"
set -gx PYENV_ROOT "$HOME/.pyenv"
fish_add_path --path --move "$HOME/.opencode/bin" "$HOME/.local/bin" "$PYENV_ROOT/bin" "$BUN_INSTALL/bin" "$HOME/.composer/vendor/bin" /opt/homebrew/opt/libpq/bin "$HOME/bin" /usr/local/bin

if command -q pyenv
    pyenv init - fish | source
end

if command -q zoxide
    zoxide init fish --cmd cd | source
end

source "$DOTFILES/fish/functions.fish"
source "$DOTFILES/fish/aliases.fish"
source "$DOTFILES/fish/prompt.fish"

set -g fish_key_bindings fish_default_key_bindings
bind up history-search-backward
bind down history-search-forward
bind \e\x7f backward-kill-word

if command -q mcfly
    set -gx MCFLY_FUZZY 2
    set -gx MCFLY_KEY_SCHEME vim
    set -gx MCFLY_RESULTS 6
    set -gx MCFLY_DELETE_WITHOUT_CONFIRM true
    set -gx MCFLY_INTERFACE_VIEW TOP
    set -gx MCFLY_HISTORY_LIMIT 1000
    set -gx MCFLY_DISABLE_MENU TRUE
    mcfly init fish | source
end

# Added by OrbStack: command-line tools and integration
# This won't be added again if you remove it.
source ~/.orbstack/shell/init2.fish 2>/dev/null || :
