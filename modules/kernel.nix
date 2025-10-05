{ pkgs,config, ... }: {
  boot.extraModulePackages = with config.boot.kernelPackages; [ amneziawg ];
  boot.kernelModules = [ "amneziawg" ];

  boot.kernelPackages = pkgs.linuxPackages_zen;
}
