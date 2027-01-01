{
  lib,
  fetchFromGitHub,
  libcosmicAppHook,
  rustPlatform,
  just,
  stdenv,
  nix-update-script,
}:

rustPlatform.buildRustPackage {
  pname = "cosmic-ext-applet-clipboard-manager";
  version = "0.1.0-unstable-2026-12-31";

  src = fetchFromGitHub {
    owner = "cosmic-utils";
    repo = "clipboard-manager";
    rev = "507ac052bf9989f22224dadf735c3efaf045439f";
    hash = "sha256-EOIF1mE9Hf3NBb5eAS2hAe+WlO6KmSAkSKZ8IOCy/fc=";
  };

  useFetchCargoVendor = true;
  cargoHash = "sha256-HeKTC/2+cGth+3u2l7g4JEzQP6v9aeMqfPPZBmRlugg=";

  nativeBuildInputs = [
    libcosmicAppHook
    just
  ];

  dontUseJustBuild = true;
  dontUseJustCheck = true;

  # fetchFromGitHub sources have no .git, so the justfile's
  # `git rev-parse --short HEAD` backtick fails during installPhase.
  postPatch = ''
    substituteInPlace justfile \
      --replace-fail 'export CLIPBOARD_MANAGER_COMMIT := `git rev-parse --short HEAD`' \
        'export CLIPBOARD_MANAGER_COMMIT := "27a246f"'
  '';

  justFlags = [
    "--set"
    "prefix"
    (placeholder "out")
    "--set"
    "bin-src"
    "target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/cosmic-ext-applet-clipboard-manager"
  ];

  preCheck = ''
    export XDG_RUNTIME_DIR="$TMP"
  '';

  passthru.updateScript = nix-update-script { };

  meta = {
    homepage = "https://github.com/cosmic-utils/clipboard-manager";
    description = "Clipboard manager for the COSMIC Desktop Environment";
    license = lib.licenses.gpl3Only;
    maintainers = with lib.maintainers; [
      # lilyinstarlight
    ];
    platforms = lib.platforms.linux;
    mainProgram = "cosmic-ext-applet-clipboard-manager";
  };
}
