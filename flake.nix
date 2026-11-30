{
  description = "nix-darwin system flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    nix-darwin.url = "github:nix-darwin/nix-darwin/master";
    nix-darwin.inputs.nixpkgs.follows = "nixpkgs";
    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs =
    inputs@{
      self,
      nix-darwin,
      nixpkgs,
      home-manager,
    }:
    let
      configuration = { pkgs, ... }: {
        environment = {
          extraInit = ''
            source "/opt/homebrew/Caskroom/gcloud-cli/latest/google-cloud-sdk/path.zsh.inc"
            source "/opt/homebrew/Caskroom/gcloud-cli/latest/google-cloud-sdk/completion.zsh.inc"
          '';

          shellAliases = {
            vi = "nvim";
            vim = "nvim";
          };

          systemPath = [
            "$HOME/.local/bin"
            "$HOME/dev/nix/dotfiles-nix/scripts"
            "$HOME/go/bin"
            "/opt/homebrew/bin"
            "/opt/homebrew/sbin"
            "/opt/homebrew/opt/curl/bin"
            "/opt/homebrew/opt/gnu-getopt/bin"
            "/opt/homebrew/opt/gnu-sed/libexec/gnubin"
            "/opt/homebrew/opt/gnu-tar/libexec/gnubin"
            "/opt/homebrew/opt/libpq/bin"
          ];

          variables = {
            EDITOR = "nvim";
            KUBE_EDITOR = "nvim";
            VISUAL = "nvim";
            CAPACITOR_ANDROID_STUDIO_PATH = "$HOME/Applications/Android Studio.app";
          };

          systemPackages = [
            pkgs.nixfmt
            pkgs.oh-my-zsh
            (pkgs.writeShellScriptBin "git-ssh-keygen" ''
              if [ "$1" = "-Y" ] && [ "$2" = "sign" ] && [ -w /dev/tty ]; then
                printf "Confirm user presence for key ED25519-SK\n" > /dev/tty
              fi
              SSH_AUTH_SOCK="" exec /opt/homebrew/bin/ssh-keygen "$@"
            '')
          ];
        };

        fonts.packages = [
          pkgs.nerd-fonts.hack
        ];

        homebrew = {
          enable = true;

          taps = [
            {
              name = "pulumi/tap";
              trusted = true;
            }
          ];

          brews = [
            "aria2"
            "cloudflared"
            "coreutils"
            "curl"
            "ffmpeg"
            "flatbuffers"
            "gdtoolkit"
            "glab"
            "gnu-getopt"
            "gnu-sed"
            "gnu-tar"
            "gnupg"
            "go"
            "gopls"
            "htop"
            "httpie"
            "jq"
            "libfido2"
            "libmagic"
            "libpq"
            "llvm"
            "mas"
            "mkcert"
            "neovim"
            "node"
            "odin"
            "openjdk@21"
            "openssh"
            "pinentry-mac"
            "pnpm"
            "pre-commit"
            "pstree"
            "pulumi/tap/pulumi"
            "rust"
            "ssh-copy-id"
            "tree"
            "uv"
            "watch"
            "wget"
            "ykman"
            "yubikey-personalization"
          ];

          casks = [
            "1password"
            "ableton-live-intro"
            "audacity"
            "blender"
            "claude-code"
            "crossover"
            "dbeaver-community"
            "filebot"
            "gcloud-cli"
            "gimp"
            "godot"
            "google-chrome"
            "inmusic-software-center"
            "iterm2"
            "jetbrains-toolbox"
            "karabiner-elements"
            "orbstack"
            "retroarch-metal"
            "signal"
            "slack"
            "steam"
            "telegram"
            "twingate"
            "vlc"
            "yaak"
          ];

          masApps = {
            WireGuard = 1451685025;
            Xcode = 497799835;
          };

          onActivation = {
            autoUpdate = true;
            upgrade = true;
            cleanup = "zap";
            extraFlags = [
              "--force-cleanup"
            ];
          };
        };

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

        nix = {
          gc = {
            automatic = true;
            interval = {
              Weekday = 0;
              Hour = 2;
              Minute = 0;
            };
            options = "--delete-older-than 30d";
          };
          settings = {
            # Necessary for using flakes on this system.
            experimental-features = "nix-command flakes";
            trusted-users = [ "alex" ];
          };
        };

        nixpkgs = {
          config = {
            # allowUnfree is required to install some packages that are not "free" software.
            allowUnfree = true;
          };
          hostPlatform = "aarch64-darwin";
        };

        programs = {
          ssh = {
            extraConfig = ''
              Include /Users/alex/.orbstack/ssh/config

              Host *
                IdentityAgent none
                IdentityFile ~/.ssh/id_ed25519_sk_36842188
                IdentityFile ~/.ssh/id_ed25519_sk_23590280
                IdentityFile ~/.ssh/id_rsa
            '';
          };
          zsh = {
            enableCompletion = true;
            enableSyntaxHighlighting = true;
            interactiveShellInit = ''
              yubikey-sign() {
                case "$1" in
                  primary|1) printf '[user]\n  signingkey = /Users/alex/.ssh/id_ed25519_sk_36842188\n' > ~/.gitconfig-signing ;;
                  backup|2)  printf '[user]\n  signingkey = /Users/alex/.ssh/id_ed25519_sk_23590280\n' > ~/.gitconfig-signing ;;
                  *)         echo "Usage: yubikey-sign [primary|backup]" ;;
                esac
              }
            '';
          };
        };

        # Enable fingerprint authentication for sudo commands
        security.pam.services.sudo_local.touchIdAuth = true;

        networking = {
          applicationFirewall = {
            enable = true;
            allowSigned = true;
            allowSignedApp = true;
            blockAllIncoming = true;
          };
        };

        users.users.alex = {
          name = "alex";
          home = "/Users/alex";
        };

        system = {
          primaryUser = "alex";

          # Set Git commit hash for darwin-version.
          configurationRevision = self.rev or self.dirtyRev or null;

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
      };
    in
    {
      darwinConfigurations."mac-10" = nix-darwin.lib.darwinSystem {
        modules = [
          configuration
          home-manager.darwinModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.users.alex = { pkgs, ... }: {
              home.stateVersion = "24.11"; # Match your initial Home Manager release
              home.enableNixpkgsReleaseCheck = false;

              home.file.".ssh/allowed_signers".text = ''
                me@alexferl.com sk-ssh-ed25519@openssh.com AAAAGnNrLXNzaC1lZDI1NTE5QG9wZW5zc2guY29tAAAAIPCEopBzP8sJjrr1hyoceu0ce2VOtYn0gYfHG0mpZEyzAAAABHNzaDo= yubikey-36842188
                me@alexferl.com sk-ssh-ed25519@openssh.com AAAAGnNrLXNzaC1lZDI1NTE5QG9wZW5zc2guY29tAAAAIKbQRohWxlmODtxTaRzQziAky6kBTu57UHG5LGXwEVEuAAAABHNzaDo= yubikey-23590280
                alex@pennyworks.com sk-ssh-ed25519@openssh.com AAAAGnNrLXNzaC1lZDI1NTE5QG9wZW5zc2guY29tAAAAIPCEopBzP8sJjrr1hyoceu0ce2VOtYn0gYfHG0mpZEyzAAAABHNzaDo= yubikey-36842188
                alex@pennyworks.com sk-ssh-ed25519@openssh.com AAAAGnNrLXNzaC1lZDI1NTE5QG9wZW5zc2guY29tAAAAIKbQRohWxlmODtxTaRzQziAky6kBTu57UHG5LGXwEVEuAAAABHNzaDo= yubikey-23590280
              '';

              programs.git = {
                enable = true;

                signing = {
                  key = "/Users/alex/.ssh/id_ed25519_sk_36842188";
                  signByDefault = true;
                };

                settings = {
                  user = {
                    name = "alexferl";
                    email = "me@alexferl.com";
                  };
                  gpg = {
                    format = "ssh";
                    ssh = {
                      program = "/Users/alex/dev/nix/dotfiles-nix/scripts/git-ssh-keygen";
                      allowedSignersFile = "/Users/alex/.ssh/allowed_signers";
                    };
                  };
                  tag.gpgsign = true;
                };

                includes = [
                  {
                    condition = "gitdir:~/work/";
                    contents = {
                      user.email = "alex@pennyworks.com";
                    };
                  }
                  {
                    path = "~/.gitconfig-signing";
                  }
                ];
              };

            };
          }
        ];
      };
    };
}
