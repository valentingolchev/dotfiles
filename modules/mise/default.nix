# mise tool management: base.toml shared, <profile>.toml includes base +
# profile tools; home-manager switch runs `mise install` for active profile.
{ config, pkgs, lib, profile ? "personal", ... }:

let
  toolLine = t:
    let kv = lib.splitString "@" t; in
    ''${builtins.head kv} = "${builtins.concatStringsSep "@" (builtins.tail kv)}"'';
  toolsToml = tools: ''
    [tools]
    ${lib.concatMapStringsSep "\n" toolLine tools}
  '';
  # NOTE: fennel + lua via nix (home.nix), not mise — fennel not in mise registry
  miseBaseTools = [ "node@lts" "python@3.13" "go@latest" "rust@stable" "gh@latest" ];
  miseProfileTools = {
    personal = [ "clojure@latest" "clojurescript@latest" "babashka@latest" ];
    work = [ "terraform@latest" "erlang@latest" "elixir@latest" ];
  };
in
{
  home.packages = [ pkgs.mise ];

  # default global config = base tools (mise reads config.toml in shells)
  xdg.configFile."mise/config.toml".text = toolsToml miseBaseTools;
  xdg.configFile."mise/base.toml".text = toolsToml miseBaseTools;
  xdg.configFile."mise/personal.toml".text = ''
    includes = ["~/.config/mise/base.toml"]
  '' + toolsToml (miseProfileTools.personal or [ ]);
  xdg.configFile."mise/work.toml".text = ''
    includes = ["~/.config/mise/base.toml"]
  '' + toolsToml (miseProfileTools.work or [ ]);

  # install tools for the active profile on every switch
  home.activation.miseTools = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    if command -v mise >/dev/null 2>&1; then
      export MISE_CONFIG_FILE="$HOME/.config/mise/${profile}.toml"
      mise install -g || true
    fi
  '';
}
