# Powerlevel10k prompt configuration — reviewed.
#
# Changes vs upstream: removed the cloud/kubernetes prompt segments that
# auto-hide via SHOW_ON_COMMAND (kubecontext, aws, azure, gcloud) — the
# related tools (kubectl, helm, terraform, aws-cli, ...) are not
# installed in this configuration, so the segments could never appear.
# Everything else is unchanged.
#
# Dependencies (verify in remaining modules):
#  - powerlevel10k theme itself must be installed & sourced somewhere
#    (check .zshrc / home-manager programs)
#  - a Nerd Font must be installed for the icons (likely modules/gui)

typeset -g POWERLEVEL9K_MODE=nerdfont-complete
typeset -g POWERLEVEL9K_ICON_PADDING=none
typeset -g POWERLEVEL9K_INSTANT_PROMPT=quiet

typeset -g POWERLEVEL9K_LEFT_PROMPT_ELEMENTS=(
  os_icon
  dir
  context
  vcs
  status
  command_execution_time
  background_jobs
  direnv
  nix_shell

  newline
  prompt_char
)

typeset -g POWERLEVEL9K_RIGHT_PROMPT_ELEMENTS=()

typeset -g POWERLEVEL9K_BACKGROUND=                            # transparent background
typeset -g POWERLEVEL9K_{LEFT,RIGHT}_{LEFT,RIGHT}_WHITESPACE=  # no surrounding whitespace
typeset -g POWERLEVEL9K_{LEFT,RIGHT}_SUBSEGMENT_SEPARATOR=' '  # separate segments with a space
typeset -g POWERLEVEL9K_{LEFT,RIGHT}_SEGMENT_SEPARATOR=        # no end-of-line symbol

typeset -g POWERLEVEL9K_{STATUS,VCS_UNTRACKED}_FOREGROUND=1
typeset -g POWERLEVEL9K_{STATUS_OK,VCS_CLEAN}_FOREGROUND=2
typeset -g POWERLEVEL9K_{COMMAND_EXECUTION_TIME,VCS_MODIFIED}_FOREGROUND=3
typeset -g POWERLEVEL9K_NIX_SHELL_FOREGROUND=4
typeset -g POWERLEVEL9K_{OS_ICON,CONTEXT}_FOREGROUND=5
typeset -g POWERLEVEL9K_DIR_FOREGROUND=6
typeset -g POWERLEVEL9K_TIME_FOREGROUND=7

typeset -g POWERLEVEL9K_PROMPT_CHAR_OK_{VIINS,VICMD,VIVIS,VIOWR}_FOREGROUND=2
typeset -g POWERLEVEL9K_PROMPT_CHAR_ERROR_{VIINS,VICMD,VIVIS,VIOWR}_FOREGROUND=1

typeset -g POWERLEVEL9K_SHORTEN_STRATEGY=truncate_to_unique
typeset -g POWERLEVEL9K_SHORTEN_DELIMITER=

typeset -g POWERLEVEL9K_VCS_DISABLED_WORKDIR_PATTERN='~'
typeset -g POWERLEVEL9K_CONTEXT_{DEFAULT,SUDO}_{CONTENT,VISUAL_IDENTIFIER}_EXPANSION=
