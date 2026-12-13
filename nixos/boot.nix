{pkgs, ...}: {
  boot = {
    loader.efi.canTouchEfiVariables = true;

    initrd.kernelModules = ["xe"];

    kernelPackages = pkgs.linuxPackages_testing;
    kernelParams = [
      "zswap.enabled=1" # enables zswap
      "zswap.compressor=zstd" # compression algorithm
      "zswap.max_pool_percent=20" # maximum percentage of RAM that zswap is allowed to use
      "zswap.shrinker_enabled=1" # whether to shrink the pool proactively on high memory pressure
    ];

    lanzaboote = {
      enable = true;
      pkiBundle = "/var/lib/sbctl";
    };

    loader.timeout = 0;
    loader.systemd-boot.consoleMode = "max";
  };
}
