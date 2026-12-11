{ lib, pkgs, ... }:
{
  options.x.home.applications.terminal.default = lib.mkOption {
    type = lib.types.package;
    default = pkgs.kitty;
  };

  imports = [
    ./alacritty.nix
    ./kitty.nix
  ];
}
