{
  config,
  lib,
  namespace,
  ...
}:
let
  inherit (lib) mkIf;
  inherit (lib.${namespace}) mkBoolOpt enabled disabled;

  cfg = config.${namespace}.roles.desktop;
in
{
  options.${namespace}.roles.desktop = {
    enable = mkBoolOpt false "Enable desktop suite.";
  };

  config = mkIf cfg.enable {
    # Fixes tray icons: https://github.com/nix-community/home-manager/issues/2064#issuecomment-887300055
    systemd.user.targets.tray = {
      Unit = {
        Description = "Home Manager System Tray";
        Requires = [ "graphical-session-pre.target" ];
      };
    };

    ${namespace} = {
      # keep-sorted start block=yes newline_separated=yes
      browsers = {
        firefox = disabled;
        # error: 'floorp-bin' has been removed due to limited maintainer capacity to keep up with updates, as well as no committer being listed as maintainer.
        #
        floorp = enabled;
        librewolf = enabled;
        lagrange = enabled;
        gophie = enabled;
        nyxt = enabled;
        tor-browser = disabled;
      };

      cli = {
        programs = {
          ratiomaster = enabled;
          xkill = enabled;
          nine-ports = enabled;
        };
        terminals = {
          syncterm = enabled;
          kitty = enabled;
        };
      };

      multimedia = {
        mpv = enabled;
        calibre = enabled;
        obs-studio = enabled;
        pavucontrol = enabled;
        pamixer = enabled;
        resonance = disabled;
        tauon = enabled;
        openshot = enabled;
      };

      services = {
        flameshot = enabled;
      };

      programs = {
        inkscape = enabled;
        libresprite = enabled;
        cambalache = disabled;
        obsidian = disabled;
        xclicker = enabled;
        qbittorrent = enabled;
        qdirstat = enabled;
        spicetify = enabled;
        pablodraw = enabled;
        libreoffice = enabled;
        localsend = enabled;
        shutter = enabled;
        bitwarden = enabled;
      };

      roles = {
        common = enabled;
        development = enabled;
      };

      system = {
        xdg-utils = enabled;
      };
      # keep-sorted end block=yes
    };
  };
}
