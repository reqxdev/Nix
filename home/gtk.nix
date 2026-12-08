{ theme, ... }:

{
  gtk = {
	enable = true;

	colorScheme = "dark";

	font = {
		name = theme.font.family;
		size = theme.font.size.normal;
	};
  };
}
