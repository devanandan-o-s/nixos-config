
{ pkgs, ... }:

let
  emacsDesktopItem = pkgs.makeDesktopItem {
    name = "emacsclient";
    desktopName = "Emacs";
    genericName = "Text Editor and Viewer";
    exec = "${pkgs.emacs-pgtk}/bin/emacsclient -c -n -a \"\" %F";
    terminal = false;
    categories = [ "Utility" "TextEditor" ];
    mimeTypes = [
      "text/plain"
      "application/pdf"
      "image/jpeg"
      "image/png"
      "image/webp"
      "image/gif"
      "image/bmp"
      "image/tiff"
      "image/svg+xml"
    ];
  };
in
{
  environment.systemPackages = [
    pkgs.mpv
    emacsDesktopItem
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
    "image/jpeg" = "emacsclient.desktop";
    "image/png" = "emacsclient.desktop";
    "image/webp" = "emacsclient.desktop";
    "image/gif" = "emacsclient.desktop";
    "image/bmp" = "emacsclient.desktop";
    "image/tiff" = "emacsclient.desktop";
    "image/svg+xml" = "emacsclient.desktop";

    # PDF
    "application/pdf" = "emacsclient.desktop";

    # Text
    "text/plain" = "emacsclient.desktop";

    # Telegram
    "x-scheme-handler/tg" = "org.telegram.desktop.desktop";
    "x-scheme-handler/tonsite" = "org.telegram.desktop.desktop";
  };
}
