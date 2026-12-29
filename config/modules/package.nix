{
  pkgs,
  ...
}: {
  environment.systemPackages = with pkgs; [
    # Global bash scripts
    (writeShellScriptBin "cleanup-node" (builtins.readFile ../../home/script/cleanup-node.sh))
    (writeShellScriptBin "powermenu" (builtins.readFile ../../home/script/powermenu.sh))
    (writeShellScriptBin "volume" (builtins.readFile ../../home/script/volume.sh))
    (writeShellScriptBin "brightness" (builtins.readFile ../../home/script/brightness.sh))
    (writeShellScriptBin "screenshots" (builtins.readFile ../../home/script/screenshots.sh))
    (writeShellScriptBin "workspace" (builtins.readFile ../../home/script/workspace.sh))
    (writeShellScriptBin "rm" (builtins.readFile ../../home/script/remove.sh))

    # CLI Utilities
    cron
    gcc
    ripgrep
    nh
    wget
    openconnect
    dconf
    libnotify
    brightnessctl
    jq

    # Wayland / Screenshot
    wl-clipboard
    wlroots
    wf-recorder
    grim
    slurp

    # Compression / Files
    zip
    unzip
    p7zip
    gzip
    bzip2
    file

    # Media
    gst_all_1.gstreamer
    v4l-utils
    pamixer
  ];
}
