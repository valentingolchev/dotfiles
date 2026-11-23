# GNOME: customized keyboard shortcuts (View and Customize Shortcuts),
# applied via dconf. Linux only.
{ pkgs, lib, ... }:
lib.mkIf pkgs.stdenv.hostPlatform.isLinux {
  dconf.settings."org/gnome/desktop/wm/keybindings" = {
    activate-window-menu = [ "<Alt>space" ];
    begin-move = [ "<Alt>F7" ];
    begin-resize = [ "<Alt>F8" ];
    close = [ "<Super>w" ];
    cycle-group = [ "<Alt>F6" ];
    cycle-group-backward = [ "<Shift><Alt>F6" ];
    cycle-panels = [ "<Control><Alt>Escape" ];
    cycle-panels-backward = [ "<Shift><Control><Alt>Escape" ];
    cycle-windows = [ "<Alt>Escape" ];
    cycle-windows-backward = [ "<Shift><Alt>Escape" ];
    maximize = [ "<Super>Up" ];
    minimize = [ "<Super>h" ];
    move-to-monitor-down = [ "<Super><Shift>Down" ];
    move-to-monitor-left = [ "<Shift><Alt><Super>Left" ];
    move-to-monitor-right = [ "<Shift><Alt><Super>Right" ];
    move-to-monitor-up = [ "<Super><Shift>Up" ];
    move-to-workspace-1 = [ "<Alt><Super>1" ];
    move-to-workspace-2 = [ "<Alt><Super>2" ];
    move-to-workspace-3 = [ "<Alt><Super>3" ];
    move-to-workspace-4 = [ "<Alt><Super>4" ];
    move-to-workspace-down = [ "<Control><Shift><Alt>Down" ];
    move-to-workspace-last = [ "<Super><Shift>End" ];
    move-to-workspace-left = [ "<Alt><Super>Left" ];
    move-to-workspace-right = [ "<Alt><Super>Right" ];
    move-to-workspace-up = [ "<Control><Shift><Alt>Up" ];
    panel-run-dialog = [ "<Alt>F2" ];
    switch-applications = [ "<Super>Tab" "<Alt>Tab" ];
    switch-applications-backward = [ "<Shift><Super>Tab" "<Shift><Alt>Tab" ];
    switch-group = [ "<Super>Above_Tab" "<Alt>Above_Tab" ];
    switch-group-backward = [ "<Shift><Super>Above_Tab" "<Shift><Alt>Above_Tab" ];
  };
}
