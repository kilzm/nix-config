{
  flake.homeModules.wallpaper = {
    pkgs,
    config,
    lib,
    ...
  }: {
    home.packages = with pkgs; [
      (waypaper.overrideAttrs (_: {
        version = "2.9";
        src = fetchFromGitHub {
          owner = "anufrievroman";
          repo = "waypaper";
          tag = "2.9";
          hash = "sha256-WrtbA1V+JBimr+VR0rOf/FFT6tzUXCvV8Ut8O1M2ElQ=";
        };
      }))
      awww
    ];

    home.file."wallpapers".source = ./wallpapers;

    xdg.configFile."waypaper/config.ini".text = lib.generators.toINI {} {
      Settings = {
        folder = "${config.home.homeDirectory}/wallpapers";
        post_command = "ln -sf $wallpaper ~/.wallpaper";
        backend = "awww";
        awww_transition_type = "grow";
        awww_transition_fps = 60;
      };
    };

    wayland.windowManager.hyprland.extraLuaFiles."conf.awww" = {
      content =
        # lua
        ''
          hl.on("hyprland.start", function()
            hl.exec_cmd("awww-daemon")
          end)
        '';
    };
  };
}
