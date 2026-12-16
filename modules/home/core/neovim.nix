{
  flake.homeModules.neovim = {
    self',
    config,
    pkgs,
    ...
  }: {
    programs.neovim = {
      enable = true;
      package = self'.packages.neovim;
    };

    xdg.dataFile."applications/org.neovim.nvim.desktop".source = pkgs.runCommandLocal "org.neovim.nvim.desktop" {} ''
      sed 's|^Icon=.*|Icon=nvim|' ${config.programs.neovim.finalPackage}/share/applications/org.neovim.nvim.desktop > $out
    '';
  };
}
