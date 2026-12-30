let
  config = import ../../config.nix;
in {
  services.mako = {
    enable = true;

    config = {
      background-color = config.color.background;
      text-color = config.color.foreground;
      border-color = config.color.primary;
      progress-color = config.color.primary;
      font = "JetBrainsMono Nerd Font 10";
      default-timeout = 5000;
      border-size = 0;
      width = 350;
      height = 120;
      margin = 0;
      padding = 10;
      anchor = "top-center";
      layer = "overlay";

      icons = true;
      markup = true;
      group-by = "app-name";
    };
  };
}
