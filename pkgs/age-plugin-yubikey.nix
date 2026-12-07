{
  lib,
  symlinkJoin,
  fetchFromGitHub,
  unwrapped,
}:
let
  version = "0.6.0";

  plugin = unwrapped.overrideAttrs (old: {
    inherit version;

    src = fetchFromGitHub {
      owner = "str4d";
      repo = "age-plugin-yubikey";
      rev = "v${version}";
      hash = "sha256-BLiwOLXYR8cXV0RwB/mgGeYubAi3vwvvkHpnZz2FayY=";
    };

    cargoHash = "sha256-vtamtRysiB22GA40gaeScQiElH9+VZcSa97CjTodhHA=";
  });
in
symlinkJoin {
  name = "age-plugin-yubikey-${version}";

  paths = [ plugin ];

  postBuild = ''
    ln -s age-plugin-yubikey $out/bin/age-plugin-tagpq
    ln -s age-plugin-yubikey $out/bin/age-plugin-tag
  '';

  inherit (plugin) meta;
}
