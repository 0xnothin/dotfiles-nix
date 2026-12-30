let
  config = import ../../config.nix;
in {
  programs.kitty = {
    enable = true;
    config = {
      font_size = 9.0;
      font_family = "Souce Code Pro";
      adjust_line_height = "100%";
      box_drawing_scale = "0.001, 0.5, 1, 1.75";
      window_padding_width = 3;
      background_opacity = config.style.opacity;
      allow_remote_control = "yes";
      # scrolling_lines = 1500;
      url_color = config.color.primary;
      url_style = "curly";
      open_url_with = "default";
      detect_urls = "yes";
      copy_on_select = "yes";
      shell = "fish";

      background = config.color.background;
      foreground = config.color.foreground;
      cursor = config.color.whiteLight;
      selection_foreground = config.color.white;
      selection_background = config.color.primary;
      color0 = config.color.background;
      color8 = config.color.whiteLight;
      color1 = config.color.red;
      color9 = config.color.redLight;
      color2 = config.color.green;
      color10 = config.color.greenLight;
      color3 = config.color.yellow;
      color11 = config.color.yellowLight;
      color4 = config.color.yellowLight;
      color12 = config.color.yellowLight;
      color5 = config.color.violet;
      color13 = config.color.violetLight;
      color6 = config.color.aqua;
      color14 = config.color.aquaLight;
      color7 = config.color.white;
      color15 = config.color.whiteLight;

      tab_bar_style = "separator";
      tab_separator = " | ";
      tab_bar_min_tabs = 2;
      active_tab_font_style = "bold";
      inactive_tab_font_style = "normal";

      active_tab_foreground = config.color.background;
      active_tab_background = config.color.aqua;

      inactive_tab_foreground = config.color.foreground;
      inactive_tab_background = config.color.background;

      tab_title_template = "({index}) {b:title}";
      active_tab_title_template = "({index}) {b:title}";
    };
    keybindings = {
      "ctrl+y" = "copy_to_clipboard";
      "ctrl+p" = "paste_from_clipboard";

      "ctrl+]" = "next_tab";
      "ctrl+[" = "previous_tab";

      "ctrl+t" = "new_tab";
      "ctrl+q" = "close_tab";

      "ctrl+shift+page_up" = "move_tab_backward";
      "ctrl+shift+page_down" = "move_tab_forward";
    };
  };
}
