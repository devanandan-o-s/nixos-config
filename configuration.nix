{ ... }:

{
  imports = [
    # ---- system ----
    ./modules/system/nix.nix
    ./modules/system/boot.nix
    ./modules/system/networking.nix
    ./modules/system/locale.nix
    ./modules/system/audio.nix
    ./modules/system/bluetooth.nix
    ./modules/system/fonts.nix
    ./modules/system/users.nix
    ./modules/system/services.nix
    ./modules/system/theming.nix
    ./modules/system/appimage.nix

    # ---- desktop ----
    ./modules/desktop/mango.nix
    ./modules/desktop/noctalia.nix
    ./modules/desktop/sddm.nix
    ./modules/desktop/portals.nix
    ./modules/desktop/luciole.nix
    ./modules/desktop/fish.nix
    ./modules/desktop/emacs.nix
    ./modules/desktop/packages.nix
    ./modules/desktop/mime.nix
  ];
}
