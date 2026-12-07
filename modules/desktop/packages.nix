{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    # ---- apps ----
    brave-origin
    kitty
    neovim
    localsend
    telegram-desktop
    haruna
    gthumb
    proton-vpn
    gparted

    # ---- your utilities ----
    btop yazi zoxide fastfetch git fzf ripgrep eza bat tree
    curl wget unzip zip p7zip android-tools stow
    wl-clipboard grim slurp brightnessctl playerctl pamixer
    nwg-look qt6Packages.qt6ct
    gh ghgrab tree-sitter aria2
    gcc gnumake meson mesa binutils ninja libmpc

    # ---- extra CLI tools ----
    file which psmisc
    pciutils usbutils lshw     # lspci, lsusb, lshw
    smartmontools
    ntfs3g 
    intel-media-driver libva-utils intel-gpu-tools
    nvd nix-output-monitor
    xdg-utils xdg-user-dirs    # xdg-open; run `xdg-user-dirs-update` once
    ncdu
  ];
}
