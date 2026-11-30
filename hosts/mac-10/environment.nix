{ pkgs, ... }:

{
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
    ];
  };

  fonts.packages = [
    pkgs.nerd-fonts.hack
  ];
}
