
{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [

    #---- gui applications ----
    brave-origin
    kitty
    telegram-desktop
    localsend
    proton-vpn

    #--- media viewer ----
    haruna gthumb evince yazi

    # --- noctalia  utils ---
    noctalia luciole

    # ----  CLI utils----
    bat eza fd ripgrep btop zoxide fzf jq
    fastfetch cmatrix
    stow tree

    # ---- networking & downloads ----
    curl wget aria2 
    unzip zip p7zip
    git gh ghgrab
    android-tools

    # ---- system monitoring & hardware ----
    ncdu pciutils usbutils lshw smartmontools
    intel-gpu-tools libva-utils
    brightnessctl playerctl pamixer

    # ---- Wayland utilities ----
    wl-clipboard grim slurp
    xdg-utils xdg-user-dirs # xdg-open; run `xdg-user-dirs-update` once

    # ---- storage & disk management ----
    ntfs3g

    # ---- development & programming ----
    neovim vscode-fhs
    tree-sitter python3 luarocks lazygit lua
    gcc gnumake cmake

    # --- wayaland and de essentials ----
    wayland-utils drm_info wlopm

    # ---- Nix utilities ----
    nvd nix-output-monitor alejandra

    # ---- miscellaneous system utilities ----
    file which psmisc

  ];
}

