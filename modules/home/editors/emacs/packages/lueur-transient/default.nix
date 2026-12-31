{
  config,
  lib,
  namespace,
  inputs,
  system,
  pkgs,
  ...
}:
let
  inherit (lib) mkIf;
  inherit (lib.${namespace}) mkBoolOpt;

  cfg = config.${namespace}.editors.emacs.packages.lueur-transient;
in
{
  options.${namespace}.editors.emacs.packages.lueur-transient = {
    enable = mkBoolOpt false "Whether or not to enable the emacs Lueur-transient package.";
  };

  config = mkIf cfg.enable {
    home.packages = with pkgs; [ lueur ];
    programs.emacs = {
      extraPackages = (_: [ inputs.lueur-transient.packages.${system}.default ]);
      extraConfig = ''
        (use-package lueur-transient)
      '';
    };
  };
}
