{ pkgs, lib, ... }:
{
  programs.sway = {
    enable = true;
    wrapperFeatures.gtk = true;
    extraPackages = with pkgs; [
      swaylock-effects
      pavucontrol
      swayidle
      xwayland
      (i3pystatus.override {
        extraLibs = [
          python3.pkgs.keyrings-alt
          python3.pkgs.paho-mqtt
        ];
      })

      mako
      rofi
      rofi-rbw
      eog
      libnotify
      dunst
      kanshi
      wdisplays
      wl-clipboard
      sway-contrib.grimshot
      wtype
      wofi
      wofi-emoji
      adwaita-icon-theme
      i3status-rust
      swayr
      dmenu-wayland

      pavucontrol
      evince
      libnotify
      pamixer
      networkmanagerapplet
      file-roller
      nautilus
      firefox
      chromium

      xdg-desktop-portal
    ];
  };

  services.greetd = {
    enable = true;
    settings = {
      default_session = {
        command = "${pkgs.greetd.tuigreet}/bin/tuigreet --time --remember --remember-user-session --asterisks --sessions /run/current-system/sw/share/wayland-sessions";
        user = "greeter";
      };
    };
  };

  xdg.portal = {
    enable = true;
    wlr.enable = true;
    extraPortals = [
      pkgs.xdg-desktop-portal-wlr
      pkgs.xdg-desktop-portal-gtk
    ];
    config = {
      common = {
        default = [ "gtk" ];
      };
      sway = {
        default = lib.mkForce [ "wlr" "gtk" ];
        "org.freedesktop.impl.portal.FileChooser" = [ "gtk" ];
      };
    };
  };


  programs.dconf.enable = true;
  programs.firefox = {
    enable = true;
    preferences = {
      "widget.use-xdg-desktop-portal.file-picker" = 1;
    };
  };

  fonts.enableDefaultPackages = true;

  environment.systemPackages = with pkgs; [
    xdg-utils
    polkit_gnome

    gtk-engine-murrine
    gtk_engines
    gsettings-desktop-schemas
    lxappearance

    brightnessctl
  ];

  environment.pathsToLink = [ "/libexec" "/share/wayland-sessions" ];

  security.polkit.enable = true;

  qt.platformTheme = "qt5ct";

  users.users.tanneberger.extraGroups = [ "video" ];

  environment.sessionVariables = {
    MOZ_ENABLE_WAYLAND = "1";
    MOZ_USE_XINPUT2 = "1";
    XDG_SESSION_TYPE = "wayland";
    XDG_CURRENT_DESKTOP = "sway";
    GTK_USE_PORTAL = "1";
  };
}
