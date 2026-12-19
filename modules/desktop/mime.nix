
{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    gthumb
    evince
    neovim
  ];

  xdg.mime.defaultApplications = {
    # Browser
    "text/html" = "brave-origin.desktop";
    "x-scheme-handler/http" = "brave-origin.desktop";
    "x-scheme-handler/https" = "brave-origin.desktop";
    "x-scheme-handler/about" = "brave-origin.desktop";
    "x-scheme-handler/unknown" = "brave-origin.desktop";

    # Video
    "video/mp4" = "mpv.desktop";
    "video/x-matroska" = "mpv.desktop";
    "video/webm" = "mpv.desktop";
    "video/x-msvideo" = "mpv.desktop";

    # Images
    "image/jpeg" = "org.gnome.gthumb.desktop";
    "image/png" = "org.gnome.gthumb.desktop";
    "image/webp" = "org.gnome.gthumb.desktop";
    "image/gif" = "org.gnome.gthumb.desktop";
    "image/bmp" = "org.gnome.gthumb.desktop";
    "image/tiff" = "org.gnome.gthumb.desktop";
    "image/svg+xml" = "org.gnome.gthumb.desktop";

    # PDF
    "application/pdf" = "org.gnome.Evince.desktop";

    # Text
    "text/plain" = "neovim.desktop";

    # Telegram
    "x-scheme-handler/tg" = "org.telegram.desktop.desktop";
    "x-scheme-handler/tonsite" = "org.telegram.desktop.desktop";
  };
}
