{self, ...}: {
  flake.nixosModules.eris = _: {
    home-manager.users.kilianm = {
      imports = with self.homeModules; [
        core
        desktop
        gaming
      ];

      wayland.windowManager.hyprland.extraLuaFiles."conf.eris" = {
        content = let
          xiaomi = "\"desc:Xiaomi Corporation Mi Monitor 3342300003039\"";
          dell = "\"desc:Dell Inc. DELL U2415 7MT0169R0CLS\"";
        in
          # lua
          ''
            hl.monitor({
                output = ${dell},
                mode = "1920x1200@59.95",
                position = "0x0",
                scale = 1,
            })
            hl.monitor({
                output = ${xiaomi},
                mode = "2560x1440@165.00",
                position = "1920x0",
                scale = 1,
            })

            for i = 1, 10 do
                local monitor =
                    i % 2 == 1 and ${xiaomi}
                    or ${dell}
                hl.workspace_rule({
                    workspace = tostring(i),
                    monitor = monitor,
                    default = i <= 2,
                })
            end

            hl.window_rule({ match = { class = "^steam_app.*" }, monitor = ${xiaomi} })
          '';
      };

      home.stateVersion = "26.05";
    };
  };
}
