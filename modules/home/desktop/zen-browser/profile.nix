{
  flake.homeModules.zen-browser = {
    programs.zen-browser.profiles.default = {
      id = 0;
      search = {
        force = true;
        default = "ddg";
      };

      settings = {
        "xpinstall.signatures.required" = false;
      };

      keyboardShortcuts = [
        {
          id = "zen-compact-mode-toggle";
          key = "c";
          modifiers = {
            control = true;
            alt = true;
          };
        }
        {
          id = "zen-toggle-sidebar";
          key = "x";
          modifiers = {
            control = true;
            alt = true;
          };
        }
      ];

      pinsForce = true;
      pins = {
        "YouTube" = {
          url = "https://www.youtube.com/";
          isEssential = true;
          position = 101;
        };
        "Twitch" = {
          url = "https://www.twitch.tv/";
          isEssential = true;
          position = 102;
        };
        "GitHub" = {
          url = "https://www.github.com/";
          isEssential = true;
          position = 103;
        };
        "GMail" = {
          url = "https://mail.google.com/";
          isEssential = true;
          position = 104;
        };
        "TUM Moodle" = {
          url = "https://www.moodle.tum.de/";
          isEssential = true;
          position = 105;
        };
        "TUMonline" = {
          url = "https://campus.tum.de/tumonline/";
          isEssential = true;
          position = 106;
        };
      };
    };
  };
}
