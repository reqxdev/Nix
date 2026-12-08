{ lib, ... }:

let
  candidates = map (ext: ../assets/wallpapers + "/wallpaper.${ext}") [ "png" "jpg" "webp" ];
  found = lib.filter builtins.pathExists candidates;
  wallpaper =
	if found != [ ] then
		"${builtins.head found}"
	else
		throw "No wallpaper found: add assets/wallpapers/wallpaper.png, wallpaper.jpg or wallpaper.webp";
in
{
  services.hyprpaper = {
	enable = true;

	settings = {
		splash = false;

		preload = [
			wallpaper
		];

		wallpaper = [
			{
				monitor = "";
				path = wallpaper;
			}
		];
	};
  };
}
