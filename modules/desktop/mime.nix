
{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    mpv
  ];

  # Emacs client desktop entry
  xdg.desktopEntries.emacsclient = {
    name = "Emacs";
    genericName = "Text Editor and Viewer";
    exec = "${pkgs.emacs-pgtk}/bin/emacsclient -c -n -a \"\" %F";
    terminal = false;
    type = "Application";
    mimeType = [
      "text/plain"
      "application/pdf"
      "image/png"
      "image/jpeg"
      "image/gif"
      "image/webp"
      "image/bmp"
      "image/tiff"
      "image/svg+xml"
    ];
    categories = [ "Utility" "TextEditor" ];
  };

  # Default applications
  xdg.mime.defaultApplications = {
    # Browser
    "text/html" = "brave-origin.desktop";
    "x-scheme-handler/http" = "brave-origin.desktop";
    "x-scheme-handler/https" = "brave-origin.desktop";
    "x-scheme-handler/about" = "brave-origin.desktop";
    "x-scheme-handler/unknown" = "brave-origin.desktop";

    # Video player
    "video/mp4" = "mpv.desktop";
    "video/x-matroska" = "mpv.desktop";
    "video/webm" = "mpv.desktop";
    "video/x-msvideo" = "mpv.desktop";

    # Image viewer
    "image/jpeg" = "emacsclient.desktop";
    "image/png" = "emacsclient.desktop";
    "image/webp" = "emacsclient.desktop";
    "image/gif" = "emacsclient.desktop";
    "image/bmp" = "emacsclient.desktop";
    "image/tiff" = "emacsclient.desktop";
    "image/svg+xml" = "emacsclient.desktop";

    # PDF viewer
    "application/pdf" = "emacsclient.desktop";

    # Text editor
    "text/plain" = "emacsclient.desktop";

    # Telegram
    "x-scheme-handler/tg" = "org.telegram.desktop.desktop";
    "x-scheme-handler/tonsite" = "org.telegram.desktop.desktop";
  };
}
