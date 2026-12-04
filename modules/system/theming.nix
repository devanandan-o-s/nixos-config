{ pkgs, ... }:
{
  qt.enable = true; # makes Qt plugins (qt6ct) visible from system packages

  environment.sessionVariables = {
    QT_QPA_PLATFORMTHEME = "qt6ct";
    NIXOS_OZONE_WL = "1"; # Brave / VS Code use native Wayland
  };

  environment.systemPackages = with pkgs; [
    libsForQt5.qt5ct
    bibata-cursors
    hicolor-icon-theme
    xsettingsd
  ];
}
