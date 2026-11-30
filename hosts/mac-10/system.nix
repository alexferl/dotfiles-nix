{
  launchd.daemons.limit-maxfiles = {
    serviceConfig = {
      Label = "limit.maxfiles";
      ProgramArguments = [
        "launchctl"
        "limit"
        "maxfiles"
        "10240"
        "unlimited"
      ];
      RunAtLoad = true;
    };
  };

  system = {
    primaryUser = "alex";

    # Used for backwards compatibility, please read the changelog before changing.
    # $ darwin-rebuild changelog
    stateVersion = 6;

    defaults = {
      dock = {
        # Whether to automatically hide and show the dock.
        autohide = true;

        # Magnify icon on hover.
        magnification = false;

        # Set the minimize/maximize window effect.
        # "genie", "suck", "scale"
        mineffect = "genie";

        # Whether to automatically rearrange spaces based on most recent use.
        mru-spaces = false;

        # Persistent applications, spacers, files, and folders in the dock.
        persistent-apps = [
          {
            app = "/Applications/iTerm.app";
          }
          {
            app = "/Users/alex/Applications/IntelliJ IDEA.app";
          }
          {
            app = "/Applications/Google Chrome.app";
          }
          {
            app = "/Applications/Slack.app";
          }
          {
            app = "/Applications/Signal.app";
          }
          {
            app = "/System/Applications/Music.app";
          }
          {
            app = "/System/Applications/System Settings.app";
          }
        ];

        # Persistent folders in the dock.
        persistent-others = [
          {
            folder = {
              path = "/Users/alex";
              displayas = "folder";
              showas = "list";
            };
          }
          {
            folder = {
              path = "/Applications";
              displayas = "folder";
              showas = "list";
            };
          }
        ];

        # Show recent applications in the dock.
        show-recents = false;
      };

      finder = {
        # Whether to show all file extensions in Finder.
        AppleShowAllExtensions = true;

        # Whether to always show hidden files.
        AppleShowAllFiles = true;

        # Change the default finder view.
        # "icnv" = Icon view, "Nlsv" = List view, "clmv" = Column View, "Flwv" = Gallery View
        FXPreferredViewStyle = "Nlsv";

        # Show path breadcrumbs in finder windows.
        ShowPathbar = true;
      };

      loginwindow = {
        # Allow users to login to the machine as guests using the Guest account.
        GuestEnabled = false;
      };

      NSGlobalDomain = {
        # Make a feedback sound when the system volume changed. This setting accepts the integers 0 or 1.
        "com.apple.sound.beep.feedback" = 0;

        # Sets the beep/alert volume level from 0.000 (muted) to 1.000 (100% volume).
        "com.apple.sound.beep.volume" = 0.0;

        AppleInterfaceStyle = "Dark";

        # Whether to enable the press-and-hold feature.
        ApplePressAndHoldEnabled = false;

        # This sets how long you must hold down the key before it starts repeating.
        InitialKeyRepeat = 15;

        # This sets how fast it repeats once it starts.
        KeyRepeat = 2;
      };

      screencapture = {
        # The filesystem path to which screen captures should be written.
        location = "~/Pictures";
      };
    };
  };
}
