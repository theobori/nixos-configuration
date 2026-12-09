{
  config,
  lib,
  namespace,
  pkgs,
  ...
}:
let
  inherit (lib) mkIf optionalAttrs;
  inherit (lib.${namespace}) mkBoolOpt;

  cfg = config.${namespace}.desktops.addons.xfce;
in
{
  options.${namespace}.desktops.addons.xfce = {
    enable = mkBoolOpt false "Whether or not to enable xfce addons.";
  };

  config = mkIf cfg.enable {
    home.packages = with pkgs; [
      xfce4-icon-theme
      dracula-icon-theme
      pkgs.${namespace}.monolisa
    ];

    stylix = {
      targets.gtk.enable = false;
      targets.kde.enable = false;
      targets.gnome.enable = false;
      targets.qt.fonts.override = {
        sizes = {
          terminal = 11;
          applications = 10;
          popups = 11;
        };

        serif = {
          package = pkgs.${namespace}.monolisa;
          name = "MonoLisa";
        };

        sansSerif = {
          package = pkgs.${namespace}.monolisa;
          name = "MonoLisa";
        };

        monospace = {
          package = pkgs.${namespace}.monolisa;
          name = "MonoLisa";
        };

        emoji = {
          package = pkgs.noto-fonts-color-emoji;
          name = "Noto Color Emoji";
        };
      };
    };

    gtk = {
      enable = true;
      iconTheme = {
        name = "Tela-circle-dracula-dark"; # test Tela-circle-dracula if not working
        package = pkgs.tela-circle-icon-theme.override { colorVariants = [ "dracula" ]; };
      };
      theme = {
        name = "Dracula";
        package = pkgs.dracula-theme;
      };
      font = {
        name = "MonoLisa";
        size = 10;
      };
      gtk3.extraConfig = {
        Settings = ''
          gtk-application-prefer-dark-theme=1
        '';
      };
      gtk4.extraConfig = {
        Settings = ''
          gtk-application-prefer-dark-theme=1
        '';
      };
    };

    home.pointerCursor = {
      enable = true;
      gtk.enable = true;
      x11.enable = true;
      package = pkgs.bibata-cursors;
      name = "Bibata-Modern-Classic";
      size = 24;
    };

    xfconf = {
      settings = {
        xfce4-keyboard-shortcuts = {
          "commands/custom/<Super>r" = "xfce4-appfinder";
          "commands/custom/<Super>v" = "xfce4-popup-clipman";
        };
        xfwm4 = {
          "general/easy_click" = "Super";
        };
        xfce4-panel = {
          "panels" = [ 1 ];
          "panels/panel-1/output-name" = "Primary";
          "plugins/clipman/settings/save-on-quit" = true;
          "plugins/clipman/settings/max-texts-in-history" = 100;
        };
        xfce4-screensaver = {
          "saver/enabled" = false;
          "lock/enabled" = false;
        };
        pointers = {
          "Keychron_Keychron_Q2_Mouse/Acceleration" = 0;
          "Keychron_Keychron_Q2_Mouse/Properties/libinput_Accel_Profile_Enabled" = [
            0
            1
            0
          ];
          "Keychron_Keychron_Q2_Mouse/RightHanded" = true;
          "Keychron_Keychron_Q2_Mouse/Threshold" = 1;
        };
      }
      // (optionalAttrs config.stylix.enable {
        xfce4-desktop = {
          "backdrop/screen0/monitoreDP-1/workspace0/last-image" = config.stylix.image;
          "backdrop/screen0/monitorDP-2-1/workspace0/last-image" = config.stylix.image;
        };
      });
    };

    # handle bluetoothe device gesture
    services.mpris-proxy.enable = true;
  };
}
