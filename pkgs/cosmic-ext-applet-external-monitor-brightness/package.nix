{
  lib,
  stdenv,
  rustPlatform,
  fetchFromGitHub,
  libcosmicAppHook,
  just,
  pkg-config,
  udev,
  git,
  nix-update-script,
}:
rustPlatform.buildRustPackage {
  pname = "cosmic-ext-applet-external-monitor-brightness";
  version = "0.0.1-unstable-2026-12-29";

  src = fetchFromGitHub {
    owner = "cosmic-utils";
    repo = "cosmic-ext-applet-external-monitor-brightness";
    rev = "c9a464acb9fed1c2f13a300d35b683036ab1bf3c";
    hash = "sha256-d8RoOFb8yNjZda1E03uQ/cueEi2JL9z6gGtPu2jU8i8=";
  };

  cargoHash = "sha256-k2RMMUmk1ExVA8tVeN033aLwFeU6wet6Lj0h0PPpwAg=";

  nativeBuildInputs = [
    libcosmicAppHook
    just
    pkg-config
    git
  ];

  buildInputs = [ udev ];

  dontUseJustBuild = true;
  dontUseJustCheck = true;

  # fetchFromGitHub sources have no .git, so the justfile's
  # `git rev-parse --short HEAD` backtick fails during installPhase.
  postPatch = ''
    substituteInPlace justfile \
      --replace-fail 'export EXTERNAL_MONITOR_BRIGHTNESS_COMMIT := `git rev-parse --short HEAD`' \
        'export EXTERNAL_MONITOR_BRIGHTNESS_COMMIT := "b068d5c"'
  '';

  justFlags = [
    "--set"
    "prefix"
    (placeholder "out")
    "--set"
    "cargo-target-dir"
    "target/${stdenv.hostPlatform.rust.cargoShortTarget}"
  ];

  passthru.updateScript = nix-update-script {
    extraArgs = [
      "--version"
      "branch=HEAD"
    ];
  };

  meta = {
    description = "Applet to control the brightness of external monitors";
    homepage = "https://github.com/cosmic-utils/cosmic-ext-applet-external-monitor-brightness";
    license = lib.licenses.gpl3Only;
    mainProgram = "cosmic-ext-applet-external-monitor-brightness";
    maintainers = with lib.maintainers; [ HeitorAugustoLN ];
    platforms = lib.platforms.linux;
  };
}
