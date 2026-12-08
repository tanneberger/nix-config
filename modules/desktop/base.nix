{ config, pkgs, lib, ... }:
let
  berkeley-mono = pkgs.callPackage ../../pkgs/berkeley-mono.nix { };
in
{
  imports = [
    ./certs.nix
    ./pipewire.nix
    ./docker.nix
    ./udev.nix
  ];

  nixpkgs.config.permittedInsecurePackages = [
    "olm-3.2.16"
    "openclaw-2026.5.7"
    "clion-2026.2.4.1"
  ];
  nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
    "steam"
    "steam-original"
    "clion"
    "idea"
    "rust-rover"
    "webstorm"
    "zoom"
    "zoom-us"
    "prismlauncher"
    "vscode"
    "discord"
    "steam-unwrapped"
    "nrf-command-line-tools"
    "segger-jlink"
    "saleae-logic"
    "saleae-logic-2"
  ];

  i18n.supportedLocales = [
    "en_US.UTF-8/UTF-8"
    "de_DE.UTF-8/UTF-8"
  ];

  time.timeZone = "America/Los_Angeles";

  users.users.tanneberger = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "wireshark"
      "video"
      "libvirtd"
      "plugdev"
      "dialout"
      "bluetooth"
      "audio"
      "networkmanager"
      "docker"
      "vboxusers"
      "storage"
      "qemu-libvirtd"
    ];
    initialPassword = "start_default_password_9#2";
    shell = pkgs.zsh;
  };

  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";
  environment.sessionVariables = {
    GTK_THEME = "Adwaita:dark";
  };
  programs.nix-ld.enable = true;
  programs.nix-ld.libraries = with pkgs; [ libelf ];
  nix = {
    package = pkgs.nixVersions.latest;
    nixPath = [
      "nixpkgs=${pkgs.path}"
      "nixos-config=/etc/nixos/configuration.nix"
    ];
    settings = {
      trusted-substituters = [
        "https://gradient.c3d2.de/cache/main"
        "https://nix-cache.fossi-foundation.org"
        "https://ros.cachix.org" #TODO: remove me
      ];
      substituters = [
        "https://gradient.c3d2.de/cache/main?priority=100"
        "https://nix-cache.fossi-foundation.org"
        "https://ros.cachix.org" #TODO: remove me
      ];
      trusted-public-keys = [
        "gradient.c3d2.de-main:Huerx2/tXWXB+5C3nxkOLZtYYF5odPVudhhUDEc+BmA="
        "nix-cache.fossi-foundation.org:3+K59iFwXqKsL7BNu6Guy0v+uTlwsxYQxjspXzqLYQs="
        "ros.cachix.org-1:dSyZxI8geDCJrwgvCOHDoAfOm5sV1wCPjBkKL+38Rvo=" #TODO: remove me
      ];
      auto-optimise-store = true;
    };
    extraOptions = ''
      experimental-features = nix-command flakes
      allow-import-from-derivation = true
    '';
  };

  services = {
    accounts-daemon.enable = true;
    printing.enable = true;
    illum.enable = true;
    #yubikey-agent = {
    #  enable = true;
    #};
    udev.packages = [ pkgs.yubikey-personalization ];
    tlp = {
      #enable = true;
      settings = {
        "USB_BLACKLIST" = "1d50:604b 1d50:6089 1d50:cc15 1fc9:000c";
      };
    };

  };

  fonts = {
    fontconfig = {
      enable = true;
      defaultFonts = {
        serif = [ "Computer Modern" ];
        sansSerif = [ "Ubuntu" ];
        monospace = [ "Departure Mono" ];
      };
    };
    packages = with pkgs; [
      poppins
      dejavu_fonts
      font-awesome
      stix-two
      stix-otf
      open-sans
      berkeley-mono
      noto-fonts
      texlivePackages.cm
      nerd-fonts.ubuntu-mono
      nerd-fonts.ubuntu
      ubuntu-sans
      montserrat
    ];
  };

  # needed for gnome file viewer (nautilus)
  services.gvfs.enable = true;

  environment.systemPackages =
    let
      pythonEnv = pkgs.python314.withPackages (p: with p; [
        pyserial
      ]);
    in
    with pkgs; [
      git # versioning tool
      vim # vim editor
      htop # resource monitor
      acpi # battery stuff
      home-manager # managing homespace and user software
      alsa-utils # audio control
      pinentry-gnome3 # password entry window required for gpg
      #xdg-desktop-portal-wlr
      dconf # required by paprefs
      nix-index # indexing nix packages
      mpd # music player daemon
      openssl
      libtool
      glibc
      steam # gaming
      prusa-slicer
      gqrx # radio tooling
      hackrf # hackrf slides
      rtl-sdr # lib rtl-sdr
      wpa_supplicant_gui
      jq # json tool
      qFlipper # tool for flipper zero
      slurp # screenshotting
      grim # screenshotting
      texlive.combined.scheme-full
      emacs
      zoom-us
      pythonEnv
      udiskie
      nodejs
      ninja
      nheko # matrix client

      termusic # nice music player
      nix-output-monitor # fancy output  for nix build

      # different common fonts for icons 
      font-manager #important for LF vscode
      unicode-emoji
      jetbrains.clion
      jetbrains.idea
      jetbrains.rust-rover
      jetbrains.webstorm
      discord
      neovim
      direnv
      nix-direnv
      chromium
      gdb
      binutils-unwrapped-all-targets
      imagemagick
      openssl
      zlib
      opentelemetry-cpp
      pkg-config
      passExtensions.pass-genphrase
      passExtensions.pass-import
      passExtensions.pass-otp
      passExtensions.pass-tomb
      passExtensions.pass-update
      (pass.withExtensions (ext: with ext; [ pass-otp pass-import pass-genphrase pass-update pass-tomb ]))
      fontconfig
      font-manager # this is required for the lf vscode extension to work
      ripgrep
      fenix.stable.completeToolchain
      nautilus
      kdePackages.dolphin
      keepassxc
      lutris
      saleae-logic-2
      qemu
      verilator
      sbt
      scala-cli
      scala
      mill
      wofi
      wl-clipboard
      zlib
      eduvpn-client
      tor-browser
      nerd-fonts.ubuntu-mono
      nerd-fonts.ubuntu
      ubuntu-sans
      xdg-desktop-portal-gtk
      cargo 
    ];

  environment = {
    sessionVariables = {
      LD_LIBRARY_PATH = "${pkgs.stdenv.cc.cc.lib}/lib";
    };
  };


  hardware = {
    hackrf.enable = true;
    rtl-sdr.enable = true;
  };

  #virtualisation.libvirtd = {
  #  qemu = {
  #    package = pkgs.qemu_kvm; # only emulates host arch, smaller download
  #    swtpm.enable = true; # allows for creating emulated TPM
  #  };
  #};

  environment.pathsToLink = [
    "/share/nix-direnv"
  ];

  ## direnv
  programs.bash.interactiveShellInit = ''eval "$(direnv hook bash)"'';

  programs = {
    mosh.enable = true;
    zsh = {
      enable = true;
      interactiveShellInit = ''eval "$(direnv hook zsh)"'';
    };
    vim.enable = true;
    vim.defaultEditor = true;
    neovim = {
      viAlias = true;
      vimAlias = true;
    };
    ssh = {
      startAgent = false;
    };
  };
  programs.dconf.enable = true;
  # Enable XDG Portals
  xdg.portal = {
    enable = true;
    # If you aren't on GNOME/KDE, you might need a specific portal backend:
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
  };

  # Force Qt to use the portal
  environment.variables = {
    QT_QPA_PLATFORMTHEME = "xdgdesktopportal";
  };
}
  
