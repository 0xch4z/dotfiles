{
  pkgs,
  lib,
  config,
  homeDir,
  ...
}:
{
  config = lib.mkIf (config.x.profile.workstation && pkgs.stdenv.hostPlatform.isDarwin) {
    x.home.tools.containers.colima.enable = true;
    x.home.desktop.backend = lib.mkDefault "rift";
    x.home.hotkeys.enable = true;
    x.home.applications.utility.caffeine.enable = true;
    x.home.applications.utility.gitify.enable = true;
    x.home.fonts.apple-nerdfont.enable = true;

    x.home.theme.font.mono = "SFMono Nerd Font";

    home.activation = {
      "setWallpaper" = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
        set -e
        echo "[+] setting wallpaper"

        /usr/bin/osascript -e 'tell application "Finder" to set desktop picture to POSIX file "${homeDir}/.dotfiles/assets/philly-light.jpg"'
      '';
    };
  };
}
