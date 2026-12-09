{
  lib,
  buildGoModule,
  fetchFromGitHub,
  fetchpatch,
}:

buildGoModule {
  pname = "lemonade";
  version = "1.1.2-unstable-2022-04-21";

  src = fetchFromGitHub {
    owner = "lemonade-command";
    repo = "lemonade";
    rev = "fb41f181e2f0e5261c69800978caa13f55b799a9";
    sha256 = "sha256-YHby5He8H/zF95GG2rbd8wSParjw/oVuZN7Drs/Wp6A=";
  };

  vendorHash = "sha256-wjQfTKVNmehu4aU5425gS0YWKj53dosVSTLgdu9KjKc=";

  subPackages = [ "." ];

  meta = {
    description = "Remote utility tool that to copy, paste and open browsers over TCP";
    homepage = "https://github.com/lemonade-command/lemonade/";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ hmenke ];
    mainProgram = "lemonade";
  };
}
