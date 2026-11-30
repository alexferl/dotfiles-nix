{
  # Enable fingerprint authentication for sudo commands.
  security.pam.services.sudo_local.touchIdAuth = true;

  networking = {
    applicationFirewall = {
      enable = true;
      allowSigned = true;
      allowSignedApp = true;
      blockAllIncoming = true;
    };
  };
}
