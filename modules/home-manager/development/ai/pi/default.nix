{
  self,
  homeDir,
  pkgs,
  config,
  lib,
  ...
}:
let
  inherit (self.lib) mkEnabledOption;
  cfg = config.x.home.development.ai.pi;
  mcpCfg = config.x.home.development.ai.mcpServers;
  ctxCfg = config.x.home.development.ai.context;
  sandboxCfg = config.x.home.development.ai.sandbox;
  jsonFormat = pkgs.formats.json { };

  agentDir = "${config.xdg.configHome}/pi/agent";
  moduleDir = "${homeDir}/.dotfiles/modules/home-manager/development/ai/pi";

  sandboxedPi = pkgs.writeShellApplication {
    name = "pi";
    text = ''
      exec ${lib.getExe sandboxCfg.package} run --profile nolabs-ai/pi ${lib.optionalString pkgs.stdenv.hostPlatform.isDarwin "--allow-launch-services"} -- ${lib.getExe cfg.package} "$@"
    '';
  };

  effectivePackage = if sandboxCfg.enable && cfg.package != null then sandboxedPi else cfg.package;
in
{
  options.x.home.development.ai.pi = {
    enable = mkEnabledOption "pi harness";

    package = lib.mkOption {
      type = lib.types.nullOr lib.types.package;
      default = self.inputs.llm-agents.packages.${pkgs.stdenv.hostPlatform.system}.pi;
    };
  };

  config = lib.mkIf (config.x.home.development.enable && cfg.enable) {
    home.packages = lib.optional (effectivePackage != null) effectivePackage;

    home.sessionVariables.PI_CODING_AGENT_DIR = agentDir;

    xdg.configFile = {
      "pi/agent/settings.json".source = config.lib.file.mkOutOfStoreSymlink "${moduleDir}/settings.json";
      "pi/agent/themes/theme.json".source = config.lib.file.mkOutOfStoreSymlink "${moduleDir}/theme.json";
      "pi/agent/AGENTS.md".text = ctxCfg.renderedFor "pi";
    }
    // lib.optionalAttrs mcpCfg.enable {
      "pi/agent/mcp.json".source = jsonFormat.generate "pi-mcp.json" {
        mcpServers = mcpCfg.servers;
      };
    };
  };
}
