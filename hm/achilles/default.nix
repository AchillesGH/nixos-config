{
  inputs,
  config,
  pkgs,
  ...
}: {
  home.username = "achilles";
  home.homeDirectory = "/home/achilles";
  imports = [
    inputs.zen-browser.homeModules.twilight-official
    ./hyprland
    ./helix
    ./browsers.nix
    ./user_shell.nix
    ./protonvpn.nix
    ./xdg.nix
  ];

  home.stateVersion = "27.05";
  home.packages = with pkgs; [
    apksigner
    android-studio
    awww
    base16-schemes
    bind
    brightnessctl
    clang
    loupe
    exiftool
    gcr_3
    ghostscript
    imagemagick
    impala
    kdePackages.isoimagewriter
    kdePackages.qt6ct
    libreoffice-stable
    libsForQt5.qt5ct
    luciole
    moodle-dl
    overskride
    pandoc
    papirus-icon-theme
    protonup-qt
    proton-vpn
    python314Packages.curl-cffi
    qalculate-qt
    qpdf
    qrtool
    ripgrep-all
    usbguard-notifier
    uutils-coreutils-noprefix
    vlc
    vscodium
    wl-clipboard
    xhost
    xlsclients
    heroic
  ];

  systemd.user.services.usbguard-notifier = {
    Unit = {
      Description = "USBGuard notifier";
      After = ["usbguard.target"];
    };
    Service.ExecStart = "${pkgs.usbguard-notifier}/bin/usbguard-notifier";
    Install.WantedBy = ["default.target"];
  };

  programs.obs-studio.enable = true;
  programs.obs-studio.plugins = with pkgs.obs-studio-plugins; [
    wlrobs
    obs-backgroundremoval
    obs-pipewire-audio-capture
    obs-gstreamer
    obs-vkcapture
  ];

  programs.yt-dlp.enable = true;
  programs.direnv.enable = true;
  programs.zen-browser = {
    enable = true;
    # setAsDefaultBrowser = true;
    profiles.default = {
      name = "Default Profile";
      path = "s9tjnpzj.Default Profile";
    };
  };

  programs.eza = {
    enable = true;
    enableFishIntegration = true;
  };

  programs.btop = {
    enable = true;
    settings = {
      theme_background = false;
      color_theme = "noctalia";
    };
  };
  home.pointerCursor = {
    gtk.enable = true;
    enable = true;
    package = pkgs.rose-pine-hyprcursor;
    name = "rose-pine-hyprcursor";
    hyprcursor.enable = true;
    x11.enable = true;
    size = 28;
  };
  dconf = {
    settings = {
      "org/cinnamon/desktop/applications/terminal" = {
        exec = "kitty";
        # exec-arg = ""; # argument
      };
      "org/gnome/desktop/wm/preferences" = {
        button-layout = ":"; # Hides all window control buttons
      };
    };
  };

  services.gnome-keyring.enable = true;

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;
  programs.chromium.enable = true;
  programs.brave-origin.enable = true;

  programs.kitty = {
    enable = true;
    extraConfig = "
      include ${config.xdg.configHome}/kitty/themes/noctalia.conf
    ";
    settings = {
      cursor_shape = "block";
      cursor_trail = 1;
      background_blur = 1;
      window_padding_width = 10;
      tab_bar_style = "fade";
      tab_fade = 1;
      active_tab_font_style = "bold";
      inactive_tab_font_style = "bold";
      bold_font = "auto";
      italic_font = "auto";
      bold_italic_font = "auto";
      background_opacity = 0.85;
    };
  };

  # wayland.windowManager.hyprland = {
  #enable = true; # enable Hyprland
  #package = null;
  #    portalPackage = null;

  #};

  programs.git = {
    enable = true;
    settings.user.name = "achillesgh";
    settings.user.email = "achillesgh@proton.me";
    signing = {
      key = "39401C866F3B879FDC6CA2A39CB1383F1B41B400";
      signByDefault = true;
      format = "openpgp";
    };
  };
  programs.quickshell = {
    enable = true;
  };

  services.udiskie = {
    enable = true;
    tray = "auto";
    automount = false;
  };

  programs.gpg.enable = true;
  services.gpg-agent = {
    enable = true;
    pinentry.package = pkgs.pinentry-qt;
  };

  programs.noctalia.enable = true;

  # services.kdeconnect.enable = true;
}
