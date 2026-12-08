{pkgs, ...}: let
  latest-ucm = pkgs.alsa-ucm-conf.overrideAttrs (old: {
    src = pkgs.fetchFromGitHub {
      owner = "alsa-project";
      repo = "alsa-ucm-conf";
      rev = "1d7e1fa763ba21b20e095ce4ce53b9b8ee76835c";
      hash = "sha256-3BI51f6ajsJobLIwhgRFx6PfOacuYWYO4aTp40JVfD0=";
    };
  });
in {
  environment.sessionVariables.ALSA_CONFIG_UCM2 = "${latest-ucm}/share/alsa/ucm2";
  systemd.user.services.wireplumber.environment.ALSA_CONFIG_UCM2 = "${latest-ucm}/share/alsa/ucm2";
  systemd.user.services.pipewire.environment.ALSA_CONFIG_UCM2 = "${latest-ucm}/share/alsa/ucm2";
}
