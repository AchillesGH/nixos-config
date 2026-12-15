{
  lib,
  config,
  pkgs,
  ...
}: {
  programs.noctalia.systemd.enable = true;
  programs.noctalia.settings = {
    shell = {
      polkit_agent = true;
      launch_apps_as_systemd_services = false;
      launch_apps_custom_command = "uwsm-app -- $CMD";
      panel = {
        open_near_click_control_center = true;
        control_center_placement = "floating";
        control_center_position = "auto";
        transparency_mode = "glass";
      };
      screenshot = {
        save_to_file = true;
        directory = "${config.xdg.userDirs.pictures}/Screenshots";
        format = "jxl";
        quality = 100;
      };
    };
    lockscreen = {
      transition = ["crt" "melt"];
    };
    wallpaper = {
    };
    idle = {
      behavior = {
        lock = {
          enabled = true;
          action = "lock";
          timeout = 300;
        };

        screen-off = {
          enabled = true;
          action = "screen_off";
          timeout = 660;
        };
        suspend = {
          enabled = true;
          action = "lock_then_suspend";
          timeout = 900;
        };
      };
    };
    bar = {
      default = {
        margin_ends = 0;
        concave_edge_corners = true;
        background_opacity = 0.7;
        radius_top_left = 0;
        radius_top_right = 0;
        font_scale = 1.25;
        start = ["launcher" "workspaces" "active_window"];
        end = ["privacy" "tray" "sysmon" "notifications" "network" "bluetooth" "volume" "brightness" "battery" "session"];
      };
    };
    theme = {
      templates = {
        enable_builtin_templates = true;
        enable_community_templates = true;
        builtin_ids = ["kitty" "helix" "hyprland" "gtk3" "gtk4" "qt" "luciole" "btop" "steam"];
        community_ids = ["zen-browser"];
        user.starship = {
          input_path = "$XDG_CONFIG_HOME/noctalia/templates/starship.toml";
          output_path = "$XDG_CONFIG_HOME/starship.toml";
        };
      };
    };
  };
  services.hyprpaper = {
    enable = true;
    settings = {
      splash = false;
      wallpaper = [
        {
          monitor = "";
          fit_mode = "fill";
        }
      ];
    };
  };

  systemd.user.services = {
    cliphist.Service.Slice = "background.slice";
    cliphist-images.Service.Slice = "background.slice";
    hyprpaper.Service.Slice = "background.slice";
  };
  systemd.user.services.kdeconnect.Service.Environment = lib.mkForce ""; # fix for upstream issue where env is reset breaking `run command`.

  xdg.portal = {
    enable = true;
    xdgOpenUsePortal = true;
    extraPortals = [pkgs.xdg-desktop-portal-gtk];
  };

  wayland.windowManager.hyprland = {
    enable = true;
    configType = "lua";
    xwayland.enable = true;
    systemd.enable = false;
    extraConfig = ''
      ${builtins.readFile ./hyprland.lua}
      hl.permission({ binary = "${pkgs.noctalia}/bin/.noctalia-wrapped", type = "screencopy", mode = "allow" })
      hl.permission({ binary = [[${pkgs.xdg-desktop-portal-hyprland}/libexec/\.xdg-desktop-portal-hyprland-wrapped]], type = "screencopy", mode = "allow" })
    '';
  };

  xdg.configFile."uwsm/env".source = "${config.home.sessionVariablesPackage}/etc/profile.d/hm-session-vars.sh";
}
