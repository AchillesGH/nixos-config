{pkgs, ...}: {
  imports = [
    ./hardware-configuration.nix
    ./boot.nix
    ./fs.nix
    ./time.nix
    ./intel.nix
    ./power.nix
    ./security.nix
    ./network.nix
    ./audio.nix
    ./bluetooth.nix
    ./virtualization.nix
    ./mgmt.nix
    ./fonts.nix
    ./users.nix
    ./greetd.nix
  ];

  documentation.dev.enable = true;

  sops = {
    defaultSopsFile = ../secrets.yaml;
    age.keyFile = "/var/lib/sops-nix/keys.txt";
    useTmpfs = true;
    secrets = {
      main_user_pwd_hash = {};
    };
  };

  nix = {
    settings.auto-optimise-store = true;
    package = pkgs.lixPackageSets.stable.lix;
    settings = {
      trusted-users = ["confman"];
      experimental-features = [
        "nix-command"
        "flakes"
      ];
      allowed-users = [
        "confman"
        "@wheel"
      ];
    };
  };
  nixpkgs.config.allowUnfree = true;
  nixpkgs.config.android_sdk.accept_license = true;

  xdg.portal.enable = true;
  xdg.portal.extraPortals = [
    pkgs.xdg-desktop-portal-gtk
  ];
  xdg.portal.config.common.default = "*";
  systemd.oomd.enable = true;
  services.fwupd.enable = true;
  services.flatpak.enable = true;
  services.kmscon.enable = true;
  services.scx-loader.enable = true;
  services.smartd.enable = true;
  services.systembus-notify.enable = true;

  programs.bat.enable = true;
  programs.fish.enable = true;
  programs.steam.enable = true;
  programs.dconf.enable = true;
  programs.nh.enable = true;
  programs.fuse.enable = true; # for xdg-desktop-porta-gtk
  programs.ssh.startAgent = true;

  environment.systemPackages = with pkgs; [
    vim
    wget
    sbctl
    git
    alejandra
    usbutils
    tzdata
    packet
    android-tools
    parted
    stylua
    google-authenticator
    gpg-tui
    ffmpeg-full
    age
    man-pages
    man-pages-posix
    diceware
    zbar
    qrencode
    sops
  ];
  boot.kernel.sysctl = {
    "vm.swappiness" = 90;
  };

  system.stateVersion = "26.11";

  console.earlySetup = true;
  services.kmscon = {
    config = {
      font-size = 22;
      hwaccel = false;
      font-name = "Maple Mono";
    };
    extraOptions = "--term xterm-256color";
  };
  services.scx-loader = {
    config = {
      default_sched = "scx_lavd";
      "scheds.scx_lavd" = {
        auto_mode = ["--autopower"];
      };
    };
  };

  programs.bat.extraPackages = with pkgs.bat-extras; [
    batdiff
    batman
    prettybat
  ];
  programs.nh = {
    clean.enable = true;
    clean.extraArgs = "--keep-since 4d --keep 3";
    flake = "/home/confman/system";
  };

  programs.steam = {
    extraPackages = with pkgs; [
      gamescope
    ];
  };

  hardware.block.scheduler."nvme[0-9]*" = "kyber";
  services.smartd = {
    autodetect = true;
    notifications.systembus-notify.enable = true;
  };
}
