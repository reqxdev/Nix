{ lib, theme, ... }:

let
  # foot wants colours without the leading '#'
  hex = c: lib.removePrefix "#" c;
in
{
  programs.foot = {
	enable = true;

	settings = {
		main = {
			font = "${theme.font.family}:size=${toString theme.font.size.normal}";
			pad = "${toString theme.radius}x${toString theme.radius}";
		};

		colors-dark = {
			alpha = theme.opacity.background;
			background = hex theme.colors.background;
			foreground = hex theme.colors.foreground;

			# kitty's default 16-colour palette, so foot looks the same
			regular0 = "000000"; # black
			regular1 = "cc0403"; # red
			regular2 = "19cb00"; # green
			regular3 = "cecb00"; # yellow
			regular4 = "0d73cc"; # blue
			regular5 = "cb1ed1"; # magenta
			regular6 = "0dcdcd"; # cyan
			regular7 = "dddddd"; # white

			bright0 = "767676"; # bright black: fish's grey suggestions
			bright1 = "f2201f";
			bright2 = "23fd00";
			bright3 = "fffd00";
			bright4 = "1a8fff";
			bright5 = "fd28ff";
			bright6 = "14ffff";
			bright7 = "ffffff";
		};

		mouse = {
			hide-when-typing = "yes";
		};

		text-bindings = {
			"\\x1b\\x0d" = "Shift+Return";
		};
	};
  };
}
