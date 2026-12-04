{ pkgs, inputs, ... }:
{
  environment.systemPackages = [
    inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default
    pkgs.sound-theme-freedesktop # your config uses sound_theme = "freedesktop"
  ];

  services.upower.enable = true;
}
