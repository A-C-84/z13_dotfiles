{
  config,
  pkgs,
  ...
}:

{
  # REVIEWED. Changes vs upstream (tracked by the user's own comments
  # from earlier revisions, plus this final pass):
  #
  #  - REMOVED fcitx5 entirely (solution B): with only it/us layouts,
  #    niri handles keyboard switching natively (input.keyboard.layout
  #    is set in the niri config). No input-method framework needed.
  #    Upstream block kept commented below for reference.
  #  - REMOVED zed-editor (config folder was already deleted from
  #    dotfiles/home; nano is the editor)
  #  - REMOVED pkgs.unofficial.t3code-desktop (custom author package,
  #    left pending — dropped)
  #  - REMOVED virt-manager / libvirtd (user's own pass): closes the
  #    `libvirtd` group question in base/linux.nix — nothing enables
  #    it, removal there was correct
  #  - ADDED missing dependencies accumulated during the review:
  #      wl-clipboard (wl-copy: used by ~/.local/bin/otp and emo)
  #      nerd-fonts.fira-code (kitty + powerlevel10k icons)
  #      feh (config kept in dotfiles/home/.config/feh)
  #  - KEPT: gpu-screen-recorder (dependency of toggle-recording
  #    script), pipewire, xdg portals, Zen, OnlyOffice, LocalSend,
  #    Mailspring, mpv, zathura, kitty, pcmanfm, pavucontrol, piper
  #
  # TODO: noctalia — the niri config spawns `noctalia` at startup, but
  # no package declaration for it has been seen yet (maybe a custom
  # package in ../pkgs, maybe an upstream module we haven't read).
  # MUST be resolved before first boot, or the desktop starts bare.
  #
  # VERIFY at next build: exact attribute names in unstable
  # (zen-browser, onlyoffice-desktopeditors vs onlyoffice-bin).

  i18n = {
    # SOLUTION B: input method framework removed. Keyboard layout
    # switching (it <-> us) happens in niri directly — add to
    # ~/.config/niri/config.kdl:
    #   input { keyboard { layout "it,us"; } }
    # (and switch with Mod+Space? no — niri default is Mod+Space for
    # the launcher; use the niri switch-layout bind, see niri wiki).
    #
    # Upstream block, kept for reference:
    #
    # inputMethod = {
    #   enable = true;
    #   type = "fcitx5";
    #   fcitx5 = {
    #     waylandFrontend = true;
    #     settings = {
    #       inputMethod = {
    #         "Groups/0" = {
    #           "Name" = "Default";
    #           "Default Layout" = "it";
    #           "DefaultIM" = "keyboard-it";
    #         };
    #         "Groups/0/Items/0" = { "Name" = "keyboard-it"; };
    #         "Groups/0/Items/1" = { "Name" = "keyboard-us"; };
    #       };
    #       globalOptions = {
    #         "Behavior" = { "ShowInputMethodInformation" = "False"; };
    #         "Hotkey/TriggerKeys" = { };
    #         "Hotkey/EnumerateForwardKeys" = { "0" = "Control+Shift+space"; };
    #       };
    #     };
    #   };
    # };
  };

  programs = {
    dconf.enable = true;
    gpu-screen-recorder.enable = true;
  };

  xdg.portal = {
    enable = true;
    extraPortals = [
      pkgs.xdg-desktop-portal-gtk
    ];
  };

  services = {
    pipewire = {
      enable = true;
      alsa.enable = true;
      pulse.enable = true;
    };
  };

  home-manager.users.${config.primaryUser.username} = {
    home = {
      packages = [
        # Browser / office (user's choices: Zen instead of Brave,
        # OnlyOffice instead of LibreOffice)
        # pkgs.unstable.zen-browser
        pkgs.unstable.onlyoffice-desktopeditors

        # Desktop apps
        pkgs.unstable.gnome-sound-recorder
        pkgs.localsend
        pkgs.mailspring
        pkgs.libnotify
        pkgs.mpv
        pkgs.pavucontrol
        pkgs.pcmanfm
        pkgs.unstable.piper # ratbagd GUI (mouse config)
        pkgs.xdg-utils
        pkgs.zathura
        pkgs.unstable.kitty
        pkgs.feh

        # Dependencies discovered during the dotfiles review
        pkgs.wl-clipboard # wl-copy: used by otp + emo scripts
        pkgs.nerd-fonts.fira-code # kitty font + p10k icons

        # Removed (reference):
        # pkgs.unstable.gnome-sound-recorder kept above
        # pkgs.kdeconnect-kde  # removed by user (LocalSend instead)
        # pkgs.unstable.zed-editor
        # pkgs.unofficial.t3code-desktop
      ];

      pointerCursor = {
        enable = true;
        name = "Adwaita";
        package = pkgs.adwaita-icon-theme;
      };
    };
  };
}
