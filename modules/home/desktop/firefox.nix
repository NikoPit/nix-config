{
  config,
  firefoxAddons,
  pkgs,
  ...
}:

{
  stylix.targets.firefox.profileNames = [ "default" ];

  programs.firefox = {
    enable = true;
    configPath = "${config.xdg.configHome}/mozilla/firefox";

    # Don't pin extension buttons to the toolbar by default.
    policies.ExtensionSettings."*".default_area = "menupanel";

    profiles.default = {
      isDefault = true;
      path = "iuhwjerr.default";

      search.default = "ddg";

      settings = {
        # Hide the bookmarks toolbar
        "browser.toolbars.bookmarks.visibility" = "never";

        # Resume the previous session on startup
        "browser.startup.page" = 3;

        # Use a blank page as the homepage
        "browser.startup.homepage" = "about:blank";

        # Use vertical tabs
        "sidebar.verticalTabs" = true;

        # Force use firefox fonts for all websites
        "browser.display.use_document_fonts" = 0;

        # Disable picture-in-picture video
        "media.videocontrols.picture-in-picture.enabled" = false;

        # Disable tab detaching
        "browser.tabs.allowTabDetach" = false;

        # Display tabs inside the title bar
        "browser.tabs.inTitlebar" = 1;

        # Allow userChrome and userContent
        "toolkit.legacyUserProfileCustomizations.stylesheets" = true;

        # Dont display menu bar when pressing alt
        "ui.key.menuAccessKeyFocuses" = false;
      };

      userChrome = ''
        * {
          font-family: "${config.stylix.fonts.sansSerif.name}" !important;
        }

        #back-button,
        #forward-button {
          display: none !important;
        }

        #alltabs-button,
        #sidebar-button,
        #tracking-protection-icon-container {
          display: none !important;
        }

        #tabbrowser-tabs .tab-close-button {
          display: none !important;
        }

        @media (-moz-platform: macos) {
          .titlebar-buttonbox-container {
            display: none !important;
          }
        }

        @media (-moz-platform: linux) {
          .titlebar-button.titlebar-close {
            display: none !important;
          }
        }
      '';

      extensions.packages = with firefoxAddons.packages.${pkgs.stdenv.hostPlatform.system}; [
        ublock-origin
        return-youtube-dislikes
        dont-track-me-google1
        privacy-badger
        material-icons-for-github
        vimium
        sponsorblock
      ];
    };
  };
}
