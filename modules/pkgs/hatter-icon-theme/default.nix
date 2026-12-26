let
  drv = {
    lib,
    stdenvNoCC,
    fetchFromGitHub,
    gtk4,
  }:
    stdenvNoCC.mkDerivation {
      pname = "hatter-icon-theme";
      version = "0-unstable-2026-10-21";

      src = fetchFromGitHub {
        owner = "Mibea";
        repo = "Hatter";
        rev = "V4.4";
        hash = "sha256-ogMjUuyHVX5Ql788wva5Otg0boeywk8ZIvo11ab8zv8=";
      };

      nativeBuildInputs = [gtk4];

      dontCheckForBrokenSymlinks = true;

      installPhase = ''
        runHook preInstall

        mkdir -p $out/share/icons
        cp -r "Hatter" "$out/share/icons/Hatter"

        ln -s ausweisapp.svg "$out/share/icons/Hatter/scalable/apps/AusweisApp.svg"
        ln -s ImHex.svg "$out/share/icons/Hatter/scalable/apps/imhex.svg"
        cp ${./extra-icons/msga.svg} "$out/share/icons/Hatter/scalable/apps/msga.svg"

        runHook postInstall
      '';

      meta = {
        description = "Hatter icon theme — rounded-square icons preserving each app's identity";
        homepage = "https://github.com/Mibea/Hatter";
        license = lib.licenses.gpl3Plus;
        platforms = lib.platforms.linux;
      };
    };
in {
  perSystem = {pkgs, ...}: {
    packages.hatter-icon-theme = pkgs.callPackage drv {};
  };
}
