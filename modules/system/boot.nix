{ pkgs, ... }:
{
  boot.kernelPackages = pkgs.linuxPackages_latest;

  boot.kernelParams = [
    "i915.enable_psr=0"
    "i915.enable_fbc=0"
    "i915.enable_dc=0"
  ];


  boot.loader = {
    timeout = 3;
    efi = {
      canTouchEfiVariables = true;
      efiSysMountPoint = "/boot/efi"; # TODO: must match where your ESP is mounted
    };
    grub = {
      enable = true;
      efiSupport = true;
      device = "nodev";          # UEFI: no disk device needed
      useOSProber = true;        # adds "Windows Boot Manager" entry on each rebuild
      configurationLimit = 20;   # keep the last 20 generations in the menu
    };
  };
  time.hardwareClockInLocalTime = true;

  systemd.services.NetworkManager-wait-online.enable = false;

  boot.supportedFilesystems = [ "ntfs" ];

  environment.systemPackages = [ pkgs.efibootmgr pkgs.os-prober ];

}
