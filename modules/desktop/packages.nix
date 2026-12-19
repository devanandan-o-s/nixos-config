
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
    mpv gthumb evince yazi

    #--- shell utilities ----
    btop stow
    zoxide fzf fastfetch

    # --- noctalia utils ---
    noctalia luciole

    # ---- modern CLI replacements ----
    bat eza fd ripgrep tree

    # ---- networking & downloads ----
    curl wget aria2 
    unzip zip p7zip
    git gh ghgrab
    android-tools

    # ---- system monitoring & hardware ----
    ncdu pciutils usbutils lshw smartmontools
    intel-gpu-tools intel-media-driver libva-utils
    brightnessctl playerctl pamixer

    # ---- Wayland utilities ----
    wl-clipboard grim slurp
    xdg-utils xdg-user-dirs # xdg-open; run `xdg-user-dirs-update` once

    # ---- storage & disk management ----
    ntfs3g

    # ---- development & programming ----
    neovim 
    tree-sitter python3 luarocks lazygit
    gcc gnumake cmake


    # --- wayaland and de essentials ----
    wayland-utils drm_info wlopm

    # ---- Nix utilities ----
    nvd nix-output-monitor alejandra

    # ---- miscellaneous system utilities ----
    file which psmisc

  ];
}

