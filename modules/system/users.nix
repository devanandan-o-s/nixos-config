{ pkgs, ... }:
{
  users.users.daito = {
    isNormalUser = true;
    description = "daito";
    shell = pkgs.zsh;
    extraGroups = [
      "wheel"
      "networkmanager"
      "video"
    ];
  };
}
