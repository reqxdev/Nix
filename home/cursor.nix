# Circular cursor, built from an SVG at build time.
{ pkgs, ... }:

let
  cursorTheme = pkgs.runCommand "cursor-theme" {
	nativeBuildInputs = [
		pkgs.librsvg
		pkgs.xcursorgen
	];
  } ''
    theme_dir="$out/share/icons/Cursor"
    mkdir -p "$theme_dir/cursors"

    cat > cursor.svg <<'EOF'
    <svg xmlns="http://www.w3.org/2000/svg" width="96" height="96" viewBox="0 0 96 96">
      <circle cx="48" cy="48" r="28" fill="#3293d4" fill-opacity="0.42" stroke="#ffffff" stroke-width="3"/>
      <circle cx="48" cy="48" r="5" fill="#ffffff"/>
    </svg>
    EOF

    : > cursor.conf
    for size in 24 32 48 64 96; do
      rsvg-convert --width "$size" --height "$size" cursor.svg > "cursor-$size.png"
      hotspot=$((size / 2))
      printf '%s %s %s cursor-%s.png\n' "$size" "$hotspot" "$hotspot" "$size" >> cursor.conf
    done

    xcursorgen cursor.conf "$theme_dir/cursors/left_ptr"
    for alias in default arrow top_left_arrow pointer text crosshair not-allowed \
      all-scroll move grab grabbing wait progress help \
      ew-resize ns-resize nwse-resize nesw-resize col-resize row-resize \
      n-resize e-resize s-resize w-resize ne-resize nw-resize se-resize sw-resize; do
      ln -s left_ptr "$theme_dir/cursors/$alias"
    done

    cat > "$theme_dir/index.theme" <<'EOF'
    [Icon Theme]
    Name=Cursor
    Comment=Circular cursor
    EOF
  '';
in
{
  home.pointerCursor = {
	package = cursorTheme;
	name = "Cursor";
	size = 32;
	gtk.enable = true;
	x11.enable = true;
  };
}
