{ pkgs, ... }: {

  boot.supportedFilesystems = [ "ntfs" ];

  # boot.loader.systemd-boot.enable = true;
  boot.loader = {
    efi = {
      canTouchEfiVariables = true;
    };
  };

  # Use the grub-boot EFI with multiple disks.
  boot.loader.grub = {
    enable = true;
    devices = [ "nodev" ];
    efiSupport = true;
    useOSProber = true;
  };
}
