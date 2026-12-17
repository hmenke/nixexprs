{ stdenvNoCC, fetchurl }:

stdenvNoCC.mkDerivation (finalAttrs: {
  __structuredAttrs = true;
  strictDeps = true;

  pname = "pandoc-bin";
  version = "3.15";

  src = fetchurl {
    url = "https://github.com/jgm/pandoc/releases/download/${finalAttrs.version}/pandoc-${finalAttrs.version}-linux-amd64.tar.gz";
    hash = "sha256-sblSzwBYFxPZFB9XGxhVvED8dmBh6pflG7pvSO+g3aw=";
  };

  phases = [
    "unpackPhase"
    "installPhase"
  ];

  installPhase = ''
    mkdir -pv $out/bin $out/share/man/man1
    install -v -D -m 0755 -t $out/bin bin/pandoc
    ln -v -s pandoc $out/bin/pandoc-server
    ln -v -s pandoc $out/bin/pandoc-lua
    install -v -D -m 0644 -t $out/share/man/man1 share/man/man1/*
  '';
})
