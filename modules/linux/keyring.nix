{
  config,
  lib,
  ...
}:
let
  cfg = config.x.services;
in
{
  options.x.services.keyring = {
    enable = lib.mkEnableOption "enable keyring";
  };

  config = lib.mkIf cfg.keyring.enable {
    services.gnome.gnome-keyring.enable = true;

    security.pam.services.greetd.enableGnomeKeyring = lib.mkIf config.services.greetd.enable true;
  };
}
