{ self, ... }:

{
  imports = [
    ./environment.nix
    ./homebrew.nix
    ./nix.nix
    ./programs.nix
    ./security.nix
    ./system.nix
    ./users.nix
  ];

  # Set Git commit hash for darwin-version.
  system.configurationRevision = self.rev or self.dirtyRev or null;

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    users.alex = import ./home.nix;
  };
}
