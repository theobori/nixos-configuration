{
  config,
  pkgs,
  lib,
  namespace,
  ...
}:
let
  inherit (lib) mkIf;
  inherit (lib.${namespace}) mkBoolOpt;

  cfg = config.${namespace}.editors.emacs.packages.md-to-org;
in
{
  options.${namespace}.editors.emacs.packages.md-to-org = {
    enable = mkBoolOpt false "Whether or not to enable my emacs md-To-Org code.";
  };

  config = mkIf cfg.enable {
    home.packages = with pkgs; [ pandoc ];
    programs.emacs = {
      extraConfig = ''
        (defun my/markdown-to-org-region (start end)
          "Convert Markdown formatted text in region (START, END) to Org.

        This command requires that pandoc (man page `pandoc(1)') be
        installed."
          (interactive "r")
          (shell-command-on-region
           start end
           "pandoc -f markdown -t org --wrap=preserve" t t))
      '';
    };
  };
}
