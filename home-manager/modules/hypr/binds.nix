{
wayland.windowManager.hyprland.settings = {
    bind = [
      "$mainMod SHIFT, Return, exec, $terminal"
			"$mainMod,       D, exec, $menu --show drun"
		  "$mainMod, Q, killactive"
		  "$mainMod, P, pin, active"
		  "$mainMod, T, togglefloating"
			"$mainMod, N, exec, swaync-client -t"

			# switching workspaces
			"$mainMod, 1, workspace, 1"
			"$mainMod, 2, workspace, 2"
			"$mainMod, 3, workspace, 3"
			"$mainMod, 4, workspace, 4"
    ];
  };
}
