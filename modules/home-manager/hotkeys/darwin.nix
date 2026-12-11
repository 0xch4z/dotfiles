{
  config,
  lib,
  pkgs,
  ...
}:
let
  terminal = config.x.home.applications.terminal.default;
in
{
  config = lib.mkIf (config.x.home.hotkeys.enable && pkgs.stdenv.hostPlatform.isDarwin) {
    services.skhd = {
      enable = true;
      config = ''
        cmd - space : ${lib.getExe pkgs.unstable.vicinae} toggle
        cmd - p : ${lib.getExe pkgs.unstable.vicinae} 'vicinae://launch/@bl4zee1g/store.vicinae.bitwarden/browse-vault?toggle=true'
        cmd - return : open --new -a ${lib.getExe terminal}
      ''
      + lib.optionalString config.x.home.taskbar.sketchybar.enable ''
        alt + shift - s : ${lib.getExe pkgs.sketchybar} --reload
      '';
    };
  };
}
