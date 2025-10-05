{
programs.waybar = {
    enable = true;
    style = ./style.css;
    settings = {
      mainBar = {
        layer = "top";
        height = 30;
        spacing = 0;
        modules-left = [ "custom/exit" "hyprland/window"];
        modules-center = ["hyprland/workspaces"];
        modules-right = [ "group/hardware" "network" "hyprland/language" "pulseaudio" "battery" "clock" "tray" ];

        "hyprland/workspaces" = {
          disable-scroll = true;
          all-outputs = false;
          warp-on-scroll = false;
          format = "{icon}";

          format-icons = {
            "1" = " ";
            "2" = " ";
            "3" = " ";
            "4" = " ";
            "5" = " ";
            "6" = " ";
            "7" = " ";
            "8" = " ";
            "9" = " ";
            "10" = " ";
            urgent = "!";
            active = " ";
            default = "-";
          };
        };

        "custom/exit" = {
            format = "⏻";
            on-click = "wlogout";
            tooltip-format = "Power Menu";
        };


        "group/hardware" = {
          orientation = "horizontal";
          modules = [
              "cpu"
              "memory"
          ];
        };

        "hyprland/window" = {
          format = "{}";
            max-length = 40;
            all-outputs = true;
        };

        "hyprland/language" = {
          format-en = "Eng";
          format-ru = "Rus";
          min-length = 5;
          tooltip = false;
        };

        "network" = {
          format = "{ifname}";
          format-wifi = " {signalStrength}%";
          format-ethernet = " {ifname}";
          format-disconnected = "⚠️ Disconnected";
          format-linked = "{ifname} (No IP)";
          tooltip-format = "{ifname}: {ipaddr}/{cidr}\nGateway: {gwaddr}";
          on-click = "nm-connection-editor";
          interval = 5;
        };

        "pulseaudio" = {
          format = "{icon} {volume}%";
          format-bluetooth = "{icon} {volume}% ";
          format-muted = "";
          format-icons = {
            "headphones" = "";
            "handsfree" = "";
            "headset" = "";
            "phone" = "";
            "portable" = "";
            "car" = "";
            "default" = ["" ""];
          };
          on-click = "pavucontrol";
        };

        "cpu" = {
          format = " {usage}%";
          tooltip = false;
        };

        "memory" = {
          format = " {percentage}%";
          format-alt = "SWAP {swapPercentage}%";
          tooltip = true;
          tooltip-format = "
            Memory: {used:0.1f}G/{total:0.1f}G ({percentage}%)\n
            Swap: {swapUsed:0.1f}G/{swapTotal:0.1f}G ({swapPercentage}%)
          ";
          states = {
            warning = 70;
            critical = 90;
          };
        };

        "battery" = {
          states = {
            warning = 15;
            critical = 5;
          };
          format = "{icon} {capacity}%";
          format-full = "󰁹 {capacity}%";
          format-charging = "󰂄 {capacity}%";
          format-plugged = "󰚥 {capacity}%";
          format-alt = "{icon} {time}";
          format-icons = ["󰂎" "󰁺" "󰁻" "󰁼" "󰁽" "󰁾" "󰁿" "󰂀" "󰂁" "󰂂" "󰁹"];
        };

        "clock" = {
          tooltip-format = "<big>{:%Y %B}</big>\n<tt><small>{calendar}</small></tt>";
          format = "󰥔 {:%H:%M | %b %d}";
          format-alt = "󰃭 {:%Y-%m-%d}";
          calendar = {
                  mode = "year";
                  mode-mon-col = 4;
                  weeks-pos = "right";
                  on-scroll = 1;
                  on-click-right = "mode";
                  format = {
                    months = "<span color='#ffead3'><b>{}</b></span>";
                    days = "<span color='#ecc6d9'><b>{}</b></span>";
                    weeks = "<span color='#99ffdd'><b>W{}</b></span>";
                    weekdays = "<span color='#ffcc66'><b>{}</b></span>";
                    today = "<span color='#ff6699'><b><u>{}</u></b></span>";
                  };
              };
              actions = {
                  on-click-right = "mode";
                  on-click-forward = "tz_up";
                  on-click-backward = "tz_down";
                  on-scroll-up = "shift_up";
                  on-scroll-down = "shift_down";
              };
        };
        "tray" = {
          icon-size = 14;
          spacing = 1;
        };
      };
    };
  };
}
