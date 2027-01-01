{pkgs, ...}: let
  package = import ./package.nix {inherit pkgs;};
  config = import ./config.nix;
in {
  imports = [
    ./sway
    ./terminal
    ./browser
    ./rofi
    ./theme.nix
  ];

  home.username = config.user.username;
  home.homeDirectory = config.homeDir;
  home.packages = package;
  dconf.enable = true;

  home.stateVersion = "26.05";
  programs.home-manager.enable = true;
}
