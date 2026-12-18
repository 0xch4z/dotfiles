{ pkgs, ... }: {
  ids.uids.nixbld = 300;

  networking.hostName = "charstu";
  networking.computerName = "charstu";
  networking.localHostName = "charstu";

  system.primaryUser = "char";

  users.users.char = {
    name = "char";
    home = "/Users/char";
    shell = pkgs.fish;
  };

  system.defaults.dock.tilesize = 75;
  system.defaults.NSGlobalDomain._HIHideMenuBar = true;

  services.openssh.enable = true;

  nix = {
    enable = false;
    settings.trusted-users = [
      "root"
      "char"
    ];
  };
}
