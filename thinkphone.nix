{
  device = "bronco";
  flavor = "lineageos";
  flavorVersion = "22.2";
  stateVersion = "3";

  apps.fdroid.enable = true;
  microg.enable = true;

  # Enables ccache for the build process.
  # Remember to add /var/cache/ccache as an additional sandbox path to your Nix config.
  ccache.enable = true;
}
