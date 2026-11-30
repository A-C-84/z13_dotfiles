# zsh environment — reviewed.
#
# Changes vs upstream:
#  - GOPATH / CARGO_HOME REMOVED (Go/Rust toolchains not installed)
#  - EDITOR/VISUAL: nvim -> nano (editor switch); MANPAGER (nvim-based)
#    REMOVED — falls back to the default `less`
#  - OPENCODE_ENABLE_EXA / PI_OFFLINE REMOVED (env vars of the removed
#    AI agent tools)
#  - Kept: PATH hook, ssh-tpm-agent socket (ties into the TPM-backed
#    agent kept in base/linux.nix), Firefox touchpad scroll, Java
#    repaint fix, fzf settings (fzf + fd are installed)

# Include custom scripts in $PATH
export PATH="$PATH:$HOME/.local/bin"

# SSH with TPM
[[ -z "$SSH_AUTH_SOCK" && -S "$XDG_RUNTIME_DIR/ssh-tpm-agent.sock" ]] &&
    export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/ssh-tpm-agent.sock"

# Pixel-perfect Firefox touchpad scrolling
export MOZ_USE_XINPUT2=1

# Editor (upstream: nvim; switched to nano)
export EDITOR=nano
export VISUAL=nano
# Upstream MANPAGER='nvim +Man!' removed — man pages use `less`

# Fix Java application renders as a plain gray box
# (inert without Java installed; costs nothing, kept as insurance)
export _JAVA_AWT_WM_NONREPARENTING=1

# fzf
export FZF_DEFAULT_COMMAND='fd --type file --hidden --exclude .git --strip-cwd-prefix'
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_DEFAULT_OPTS='--color=16 --layout=reverse --cycle'
