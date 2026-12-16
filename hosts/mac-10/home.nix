{ ... }:

{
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
      push.autoSetupRemote = true;
      pull.rebase = false;
      init.defaultBranch = "master";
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
}
