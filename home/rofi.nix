{ pkgs, theme, ... }:

let
  glassTheme = import ./rofi_theme.nix { inherit pkgs theme; };
in

{
  programs.rofi = {
	enable = true;
	package = pkgs.rofi;

	font = "${theme.font.family} ${toString theme.font.size.medium}";
	terminal = "foot";
	cycle = true;

	extraConfig = {
		modi = "drun,run";

		show-icons = true;
		icon-theme = "Papirus-Dark";

		display-drun = "Apps";
		display-run = "Run";

		drun-display-format = "{name}";

		matching = "fuzzy";
		sort = true;
		click-to-exit = true;
	};

	theme = "${glassTheme}";
  };

  home.packages = with pkgs; [
	papirus-icon-theme
  ];
}
