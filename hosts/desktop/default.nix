{ pkgs, ... }:
{
  imports = [
    ../../configuration.nix
    ../../hardware-configuration.nix
  ];

  networking.hostName = "desktop";
  system.stateVersion = "26.05";
  hardware.graphics = {
    enable = true;
    extraPackages = with pkgs; [
      intel-media-driver
      vpl-gpu-rt
    ];
  };
  environment.sessionVariables = {
    LIBVA_DRIVER_NAME = "iHD";
  };

#nix.settings = {
 #extra-substituters = [ "https://noctalia.cachix.org" ];
  #extra-trusted-public-keys = [
   #"noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
   # ];
 # };
}
