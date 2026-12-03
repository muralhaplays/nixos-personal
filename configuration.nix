{ config, pkgs, lib, ... }:
{
  imports = [ ./hardware-configuration.nix ];

  # GRUB na EFI partilhada (kernels ficam na partição do NixOS)
  boot.loader.grub = {
    enable = true;
    efiSupport = true;
    device = "nodev";
    configurationLimit = 10;
  };
  boot.loader.efi = {
    canTouchEfiVariables = true;
    efiSysMountPoint = "/boot/efi";
  };
  boot.kernelPackages = pkgs.linuxPackages_latest;

  networking.hostName = "muralhaplays-nixos";
  networking.networkmanager.enable = true;

  time.timeZone = "Europe/Lisbon";
  i18n.defaultLocale = "en_US.UTF-8";
  console.keyMap = "pt-latin1";
  services.xserver.xkb.layout = "pt";

  services.desktopManager.plasma6.enable = true;
  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
  };

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    pulse.enable = true;
  };

  users.users.muralhaplays = {
    isNormalUser = true;
    description = "muralhaplays";
    extraGroups = [ "wheel" "networkmanager" "dialout" ];
  };

  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nixpkgs.config.allowUnfree = true;
  nixpkgs.config.allowUnfreePredicate = pkg:
    builtins.elem (lib.getName pkg) [ "claude-code" ];

  environment.systemPackages = with pkgs; [
    git
    neovim
    claude-code
    ghostty
  ];

  programs.firefox.enable = true;

  # Partição partilhada (NTFS)
  fileSystems."/mnt/shared" = {
    device = "/dev/disk/by-label/SHARED";
    fsType = "ntfs3";
    options = [ "uid=1000" "gid=100" "nofail" "windows_names" ];
  };

  system.stateVersion = "26.05";
}
