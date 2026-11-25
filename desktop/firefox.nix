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
        "sidebar.verticalTabs" = true;
        "browser.display.use_document_fonts" = 0;
        "media.videocontrols.picture-in-picture.enabled" = false;
        "browser.tabs.allowTabDetach" = false;
        "browser.tabs.inTitlebar" = 1;
        "toolkit.legacyUserProfileCustomizations.stylesheets" = true;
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
        vimium
        sponsorblock
      ];
    };
  };
}
