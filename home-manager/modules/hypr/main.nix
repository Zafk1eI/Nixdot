{
  programs.kitty.enable = true;
  wayland.windowManager.hyprland = {
    enable = true;
    systemd = {
	enable = true;
	variables = [ "--all" ];
   };
    package = null;
    portalPackage = null;
    settings = {
	"$mainMod" = "SUPER";
	"$terminal" = "alacritty";
	"$menu" = "wofi";

	env = [
		"NIXOS_OZONE_WL,1"
		"XDG_CURRENT_DESKTOP,Hyprland"
		"XDG_SESSION_TYPE,wayland"
		"XDG_SESSION_DESKTOP,Hyprland"
		"QT_QPA_PLATFORM,wayland"
		"XDG_SCREENSHOTS_DIR,$HOME/screens"
	];

 	exec-once = [
		"hyprpaper"
    "waybar"
	];

	misc = {
	  force_default_wallpaper = 0;
		disable_hyprland_logo = true;
	};

	input = {
	  kb_layout = "us, ru";
	  kb_options = "grp:caps_toggle";
	};
   };
  };
}
