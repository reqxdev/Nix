# Rofi glass theme (.rasi), built from the shared theme colours.
{ pkgs, theme }:

pkgs.writeText "rofi-neutral-glass.rasi" ''
  * {
      glass-background: ${theme.colors.glass.background};
      glass-surface:    ${theme.colors.glass.surface};
      glass-selected:   ${theme.colors.glass.selected};
      glass-border:     ${theme.colors.glass.border};

      foreground:       ${theme.colors.foreground};
      foreground-muted: ${theme.colors.muted};

      background-color: transparent;
      text-color:       @foreground;
  }

  window {
      transparency:     "real";

      location:         center;
      anchor:           center;
      width:            720px;

      background-color: @glass-background;

      border:           1px;
      border-radius:    ${toString theme.radius}px;
      border-color:     @glass-border;

      padding:          14px 16px;
  }

  mainbox {
      background-color: transparent;

      spacing:          10px;
      padding:          0px;

      children:         [ inputbar, listview ];
  }

  inputbar {
      background-color: transparent;

      border:           0px;

      padding:          2px 2px;
      spacing:          8px;

      children:         [ entry ];
  }

  prompt {
      background-color: transparent;
      text-color:       @foreground;

      expand:           false;
      padding:          0px;
      margin:           0px;
  }

  entry {
      background-color: transparent;
      text-color:       @foreground;

      placeholder:       "Search...";
      placeholder-color: @foreground-muted;
  }

  listview {
      background-color: transparent;

      lines:            10;
      columns:          2;
      fixed-height:     true;
      fixed-columns:    true;
      scrollbar:        false;

      spacing:          2px 8px;
      padding:          0px;
  }

  element {
      background-color: transparent;
      text-color:       @foreground;

      border:           0px;
      border-radius:    ${toString theme.radius}px;

      padding:          6px 10px;
      spacing:          10px;
  }

  element normal.normal {
      background-color: transparent;
      text-color:       @foreground;
  }

  element selected.normal {
      background-color: @glass-selected;
      text-color:       @foreground;
  }

  element selected.active {
      background-color: @glass-selected;
      text-color:       @foreground;
  }

  element selected.urgent {
      background-color: @glass-selected;
      text-color:       @foreground;
  }

  element-icon {
      background-color: transparent;

      size:             24px;
      margin:           0px;
  }

  element-text {
      background-color: transparent;
      text-color:       @foreground;

      vertical-align:   0.5;
  }
''
