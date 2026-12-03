{ pkgs, ... }:

let
  pname = "btdu";
  version = "0.7.2";
  src =
    fetchTarball
      #"https://github.com/CyberShadow/btdu/archive/refs/tags/v${version}.tar.gz";
      "https://github.com/CyberShadow/btdu/archive/0cad9996811fecd546c4f3bc2a71e20e3e1a6d55.tar.gz";
  flake = import "${src}/flake.nix";
  self = null;
  nixpkgs = {
    legacyPackages = {
      "${pkgs.stdenv.hostPlatform.system}" = pkgs;
    };
  };
  flake-utils = {
    lib = {
      eachDefaultSystem = fn: fn "${pkgs.stdenv.hostPlatform.system}";
    };
  };
  outputs = flake.outputs { inherit self nixpkgs flake-utils; };
in
outputs.packages.btdu-static-x86_64
