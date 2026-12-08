{ pkgs, ... }:
{
  users.users.daito = {
    isNormalUser = true;
    description = "daito";
    extraGroups = [
      "wheel"
      "networkmanager"
      "video"
    ];
  };
}
