{ lib, theme, ... }:

let
  monitors = [ "DP-1" "DP-2" "DP-3" ];
  perMonitor = 5;

  workspaces = lib.concatLists (
	lib.imap0 (
		k: monitor:
		map (n: {
			id = toString (k * perMonitor + n);
			label = toString n;
			inherit monitor;
		}) (lib.range 1 perMonitor)
	) monitors
  );
in
{
  programs.waybar = {
	enable = true;

	systemd = {
		enable = true;
		targets = [ "graphical-session.target" ];
	};

	settings = {
		mainBar = {
			layer = "top";
			position = "top";
			reload_style_on_change = true;

			modules-left = [
				"hyprland/workspaces"
				"cpu"
				"temperature"
				"memory"
				"disk"
			];

			modules-center = [
				"clock"
			];

			modules-right = [
				"battery"
				"wireplumber"
			];

			"hyprland/workspaces" = {
				all-outputs = false;
				format = "{icon}";
				format-icons = lib.listToAttrs (map (w: lib.nameValuePair w.id w.label) workspaces);
				persistent-workspaces = lib.genAttrs monitors (
					monitor: map (w: w.id) (lib.filter (w: w.monitor == monitor) workspaces)
				);
				on-click = "activate";
				tooltip = false;
				sort-by-number = true;
			};

			temperature = {
				hwmon-path-abs = "/sys/devices/pci0000:00/0000:00:18.3/hwmon";
				input-filename = "temp1_input";
				critical-threshold = 90;
				format = " {temperatureC}°C";
				tooltip = false;
			};

			cpu = {
				format = "󰍛 {usage}%";
				tooltip = false;
			};

			memory = {
				format = " {percentage}%";
				tooltip = false;
			};

			disk = {
				path = "/";
				interval = 30;
				format = "󰋊 {percentage_used}%";
				tooltip = false;
			};

			clock = {
				format = "{:%H:%M | %a %d %b}";
				tooltip = false;
			};

			battery = {
				interval = 30;
				format = "󰁹 {capacity}%";
				format-charging = "󰂄 {capacity}%";
				format-full = "󰁹 {capacity}%";
				tooltip = false;
			};

			wireplumber = {
				format = " {volume}%";
				format-muted = "󰝟 muted";
				tooltip = false;
			};

		};
	};

	style = ''
      * {
        font-family: "${theme.font.family}", "Symbols Nerd Font", sans-serif;
        font-size: ${toString theme.font.size.medium}px;
        color: ${theme.colors.foreground};
        background: transparent;
      }

      #workspaces,
      #clock,
      #temperature,
      #cpu,
      #memory,
      #disk,
      #battery,
      #wireplumber {
        background-color: ${theme.colors.glass.bar};
        border: 1px solid ${theme.colors.glass.border};
        border-radius: ${toString theme.radius}px;
        padding: 0 ${toString theme.radius}px;
        margin: 6px 4px;
        font-weight: 600;
      }

      #workspaces {
        padding: 0 4px;
      }

      #workspaces button,
      #workspaces button:hover {
        min-height: 0;
        margin: 0;
        padding: 0 6px;
        border: none;
        border-radius: 999px;
        box-shadow: none;
        text-shadow: none;
        color: ${theme.colors.muted};
      }

      #workspaces button.active {
        background: ${theme.colors.glass.selected};
        box-shadow: inset 0 0 0 1px ${theme.colors.glass.border};
        color: ${theme.colors.foreground};
      }

      #workspaces button.urgent {
        box-shadow: inset 0 0 0 1px ${theme.colors.foreground};
      }

      #clock {
        font-size: ${toString theme.font.size.large}px;
        font-weight: bold;
        padding: 0 20px;
      }
    '';
  };
}
