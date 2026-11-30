{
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
}
