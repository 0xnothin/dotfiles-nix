let
  config = import ../../home/config.nix;
in {
  users.users.${config.user.username} = {
    isNormalUser = true;
    home = config.homeDir;
    description = config.user.username;
    extraGroups = ["wheel" "networkmanager" "dialout" "docker"];
  };

  security.sudo.wheelNeedsPassword = true;
}
