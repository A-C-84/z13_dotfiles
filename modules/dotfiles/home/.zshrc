# zsh configuration — reviewed.
#
# Changes vs upstream:
#  - zsh-vim-mode plugin REMOVED (unused vi-style shell editing)
#  - kubectl-aliases snippet REMOVED (kubernetes tools removed)
#  - Kept: zinit bootstrap, powerlevel10k (loads our trimmed .p10k.zsh),
#    fast-syntax-highlighting, zsh-autosuggestions, zoxide + fzf plugin
#    snippets, options, history, key bindings
#
# Note: zinit auto-clones itself and the plugins on first shell start
# (requires network); afterwards they're cached in ~/.zsh.

# Plugin manager
source $HOME/.zsh/zinit/zinit.zsh \
    || (git clone --depth 1 https://github.com/zdharma-continuum/zinit.git $HOME/.zsh/zinit && exec zsh)

# Theme
zinit light-mode depth=1 atload="source $HOME/.p10k.zsh" for romkatv/powerlevel10k

# Plugin list
zinit wait lucid light-mode depth=1 nocd for \
    atinit'ZINIT[COMPINIT_OPTS]=-C; zicompinit; zicdreplay' zdharma-continuum/fast-syntax-highlighting \
    atload='_zsh_autosuggest_start' zsh-users/zsh-autosuggestions
zinit wait lucid is-snippet for \
    https://github.com/ajeetdsouza/zoxide/blob/main/zoxide.plugin.zsh \
    https://github.com/junegunn/fzf/blob/master/shell/key-bindings.zsh

# Options
setopt \
    autocd \
    autopushd \
    histignorealldups \
    histignorespace \
    sharehistory

# Disable right prompt indent
ZLE_RPROMPT_INDENT=0

# History
HISTFILE=$HOME/.zsh_history
HISTSIZE=10000
SAVEHIST=10000

# Key bindings
export KEYTIMEOUT=1

# Aliases
source $HOME/.aliases
