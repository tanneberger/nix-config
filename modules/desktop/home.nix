{ config, pkgs, lib, ... }: {
  home.username = "tanneberger";
  home.homeDirectory = "/home/tanneberger";
  home.stateVersion = "24.05";

  programs.firefox = {
    enable = true;
  };

  home.packages = with pkgs; [
    inxi # system information 
    gcc # gnu compiler collection
    libgcc
    gcovr
    nixpkgs-fmt # formatting for nix configs
    dmenu # menu stuff
    pamixer # cli sound mixer
    mpc # music player console version
    mpv # console music player
    paprefs # network audio 
    pavucontrol # audio control
    kdePackages.okular # pdf viewer
    feh # background and image viewer
    gnumake # makefiles
    arandr # x configuration
    gajim # xmpp client
    dino # better than gajim
    glow # markdown cli render
    hexyl # hex editor
    abook # address book for neomutt
    lf # file explorer
    unzip # extracting zip files
    zx # extracting .xz files
    marktext # markdown editor 
    pulsemixer # better pavucontrol
    #pass # password manager
    #passExtensions.pass-otp
    ncmpcpp # console music player
    calcurse # calender tool
    btop # improved htop
    qutebrowser # superiour vim browser
    telegram-desktop # normal telegram desktop
    # pdfpc # tool for presentations TODO: borked
    #lynx # text based browser
    gopher # very nice 1900s protocoll
    openvpn # vpn software
    w3m # minimal webbrowser for reading html mails
    notmuch # mail indexing
    notmuch-mutt # notmuch integration for mutt
    isync # email sync
    dino # better xmpp client
    silver-searcher-ng # pretty alternative to rgrep
    tree # prinint tree of directory
    #signal-desktop
    fd # quick find
    alacritty # terminal emulator
    thunderbird # email client
    zathura # minimal pdf viewer
    bat # is cat but nicer
    sops # secrets manager

    # networking tools
    traceroute # traceroute for networking debugging
    dig # tool for debugging dns 
    mtr # networking diagnostics
    ipcalc # calculating ip addresses
    nmap # our favorite port scanner
    ethtool # get information about link
    arp-scan # get layer 1 information
    minicom # serial console
    ipcalc # tool to calculate ip prefixes
    tcpdump # watching netdevs
    mtr # better traceroute
    whois # whois tooling
    pciutils # checking connected pcidevices
    usbutils # lsusb
    rsync # file transfer
    wdisplays # configuring wayland displays
    texmaker
    libreoffice
    zed-editor

    # rust development
    #cargo
    #rustup
    libclang
    rust-bindgen
    libcxx
    #rustc
    #clippy # linter and smell checker
    #rustfmt # auto-formatter
    gef
    #rust-analyzer
    # rust-analyzer-unwrapped

    # spelling
    aspell
    aspellDicts.de
    aspellDicts.en
    # cpp development
    cmake
    inspectrum
    gqrx
    javaPackages.compiler.openjdk21
    #openjdk21_headless
    #jdk21_headless
    gdb
    rr
    nerd-fonts.terminess-ttf
    poppins
    departure-mono
    cm_unicode # Computer Modern
    vscode
    yarn
    inkscape
    kicad
    freecad
    protobuf
    obsidian
    libreoffice
    (symlinkJoin {
      name = "qgis-wrapped";
      paths = [ qgis ];
      nativeBuildInputs = [ makeWrapper ];
      postBuild = ''
        wrapProgram $out/bin/qgis \
          --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}" \
          --prefix XDG_DATA_DIRS : "${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}"
      '';
    })
    wget
    prismlauncher
    typst
    typesetter
    zlib
    zlib.dev
    claude-code
    claude-monitor
    opencode
    delta
  ];
  programs.gpg = {
    enable = true;
  };

  services = {
    gpg-agent = {
      enable = true;
      enableBashIntegration = true;
    };
    # ssh-agent.enable = true;
  };

  programs = {
    nixvim.enable = true;
    fzf.enable = true; # fuzzy finder 
    alacritty = {
      enable = true;
    };
    ssh = {
      enable = true; # ssh
      settings."*".ForwardAgent = true;
      matchBlocks = {
        "redneck" = {
          hostname = "128.32.171.201";
          user = "redneck";
        };
        "tanneberger" = {
          hostname = "tanneberger.me";
          user = "root";
          forwardAgent = true;
        };
        "espresso" = {
          hostname = "espresso.ascii.coffee";
          user = "root";
          forwardAgent = true;
        };
        "latte" = {
          hostname = "10.3.142.2";
          user = "root";
          extraOptions = {
            "ProxyJump" = "root@espresso.ascii.coffee";
          };
        };
        "lasr" = {
          hostname = "141.76.16.134";
          user = "service";
          proxyJump = "root@141.30.30.169";
        };
        "kaki" = {
          hostname = "kaki.ifsr.de";
          user = "root";
        };
        "traffic-box-box" = {
          hostname = "10.13.37.100";
          user = "root";
          forwardAgent = true;
        };
        "data-hoarder" = {
          hostname = "10.13.37.1";
          user = "root";
          forwardAgent = true;
        };
        "schroedinger" = {
          hostname = "88.198.121.105";
          user = "root";
          forwardAgent = true;
        };
        "c3d2" = {
          hostname = "c3d2.de";
          user = "root";
          forwardAgent = true;
        };
        "quitte" = {
          hostname = "141.30.30.169";
          user = "root";
          forwardAgent = true;
        };
      };
    };

    git = {
      enable = true;
      signing = {
        key = "410557B53AB36C5515BD4445B86AAA8C969B2351";
      };
      settings = {
        user.name = "tanneberger";
        user.email = "github@tanneberger.me";
        core.pager = "delta";
        merge.conflictstyle = "zdiff3";
        merge.tool = "delta";
        mergetool.prompt = false;
        mergetool.keepBackup = false;
        "mergetool \"delta\"".cmd = "delta --navigate \"$LOCAL\" \"$REMOTE\"";
      };
    };

    delta = {
      enable = true;
      enableGitIntegration = true;
      options = {
        navigate = true;
        light = false;
        side-by-side = true;
        line-numbers = true;
      };
    };

    zsh = {
      enable = true;
      enableCompletion = true;
      autosuggestion = {
        enable = true;
      };
      syntaxHighlighting = {
        enable = true;
      };
      history.save = 1000000;
      autocd = true;
      shellAliases = {
        update = "sudo nixos-rebuild switch";
        update-full = "nix flake update && sudo nixos-rebuild switch";
        ga = "git add -A";
        gc = "git commit -S -m";
        gp = "git push";
        goto = "cd ~/workspace/ && cd";
        deepclean = "sudo nix-store --gc --print-roots | command grep -E -v -e \"^(/nix/var|/run/\w+-system|\{(memory|temp)|/proc/)\" -e \"flake-registry.json$\"| awk '{print $1}' | xargs -I{} bash -c 'echo \"Removing {}...\"; rm -f {}'";
        l = "${pkgs.lsd}/bin/lsd -Alh --date relative";
        ls = "${pkgs.lsd}/bin/lsd";
        mo = "${pkgs.mosh}/bin/mosh";
        ip = "${pkgs.iproute2}/bin/ip -color";
        v = "${pkgs.neovim}/bin/nvim";
        vim = "${pkgs.neovim}/bin/nvim";
      };
      initContent = ''
        bindkey "^[[1;5C" forward-word
        bindkey "^[[1;5D" backward-word

        autoload -U promptinit; promptinit

        # change the path color
        zstyle :prompt:pure:git:branch color red
        prompt bart

        export PNPM_HOME="/home/tanneberger/.local/share/pnpm"
        case ":$PATH:" in
          *":$PNPM_HOME:"*) ;;
          *) export PATH="$PNPM_HOME:$PATH" ;;
        esac
      '';
    };

    starship = {
      # prompt
      enable = false;
      enableZshIntegration = true;
      settings = {
        add_newline = false;

        character = {
          success_symbol = "[λ](bold green)";
          error_symbol = "[λ](bold red)";
        };
      };
    };
  };
}

