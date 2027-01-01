{
  lib,
  rustPlatform,
  fetchFromGitHub,
  versionCheckHook,
  nix-update-script,
  cosmic-comp,
}:
rustPlatform.buildRustPackage (finalAttrs: {
  pname = "cosmic-ext-ctl";
  version = "1.6.1-unstable-2026-12-30";

  src = fetchFromGitHub {
    owner = "cosmic-utils";
    repo = "cosmic-ctl";
    rev = "976ea143033625021f26a0ccec2000b508b23424";
    hash = "sha256-Gx3SuB6NNcQ26ndcUq41ghmzfAfHrdmkOSkWdniBHBc=";
  };

  cargoHash = "sha256-7d8bwBZdk11iPEx4L13IKbcueY8Pt0xMmpsj8f83aRE=";

  doInstallCheck = true;
  nativeInstallCheckInputs = [ versionCheckHook ];
  versionCheckProgram = "${placeholder "out"}/bin/cosmic-ctl";
  # The update script uses `branch=HEAD`, so the derivation version becomes e.g.
  # "1.6.0-unstable-2026-10-14", while the binary only reports "1.6.0".
  preVersionCheck = ''
    version="''${version%%-unstable-*}"
  '';

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "CLI for COSMIC Desktop configuration management";
    changelog = "https://github.com/cosmic-utils/cosmic-ctl/releases/tag/v${finalAttrs.version}";
    homepage = "https://github.com/cosmic-utils/cosmic-ctl";
    license = lib.licenses.gpl3Only;
    maintainers = with lib.maintainers; [ HeitorAugustoLN ];
    mainProgram = "cosmic-ctl";
    inherit (cosmic-comp.meta) platforms;
  };
})
