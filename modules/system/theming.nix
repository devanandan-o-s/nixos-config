{ pkgs, ... }:
{
  qt.enable = true;

  environment.sessionVariables = {
    QT_QPA_PLATFORMTHEME = "qt6ct";
    NIXOS_OZONE_WL = "1"; # Brave / VS Code use native Wayland
  };

  environment.systemPackages = with pkgs; [
#    libsForQt5.qt5ct
#    bibata-cursors
    hicolor-icon-theme
    nwg-look qt6Packages.qt6ct 
    xsettingsd
  ];
}
