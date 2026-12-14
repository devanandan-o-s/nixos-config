{ pkgs, ... }:
{
  users.users.daito = {
    isNormalUser = true;
    description = "daito";
    shell = pkgs.fish;
    extraGroups = [
      "wheel"
      "networkmanager"
      "video"
    ];
  };
}
