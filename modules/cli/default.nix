{
  config,
  pkgs,
  platform,
  ...
}:

{
  # REVIEWED package-by-package (original upstream list kept as comments).
  #
  # Decisions:
  #  - KEPT: CLI comfort tools + media tools (groups 1-2)
  #  - KEPT: rbw (Bitwarden CLI user); pass suite REMOVED (uses Bitwarden)
  #  - REMOVED: editor/note group (neovim, zk, markdown-oxide, hunk);
  #    nano added as editor instead
  #  - REMOVED: all dev toolchains + language servers (cargo, go, nodejs,
  #    bun, python314, uv, gopls, lua-language-server, nil, pyright,
  #    rust-analyzer, terraform-ls, typescript-language-server) — easy to
  #    add back individually if a project needs one
  #  - REMOVED: kubernetes/cloud/ops group (kubectl, k9s, kubectl-tree,
  #    kubectx, kubernetes-helm, kustomize, dive, dyff, backblaze-b2)
  #  - REMOVED: AI tools (agent-browser, codex, pi) — they were the only
  #    consumers of the `unofficial` overlay branch; NOTE for flake
  #    cleanup: if no other module uses pkgs.unofficial, that overlay
  #    branch (and possibly the pkgs/ dir + llm-agents input) can go
  #  - `pkgs.unstable` is still REQUIRED: remaining packages use it

  imports = [
    ./${platform.parsed.kernel.name}.nix
  ];

  home-manager.users.${config.primaryUser.username}.home.packages = with pkgs.unstable; [
    # --- CLI comfort (KEPT) ---
    aria2
    bat
    btop
    fd
    fzf
    inetutils
    jq
    nnn
    ripgrep
    zoxide

    # --- Media (KEPT) ---
    ffmpeg
    imagemagick
    poppler-utils
    yt-dlp

    # --- Editor (ADDED: nano; upstream neovim removed) ---
    nano

    # --- Password manager (Bitwarden CLI) ---
    rbw

    # --- REMOVED, upstream reference list ---
    # backblaze-b2       # cloud backup CLI (ops group)
    # bun, cargo, go, nodejs, python314, uv   # dev toolchains
    # dive, dyff         # container/k8s inspection
    # gh                 # GitHub CLI
    # gopls, hunk, k9s, kubectl, kubectl-tree, kubectx,
    # kubernetes-helm, kustomize, markdown-oxide, mcporter, neovim,
    # nil, pyright, rust-analyzer, lua-language-server,
    # terraform-ls, typescript-language-server
    # (pass.withExtensions (ext: [ pass-otp ]))  # pass suite — Bitwarden chosen
    # zk                 # markdown notes
    # pkgs.unofficial.agent-browser / codex / pi  # AI tools removed
  ];
}
