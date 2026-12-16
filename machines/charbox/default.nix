{
  self,
  pkgs,
  ...
}:
{
  imports = [
    ./hardware-configuration.nix
  ];

  nixpkgs.config.allowUnfree = true;
  nix.settings = {
    trusted-users = [ "ckenney" ];
  };

  x.hardware.nvidia.enable = true;
  boot.extraModprobeConfig = ''
    options nvidia NVreg_RegistryDwords=RMUseSwI2c=0x01;RMI2cSpeed=100
  '';
  x.hardware.audio.enable = true;
  x.hardware.keyd.enable = true;
  x.hardware.peripherals.enable = true;
  x.hardware.peripherals.motherboard = "amd";
  # not working right now
  # x.hardware.peripherals.colors =
  #   let
  #     ram = builtins.genList (i: if (i / 2) * 2 == i then "006BB6" else "FFFFFF") 12;
  #   in
  #   [
  #     ram
  #     ram
  #     [ "F58426" ]
  #     [ "006BB6" ]
  #     [ "F58426" ]
  #   ];
  x.programs.nix-ld.enable = true;
  x.programs.gaming.enable = true;
  x.desktop.wayland.enable = true;

  programs.hyprlock.enable = true;

  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };

  virtualisation.docker.enable = true;

  services.openssh = {
    ports = [ 22 ];
    settings = {
      PasswordAuthentication = false;
    };
  };

  services.tailscale = {
    enable = true;
    openFirewall = true;
    useRoutingFeatures = "client";
  };

  boot.loader = {
    systemd-boot.configurationLimit = 10;
    systemd-boot.extraEntries = {
      "windows.conf" = ''
        title Windows
        efi /EFI/Microsoft/Boot/bootmgfw.efi
      '';
    };
    timeout = 3;
  };

  networking.hostName = "charbox";
  networking.firewall.interfaces.enp12s0 = {
    allowedTCPPorts = [ 53317 ];
    allowedUDPPorts = [ 53317 ];
  };
  networking.networkmanager.enable = true;
  networking.networkmanager.ensureProfiles.profiles.charbox-lan = {
    connection = {
      id = "charbox-lan";
      type = "ethernet";
      interface-name = "enp12s0";
      autoconnect = true;
    };
    ipv4 = {
      method = "manual";
      address1 = "192.168.100.69/24,192.168.100.1";
      dns = "8.8.8.8;";
    };
    ipv6.method = "disabled";
  };

  users.users.ckenney = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "audio"
      "docker"
      "networkmanager"
    ];
    packages = with pkgs; [
      ffmpeg
      tree
    ];
    initialPassword = "2300";
  };

  x.services.keyring.enable = true;

  system.stateVersion = "24.11";
}
