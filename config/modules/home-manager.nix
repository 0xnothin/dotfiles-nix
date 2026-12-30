{inputs, ...}: let
  config = import ../../home/config.nix;
in {
  imports = [
    inputs.home-manager.nixosModules.home-manager
  ];
  home-manager.backupFileExtension = "bak";
  home-manager.useGlobalPkgs = true;
  home-manager.useUserPackages = true;
  home-manager.extraSpecialArgs = {inherit inputs;};
  home-manager.users."${config.user.username}".imports = [../../home];
}
