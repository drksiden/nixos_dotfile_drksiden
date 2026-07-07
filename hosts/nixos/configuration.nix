{ config, lib, pkgs, ... }:
{
  imports = [
    ./hardware-configuration.nix
    ../../modules/system/networking.nix
    ../../modules/system/desktop.nix
    ../../modules/system/hardware.nix
    ../../modules/system/users.nix
    ../../modules/system/packages.nix
    ../../modules/system/nix.nix
    ../../modules/system/nix-ld.nix
  ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "nixos";
  time.timeZone = "Asia/Almaty";

  system.stateVersion = "26.05";
}
