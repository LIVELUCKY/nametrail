{ pkgs, lib }:
let
  version = "1.0";
  mkBook = name: { inherit name; };
in
{
  package = mkBook "a";
  services.web.enable = lib.mkDefault true;
  src = ./src;
}
