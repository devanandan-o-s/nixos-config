{ pkgs, ... }:
{

  services.displayManager.noctalia-greeter = {
    enable = true;
    settings = {
      cursor.size = 28;
      keyboard.layout = "us";
    };
  };
}
