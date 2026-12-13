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
  system.replaceDependencies.replacements = [
    {
      original = pkgs.alsa-ucm-conf;
      replacement = latest-ucm;
    }
  ];
}
