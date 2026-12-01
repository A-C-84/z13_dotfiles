{
  config,
  pkgs,
  ...
}:

{
  i18n = {
    inputMethod = {
      enable = true;
      type = "fcitx5";
      fcitx5 = {
        waylandFrontend = true;
        # MODIFICA: rimosso fcitx5-bamboo (metodo di input vietnamita),
        # non più necessario ora che servono solo tastiere italiane e inglesi.
        settings = {
          inputMethod = {
            "Groups/0" = {
              "Name" = "Default";
              # MODIFICA: layout predefinito passato da "us" a "it"
              # (tastiera italiana come principale).
              "Default Layout" = "it";
              # MODIFICA: metodo predefinito passato da "keyboard-us" a "keyboard-it".
              "DefaultIM" = "keyboard-it";
            };
            # MODIFICA: primo elemento del gruppo ora è la tastiera italiana.
            "Groups/0/Items/0" = {
              "Name" = "keyboard-it";
            };
            # MODIFICA: secondo elemento ora è la tastiera inglese (US),
            # che sostituisce bamboo come metodo secondario.
            "Groups/0/Items/1" = {
              "Name" = "keyboard-us";
            };
          };
          globalOptions = {
            "Behavior" = {
              "ShowInputMethodInformation" = "False";
            };
            "Hotkey/TriggerKeys" = { };
            "Hotkey/EnumerateForwardKeys" = {
              "0" = "Control+Shift+space";
            };
          };
          # MODIFICA: rimossa la sezione addons.bamboo
          # (InputMethod = "Telex 2"), legata al metodo vietnamito.
        };
      };
    };
  };

  programs = {
    dconf.enable = true;
    # MODIFICA: rimosso programs.virt-manager, lo stack delle
    # macchine virtuali non serve più.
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

  # MODIFICA: rimosso virtualisation.libvirtd, insieme a virt-manager
  # completa la rimozione dello stack per le macchine virtuali.

  home-manager.users.${config.primaryUser.username} = {
    home = {
      packages = [
        # MODIFICA: Brave sostituito con Zen Browser.
        pkgs.unstable.zen-browser
        pkgs.unstable.gnome-sound-recorder
        # MODIFICA: rimosso kdeconnect-kde (integrazione con il telefono).
        # MODIFICA: aggiunti LocalSend (condivisione file in rete locale)
        # e Mailspring (client di posta).
        pkgs.localsend
        pkgs.mailspring
        pkgs.libnotify
        pkgs.mpv
        pkgs.unstable.onlyoffice-desktopeditors
        pkgs.pavucontrol
        pkgs.pcmanfm
        pkgs.unstable.piper
        pkgs.xdg-utils
        pkgs.zathura
        pkgs.unstable.zed-editor
        pkgs.unstable.kitty
        pkgs.unofficial.t3code-desktop
      ];

      pointerCursor = {
        enable = true;
        name = "Adwaita";
        package = pkgs.adwaita-icon-theme;
      };
    };
  };
}
