{ config, ... }:

{
  imports = [
    ../modules/cli
    ../modules/dotfiles
    ../modules/gui
    ../modules/personal
    ../modules/niri
  ];

  primaryUser.username = "and";

  hardware = {
    graphics = {
      # Kept: needed for advanced graphics software (Steam/Wine can also use it).
      # To drop in the future, remove this line.
      enable32Bit = true;
    };
  };

  nixpkgs = {
    hostPlatform = "x86_64-linux";
    config = {
      # Kept: GPU compute for advanced graphics programs (AMD Radeon iGPU).
      rocmSupport = true;
    };
  };

  swapDevices = [
    {
      device = "/swapfile";
      size = 16 * 1024;
    }
  ];

  systemd.sleep.settings.Sleep.HibernateDelaySec = "3h";

  services = {
    fprintd.enable = true; # enroll fingerprints with: fprintd-enroll

    logind.settings.Login.HandleLidSwitch = "suspend-then-hibernate";

    upower = {
      enable = true;
      percentageAction = 5;
      criticalPowerAction = "Hibernate";
    };

    tlp = {
      enable = true;
      settings = {
        CPU_DRIVER_OPMODE_ON_BAT = "active";
        CPU_ENERGY_PERF_POLICY_ON_BAT = "power";
        CPU_SCALING_GOVERNOR_ON_BAT = "powersave";
        RADEON_DPM_PERF_LEVEL_ON_BAT = "low";
        PLATFORM_PROFILE_ON_BAT = "low-power";
        # Battery charge thresholds: start charging at 15%, stop at 85%
        # (gentler on the battery than the original 30/80; reduces
        # usable charge per cycle).
        START_CHARGE_THRESH_BAT0 = 15;
        STOP_CHARGE_THRESH_BAT0 = 85;
      };
    };

    # Keyboard remapping (kanata), customized:
    # - CapsLock behaves normally (upstream Esc/Ctrl tap-hold removed)
    # - Holding RightCtrl activates the "function" layer with arrows on
    #   the Italian-layout keys: L = left, P = up, O-accent = down,
    #   A-accent = right.
    # NOTE: defsrc uses physical US key names (Italian O-accent = ";",
    # A-accent = "'"); all other keys pass through unchanged ("_").
    kanata = {
      enable = true;
      keyboards = {
        builtin = {
          devices = [
            "/dev/input/by-path/platform-i8042-serio-0-event-kbd"
          ];
          config = ''
            (defalias
              fn (layer-toggle function)
            )
            (defsrc
              grv  1  2  3  4  5  6  7  8  9  0  -  =  bspc
              tab  q  w  e  r  t  y  u  i  o  p  [  ]  \
              caps a  s  d  f  g  h  j  k  l  ;  '  ret
              lsft z  x  c  v  b  n  m  ,  .  /  rsft
              lctl lmet lalt spc ralt rctl
            )
            (deflayer default
              _  _  _  _  _  _  _  _  _  _  _  _  _  _
              _  _  _  _  _  _  _  _  _  _  _  _  _  _
              _  _  _  _  _  _  _  _  _  _  _  _  _
              _  _  _  _  _  _  _  _  _  _  _  _
              _  _  _  _  _  @fn
            )
            (deflayer function
              _  _  _  _  _  _  _  _  _  _  _  _  _  _
              _  _  _  _  _  _  _  _  _  _  up _  _  _
              _  _  _  _  _  _  _  _  _  lft down rght _
              _  _  _  _  _  _  _  _  _  _  _  _
              _  _  _  _  _  _
            )
          '';
        };
      };
    };
  };

  security.pam.services.login.fprintAuth = false;

  # Kept for reference, COMMENTED OUT: this is a sway configuration
  # (HiDPI scaling for eDP-1 + disable screen on lid close).
  # The WM module is niri now: when analyzing modules/niri, verify that
  # display scaling (Z13 HiDPI panel) and lid-switch handling are
  # covered there; if not, re-add equivalent config in niri syntax.
  #
  # home-manager.users.${config.primaryUser.username}.home.file.".config/sway/config.d/hardware".text =
  #   ''
  #     output "eDP-1" {
  #       scale 1.333
  #     }
  #     bindswitch --reload --locked lid:on output eDP-1 disable
  #     bindswitch --reload --locked lid:off output eDP-1 enable
  #   '';
}
