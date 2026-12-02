{
  description = "Nixos common modules";

  inputs = {
  };

  outputs = { self, nixpkgs }: {
    nixosModules = {
      nix = import ./nix.nix;
      common = import ./common.nix;
      hardware = import ./hardware.nix;
      laptop = import ./laptop.nix;
      emacs = import ./emacs.nix;
      grafana = import ./grafana.nix;
      packages = import ./packages.nix;
    };

    overlays.scripts = import ./packages/scripts.nix;
  };
}
