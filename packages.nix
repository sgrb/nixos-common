{ pkgs, lib, ... }:
{
  nixpkgs.overlays = [ (import ./packages/scripts.nix) ];
}
