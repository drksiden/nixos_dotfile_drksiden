{ pkgs, lib, ... }:
{
  programs.starship = {
    enable = true;
    enableFishIntegration = true;

    settings = builtins.fromTOML (builtins.readFile (pkgs.fetchurl {
      url = "https://raw.githubusercontent.com/starship/starship/master/docs/public/presets/toml/nerd-font-symbols.toml";
      sha256 = "sha256-uEgo0X18vjxhTAteue5ROnNAmLExsP5y5EkV94tqjOw=";
    }));
  };
}
