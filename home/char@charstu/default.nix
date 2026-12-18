{
  user,
  pkgs,
  ...
}:
{
  #x.profile.workstation = true;
  x.profile.personal = true;

  programs.home-manager.enable = true;

  x.home = {
    desktop.backend = "rift";
    applications.launcher.enable = true;
    development.enable = true;
    development.ai.claude.enable = true;
    fonts.enable = false;
    editor.neovim.enable = true;
    applications.terminal.kitty.enable = true;
    tools = {
      coreutils = "full";
      file.enable = true;
      io.enable = true;
      networking.enable = true;
      #productivity.enable = true;
    };
  };

  x.home.editor.neovim.nightly = true;
  x.home.taskbar.sketchybar.enable = true;

  home.packages = with pkgs; [
    #x.apple-nerdfont
  ];

  home.stateVersion = "26.05";
  home.homeDirectory = "/Users/${user}";
}
