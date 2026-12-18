{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.x.home.applications.passwords;
in
{
  options.x.home.applications.passwords = {
    _1pass.enable = lib.mkEnableOption config "Enable 1Pass application";
    bitwarden.enable = lib.mkEnableOption config "Enable Bitwaden application";
  };

  config = {
    home.packages = [
      (lib.mkIf cfg._1pass.enable pkgs._1password-gui)
      (lib.mkIf cfg.bitwarden.enable pkgs.unstable.bitwarden-desktop)
    ];
  };
}
