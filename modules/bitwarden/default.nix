# bitwarden: password manager + automated encrypted vault backup.
# Imported only for the personal profile (see home.nix). Linux-only pieces
# (bw CLI, rclone, backup script, systemd timer) are gated with mkIf isLinux.
# Backup timer/service are DISABLED by default — enable with:
#   systemctl --user enable --now bw-backup.timer
{ config, pkgs, lib, ... }:

{
  home.packages = [
    pkgs.bitwarden-desktop
  ] ++ lib.optionals pkgs.stdenv.hostPlatform.isLinux [
    pkgs.bitwarden-cli
    pkgs.rclone
  ];

  # Backup script. No-ops unless ~/.config/bitwarden-backup/env exists
  # (secrets — BW_CLIENTID/BW_CLIENTSECRET/BW_MASTER/BW_EXPORT_PASS/BW_RCLONE_REMOTE —
  # kept out of this repo, chmod 600).
  home.file.".local/bin/bw-backup.sh" = lib.mkIf pkgs.stdenv.hostPlatform.isLinux {
    source = ./local/bin/bw-backup.sh;
    executable = true;
  };

  # NOTE: home-manager's systemd.user units are freeform (no `enable` option);
  # units without Install.WantedBy are written but not enabled — start with:
  #   systemctl --user enable --now bw-backup.timer
  systemd.user.services.bw-backup = lib.mkIf pkgs.stdenv.hostPlatform.isLinux {
    Unit.Description = "Bitwarden encrypted vault backup";
    Service = {
      Type = "oneshot";
      ExecStart = "${config.home.homeDirectory}/.local/bin/bw-backup.sh";
    };
  };

  systemd.user.timers.bw-backup = lib.mkIf pkgs.stdenv.hostPlatform.isLinux {
    Unit.Description = "Run Bitwarden vault backup daily";
    Timer = {
      OnCalendar = "daily";
      Persistent = true;
    };
  };
}
