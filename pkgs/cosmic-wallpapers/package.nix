{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  nix-update-script,
}:

stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "cosmic-wallpapers";
  version = "1.12.0-unstable-2026-12-09";

  # nixpkgs-update: no auto update
  src = fetchFromGitHub {
    owner = "pop-os";
    repo = "cosmic-wallpapers";
    rev = "b68c1ef728573d83c6dec2f5666e24e313a00156";
    forceFetchGit = true;
    fetchLFS = true;
    hash = "sha256-k3Xu04SGfpeBChqx3A4VH4fyoVe4mcBhUPFeWHrs+Kw=";
  };

  __structuredAttrs = true;
  strictDeps = true;

  makeFlags = [ "prefix=${placeholder "out"}" ];

  passthru.updateScript = nix-update-script {
    extraArgs = [
      "--version-regex"
      "epoch-(.*)"
    ];
  };

  meta = {
    description = "Wallpapers for the COSMIC Desktop Environment";
    homepage = "https://system76.com/cosmic";
    license =
      with lib.licenses;
      AND [
        # A_stormy_stellar_nursery_esa_379309.jpg: https://www.esa.int/ESA_Multimedia/Images/2017/06/A_stormy_stellar_nursery
        # webb-inspired-wallpaper-system76.jpg
        cc-by-40

        # otherworldly_earth_nasa_ISS064-E-29444.jpg: https://earthobservatory.nasa.gov/image-use-policy
        # phytoplankton_bloom_nasa_oli2_20240121.jpg: https://earthobservatory.nasa.gov/image-use-policy
        # orion_nebula_nasa_heic0601a.jpg: https://hubblesite.org/copyright
        # tarantula_nebula_nasa_PIA23646.jpg: https://webbtelescope.org/copyright
        # round_moons_nasa.jpg: https://www.planetary.org/space-images/the-solar-systems-round-moons
        publicDomain
      ];
    teams = [ lib.teams.cosmic ];
    platforms = lib.platforms.unix;
  };
})
