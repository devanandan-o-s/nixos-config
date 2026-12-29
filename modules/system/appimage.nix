{ pkgs, ... }:

{
  programs.appimage = {
    enable = true;
    package = pkgs.appimage-run.override {
      extraPkgs = pkgs: [
        pkgs.zstd
        pkgs.libpng
        pkgs.mpv-unwrapped
      ];
    };
  };
}