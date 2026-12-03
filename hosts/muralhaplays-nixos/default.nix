{ config, pkgs, lib, ... }:
{
  imports = [
    ./hardware-configuration.nix
    ../../modules/boot.nix
    ../../modules/locale.nix
    ../../modules/networking.nix
    ../../modules/desktop.nix
    ../../modules/audio.nix
    ../../modules/users.nix
    ../../modules/packages.nix
  ];

  networking.hostName = "muralhaplays-nixos";

  # Shared partition (NTFS)
  fileSystems."/mnt/shared" = {
    device = "/dev/disk/by-label/SHARED";
    fsType = "ntfs3";
    options = [ "uid=1000" "gid=100" "nofail" "windows_names" ];
  };

  system.stateVersion = "26.05";
}
