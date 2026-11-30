{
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
}
