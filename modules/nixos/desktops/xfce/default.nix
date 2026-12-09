{
  config,
  lib,
  namespace,
  pkgs,
  ...
}:
let
  inherit (lib) mkIf;
  inherit (lib.${namespace}) mkBoolOpt;

  cfg = config.${namespace}.desktops.xfce;
in
{
  options.${namespace}.desktops.xfce = {
    enable = mkBoolOpt false "Enable XFCE.";
  };

  config = mkIf cfg.enable {
    services.xserver = {
      enable = true;
      desktopManager = {
        xterm.enable = false;
        xfce.enable = true;
      };
    };

    services.displayManager.defaultSession = "xfce";
    services.libinput.mouse.middleEmulation = false;

    environment = {
      systemPackages = with pkgs; [
        catfish
        gigolo
        orage
        xfburn
        xfce4-appfinder
        xfce4-clipman-plugin
        xfce4-cpugraph-plugin
        xfce4-dict
        xfce4-fsguard-plugin
        xfce4-genmon-plugin
        xfce4-netload-plugin
        xfce4-panel
        xfce4-pulseaudio-plugin
        xfce4-systemload-plugin
        xfce4-weather-plugin
        xfce4-whiskermenu-plugin
        xfce4-xkb-plugin
        xfdashboard
        xfce4-volumed-pulse
      ];
    };
  };
}
