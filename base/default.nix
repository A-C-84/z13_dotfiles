{
  lib,
  pkgs,
  platform,
  ...
}:

{
  # REVIEWED sector-by-sector:
  #  - imports: platform-based (loads linux.nix on this system) — unchanged
  #  - primaryUser option: used by hosts/And-Z13.nix — unchanged
  #  - systemPackages: jujutsu REMOVED (not used); curl, git, tmux, tree,
  #    unzip, watch CONFIRMED kept
  #  - zsh/direnv: nix-direnv ENABLED (flake-aware .envrc loading +
  #    caching; recommended for a flake-based workflow)
  #  - nix settings/gc, home-manager glue: unchanged

  imports = [
    ./${platform.parsed.kernel.name}.nix
  ];

  options.primaryUser = {
    username = lib.mkOption {
      type = lib.types.str;
      description = "Local account username for this host.";
    };
  };

  config = {
    environment.systemPackages = with pkgs; [
      curl
      git
      tmux
      tree
      unzip
      watch
    ];

    programs = {
      zsh.enable = true;
      direnv = {
        enable = true;
        silent = true;
        # ADDED: flake integration for direnv. With `use flake` in a
        # project's .envrc, entering the directory loads the project's
        # devShell automatically (and caches it), instead of failing
        # without manual workarounds.
        nix-direnv.enable = true;
      };
    };

    nix = {
      settings = {
        experimental-features = [
          "nix-command"
          "flakes"
        ];
      };
      gc = {
        automatic = true;
        options = "--delete-older-than 30d";
      };
    };

    home-manager = {
      useUserPackages = true;
      useGlobalPkgs = true;
    };
  };
}
