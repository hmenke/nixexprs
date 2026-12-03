{
  aws-lc,
  fetchFromGitea,
  lib,
  pkg-config,
  rustPlatform,
}:

rustPlatform.buildRustPackage (finalAttrs: {
  __structuredAttrs = true;
  strictDeps = true;

  pname = "pkgcheck";
  version = "4.1.3_2026-11-13";

  src = fetchFromGitea {
    domain = "codeberg.org";
    owner = "ManfredLotz";
    repo = "pkgcheck";
    rev = "v${finalAttrs.version}";
    hash = "sha256-QnNSTWj3QZP1dKE4vl+Q5IXELD4lfoZCXIKSj8mHK/4=";
  };

  cargoHash = "sha256-hL/Kwn4tbIDSIEy5lBxKWl2nJMF/E5zAVR6hWZuqULo=";

  nativeBuildInputs = [
    pkg-config
  ];
  buildInputs = [
    aws-lc
  ];

  checkFlags = [
    "--skip=setgid_file_flagged"
    "--skip=setuid_and_setgid_both_collapse_to_one_issue"
    "--skip=setuid_file_flagged"
    "--skip=setuid_on_directory_not_flagged"
  ];

  meta = {
    description = "Command line utility which the author uses to check uploaded packages to CTAN before installing them";
    homepage = "https://codeberg.org/ManfredLotz/pkgcheck";
    changelog = "https://codeberg.org/ManfredLotz/pkgcheck/releases/tag/v${finalAttrs.version}";
    license = with lib.licenses; [
      asl20
      mit
    ];
    maintainers = with lib.maintainers; [ hmenke ];
    mainProgram = "pkgcheck";
  };
})
