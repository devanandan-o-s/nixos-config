{ pkgs,pkgs-unstable, ... }:
{
  environment.systemPackages = with pkgs; [
    # ---- apps ----
    brave-origin
    kitty
    neovim 
    localsend
    telegram-desktop
    proton-vpn
    pkgs-unstable.mango

    # ---- your utilities ----
    btop yazi zoxide fastfetch fzf ripgrep eza bat tree fd 
    curl wget unzip zip p7zip stow git android-tools gparted
    wl-clipboard grim slurp brightnessctl playerctl pamixer
    gh ghgrab tree-sitter aria2  android-tools haruna gthumb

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
