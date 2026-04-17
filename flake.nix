{
  description = "LineageOS builds using robotnix";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    robotnix.url = "github:nix-community/robotnix";
    robotnix.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs =
    {
      self,
      nixpkgs,
      robotnix,
      ...
    }:
    {
      robotnixConfigurations.galaxyA52s = robotnix.lib.robotnixSystem ./galaxyA52s.nix;
      robotnixConfigurations.thinkphone = robotnix.lib.robotnixSystem ./thinkphone.nix;

      packages.x86_64-linux.default = self.robotnixConfigurations.galaxyA52s.img;
    };
}
