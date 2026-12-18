
{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [

    #---- gui applications ----
    brave-origin
    kitty
    telegram-desktop
    localsend
    proton-vpn
    mpv
    emacs-pgtk
    luciole

    #--- shell utilities ----
    btop stow
    zoxide fzf fastfetch
    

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
    shellcheck pandoc vips ffmpegthumbnailer
    gcc gnumake cmake libtool


    # --- wayaland and de essentials ----
    wayland-utils drm_info wlopm noctalia

    # ---- Nix utilities ----
    nvd nix-output-monitor

    # ---- miscellaneous system utilities ----
    file which psmisc

  ];
}

