{ pkgs, ... }: {
  imports = [
    ./hardware-configuration.nix
  ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "chark0";
  networking.networkmanager.enable = true;

  services.openssh = {
    enable = true;
    settings = {
      PasswordAuthentication = false;
      PermitRootLogin = "no";
    };
  };

  environment.pathsToLink = [
    "/share/applications"
    "/share/xdg-desktop-portal"
  ];

  users.users.char = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "networkmanager"
    ];
    shell = pkgs.fish;
  };

  services.k3s = {
    enable = true;
    role = "server";
  };

  networking.firewall.allowedTCPPorts = [ 6443 ];

  environment.systemPackages = with pkgs; [ k3s ];

  fileSystems."/mnt/das" = {
    device = "/dev/disk/by-uuid/34cdc7db-db6a-4d83-832b-4ad96dd7bdf7";
    fsType = "ext4";
    options = [ "nofail" "x-systemd.device-timeout=120" ];
  };

  time.timeZone = "America/New_York";

  system.stateVersion = "24.11";
}
