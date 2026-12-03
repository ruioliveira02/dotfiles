{ pkgs, ... }:

{
  programs.firefox = {
    enable = true;

    profiles.default = {
      id = 0;
      isDefault = true;

      # Install extensions declaratively through NUR
      extensions = {
        packages = with pkgs.nur.repos.rycee.firefox-addons; [
          ublock-origin
          zotero-connector
          auto-reject-cookies
          bitwarden
        ];
      };

      settings = {
        # Automatically enable Nix-managed extensions
        "extensions.autoDisableScopes" = 0;

        # --------------------------------
        # PRIVACY
        # --------------------------------

        # Strict Enhanced Tracking Protection
        "browser.contentblocking.category" = "strict";
        "privacy.trackingprotection.enabled" = true;
        "privacy.trackingprotection.socialtracking.enabled" = true;

        # Cookie isolation
        "network.cookie.cookieBehavior" = 5;
        "privacy.partition.network_state" = true;

        # Global Privacy Control
        "privacy.globalprivacycontrol.enabled" = true;

        # HTTPS only
        "dom.security.https_only_mode" = true;

        # Disable telemetry
        "datareporting.healthreport.uploadEnabled" = false;
        "datareporting.policy.dataSubmissionEnabled" = false;
        "toolkit.telemetry.enabled" = false;
        "toolkit.telemetry.unified" = false;

        # Disable sponsored content and recommendations
        "browser.newtabpage.activity-stream.showSponsored" = false;
        "browser.newtabpage.activity-stream.showSponsoredTopSites" = false;
        "browser.urlbar.suggest.quicksuggest.sponsored" = false;
        "browser.urlbar.suggest.quicksuggest.nonsponsored" = false;
        "browser.search.suggest.enabled" = false;
        "browser.urlbar.suggest.searches" = false;

        # Disable prefetching
        "network.prefetch-next" = false;
        "network.dns.disablePrefetch" = true;
        "network.http.speculative-parallel-limit" = 0;
        "browser.urlbar.speculativeConnect.enabled" = false;

        # Disable Pocket and studies
        "extensions.pocket.enabled" = false;
        "app.shield.optoutstudies.enabled" = false;
        "browser.discovery.enabled" = false;

        # --------------------------------
        # DARK MODE
        # --------------------------------

        # Native Firefox dark theme
        "extensions.activeThemeID" = "firefox-compact-dark@mozilla.org";
        "ui.systemUsesDarkTheme" = 1;
        "browser.theme.content-theme" = 2;
        "browser.theme.toolbar-theme" = 2;

        # --------------------------------
        # VERTICAL TABS
        # --------------------------------

        "sidebar.revamp" = true;
        "sidebar.verticalTabs" = true;

        # --------------------------------
        # USABILITY
        # --------------------------------

        # Restore previous session
        "browser.startup.page" = 3;

        # Hide sponsored shortcuts
        "browser.newtabpage.activity-stream.feeds.section.topstories" = false;

        # Don't save passwords in Firefox
        # Prefer a dedicated password manager
        "signon.rememberSignons" = false;

        # Enable spell checking in all text fields
        "layout.spellcheckDefault" = 2;

        # Enable Picture-in-Picture
        "media.videocontrols.picture-in-picture.enabled" = true;
      };
    };

    # Disable Firefox telemetry and promotional features
    policies = {
      DisableTelemetry = true;
      DisableFirefoxStudies = true;
      DisablePocket = true;
      DontCheckDefaultBrowser = true;

      SearchSuggestEnabled = false;
      FirefoxSuggest = {
        WebSuggestions = false;
        SponsoredSuggestions = false;
        ImproveSuggest = false;
        Locked = true;
      };
    };
  };
}
