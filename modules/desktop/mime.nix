{ pkgs, ... }:

{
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
    "image/jpeg" = "com.github.PintaProject.Pinta.desktop";
    "image/png" = "com.github.PintaProject.Pinta.desktop";
    "image/webp" = "com.github.PintaProject.Pinta.desktop";
    "image/gif" = "com.github.PintaProject.Pinta.desktop";
    "image/bmp" = "com.github.PintaProject.Pinta.desktop";
    "image/tiff" = "com.github.PintaProject.Pinta.desktop";
    "image/svg+xml" = "com.github.PintaProject.Pinta.desktop";

    # PDF
    "application/pdf" = "org.gnome.Evince.desktop";

    # Text
    "text/plain" = "neovim.desktop";

    # Telegram
    "x-scheme-handler/tg" = "org.telegram.desktop.desktop";
    "x-scheme-handler/tonsite" = "org.telegram.desktop.desktop";
  };
}