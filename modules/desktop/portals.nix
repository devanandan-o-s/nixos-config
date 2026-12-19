{ inputs,pkgs,lib, ... }:
{
  xdg.portal = {
    enable = true;
    wlr.enable = true;
    extraPortals = [
 #   inputs.luciole.packages.${pkgs.stdenv.hostPlatform.system}.default
	  pkgs.xdg-desktop-portal-gtk
	  pkgs.xdg-desktop-portal-wlr
    ];
    config = {
      common = {
        default = [ "gtk" ];
        "org.freedesktop.impl.portal.FileChooser" = [ "luciole" "gtk" ];
      };
      mango = {
        default = lib.mkForce [ "wlr" "gtk" ];
        "org.freedesktop.impl.portal.FileChooser" = [ "luciole" "gtk" ];
      };
    };
  };
}
