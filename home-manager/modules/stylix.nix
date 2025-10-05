{pkgs, inputs, ...}: {
  imports = [ inputs.stylix.homeModules.stylix ];

  stylix = {
    enable = true;
    polarity = "dark";
    # base16scheme = "${pkgs.base16-schemes}/share/themes/gruvbox-dark-medium.yaml";

    image = ./wallpapers/1334103.jpeg;
    targets = {
      wofi.enable = false;
      hyprlock.enable = false;
      waybar.enable = false;
      hyprland.enable = false;
      swaync.enable = false;
      zed.enable = false;
    };

    cursor = {
      name = "Bibata-Modern-Classic";
      package = pkgs.bibata-cursors;
      size = 24;
    };

    iconTheme = {
      enable = true;
      package = pkgs.papirus-icon-theme;
      dark = "Papirus-Dark";
      light = "Papirus-Light";
    };

  };
}
