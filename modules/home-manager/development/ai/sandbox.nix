{
  self,
  pkgs,
  config,
  lib,
  ...
}:
let
  inherit (self.lib) mkEnabledOption;
  cfg = config.x.home.development.ai.sandbox;
in
{
  options.x.home.development.ai.sandbox = {
    enable = mkEnabledOption "enable nono sandbox";

    package = lib.mkOption {
      type = lib.types.package;
      default = self.inputs.llm-agents.packages.${pkgs.stdenv.hostPlatform.system}.nono;
    };
  };

  config = lib.mkIf (config.x.home.development.enable && cfg.enable) {
    home.packages = [ cfg.package ];
  };
}
