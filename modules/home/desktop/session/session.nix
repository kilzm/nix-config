{self, ...}: {
  flake.homeModules.session = {
    imports = with self.homeModules; [
      fluctus
      hyprland
      hypridle
      hyprlock
      wallpaper
      hyprlock
      hyprsunset
    ];

    services.gnome-keyring = {
      enable = true;
      components = ["secrets"];
    };
  };
}
