
{ pkgs, ... }:

let
  sddm-astronaut =
    (pkgs.sddm-astronaut.override {
      embeddedTheme = "japanese_aesthetic";

      themeConfig = {
        HeaderTextColor = "#d5c4a1";
        Background = "Backgrounds/japanese_aesthetic1.png";
      };
}).overrideAttrs (oldAttrs: {
  installPhase = oldAttrs.installPhase + ''
    chmod -R u+w $out/share/sddm/themes/sddm-astronaut-theme

    mkdir -p $out/share/sddm/themes/sddm-astronaut-theme/Backgrounds

    cp ${./japanese_aesthetic1.png} \
      $out/share/sddm/themes/sddm-astronaut-theme/Backgrounds/japanese_aesthetic1.png
  '';
});

in
{
  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;

    package = pkgs.kdePackages.sddm;
    theme = "sddm-astronaut-theme";

    extraPackages = [
      sddm-astronaut
      pkgs.kdePackages.qtmultimedia
      pkgs.kdePackages.qtsvg
      pkgs.kdePackages.qtvirtualkeyboard
    ];
  };

  environment.systemPackages = [
    sddm-astronaut
  ];
}

