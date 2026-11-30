# dotfiles-nix

```shell
make
```

## Layout

```
flake.nix              flake inputs and darwinConfigurations
hosts/mac-10/
  default.nix          host entry point: imports the modules below
  environment.nix      environment.* and fonts
  homebrew.nix         brew formulae, casks, mas apps, activation
  nix.nix              nix daemon settings and nixpkgs config
  programs.nix         ssh and zsh
  security.nix         PAM (Touch ID for sudo) and application firewall
  system.nix           launchd daemons and macOS defaults
  users.nix            user accounts
  home.nix             home-manager user config (git, ssh allowed signers)
scripts/               helper scripts added to PATH
```

Each module is a plain nix-darwin module and can be edited independently.
