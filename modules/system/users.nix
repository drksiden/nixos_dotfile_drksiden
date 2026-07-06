{ pkgs, ... }:
{
  users.users.drksiden = {
    isNormalUser = true;
    shell = pkgs.fish;
    extraGroups = [ "wheel" ];
    packages = with pkgs; [
      tree
      # spotify   # временно закомментирован: снапшот качается с api.snapcraft.io, ловил 503
      discord
      telegram-desktop
      vscode
    ];
  };

  programs.fish.enable = true;
}
