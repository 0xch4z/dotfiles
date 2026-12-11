{ lib, ... }:
{
  options.x.home.hotkeys.enable = lib.mkEnableOption "global hotkeys";

  imports = [ ./darwin.nix ];
}
