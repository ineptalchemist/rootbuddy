# Riglet: rootbuddy, the break-glass recovery agent.
#
# Deliberately not sandboxed: this account exists so the human has a fallback
# when the sandboxed buddies cannot reach what is broken. The doc is the whole
# safety policy, and it is eager for that reason.
self:
{ pkgs, lib, ... }:
{
  config.riglets.rootbuddy = {
    meta = {
      description = "Break-glass recovery: diagnose and repair the system when the sandboxed buddies cannot";
      intent = "playbook";
      disclosure = lib.mkDefault "eager";
      status = "experimental";
      version = "0.1.0";
      keywords = [
        "rootbuddy"
        "recovery"
        "root"
        "systemd"
        "btrfs"
      ];
      whenToUse = [
        "the system is broken and the normal agents cannot reach it"
        "a recovery task the human launched explicitly"
      ];
    };

    docs = ./docs/rootbuddy;

    tools.unwrapped = with pkgs; [
      btrfs-progs
      curl
      fd
      git
      jq
      nixos-rebuild-ng
      procps
      ripgrep
      smartmontools
    ];
  };
}
