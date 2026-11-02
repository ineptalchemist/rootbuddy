# Riglet: rootbuddy, the user-space break-glass recovery agent.
#
# Deliberately not sandboxed: it runs as the human user, in the real session,
# so it can reach the GUI, the user systemd manager and the config the
# sandboxed buddies cannot. The doc is the whole safety policy, and it is
# eager for that reason.
self:
{ pkgs, lib, ... }:
{
  # A curated read-only coreutils set. The rigup default also includes
  # `env` (which can execute anything), `tee`/`split`/`csplit` (which write)
  # and `sort`/`uniq` (which can write with -o). Shell redirection can still
  # write with any command; the snapshot is the recovery control for that.
  config.coreutils.commands = [
    "["
    "base32"
    "base64"
    "basenc"
    "basename"
    "b2sum"
    "cat"
    "cksum"
    "comm"
    "cut"
    "date"
    "df"
    "dir"
    "dirname"
    "du"
    "echo"
    "expand"
    "expr"
    "factor"
    "false"
    "fmt"
    "fold"
    "groups"
    "head"
    "hostid"
    "id"
    "join"
    "logname"
    "ls"
    "md5sum"
    "nl"
    "numfmt"
    "od"
    "paste"
    "pathchk"
    "pinky"
    "pr"
    "printenv"
    "printf"
    "ptx"
    "pwd"
    "readlink"
    "realpath"
    "seq"
    "sha1sum"
    "sha224sum"
    "sha256sum"
    "sha384sum"
    "sha512sum"
    "stat"
    "sum"
    "tac"
    "tail"
    "test"
    "tr"
    "true"
    "tsort"
    "unexpand"
    "uptime"
    "users"
    "vdir"
    "wc"
    "who"
    "whoami"
    "yes"
  ];
  config.riglets.rootbuddy = {
    meta = {
      description = "Break-glass recovery as the human user: diagnose and repair the user session, config and system, with human-approved sudo";
      intent = "playbook";
      disclosure = lib.mkDefault "eager";
      status = "experimental";
      version = "0.2.2";
      keywords = [
        "rootbuddy"
        "recovery"
        "user-space"
        "sudo"
        "systemd"
        "btrfs"
      ];
      whenToUse = [
        "the system is broken and the sandboxed buddies cannot reach the user session"
        "a recovery task the human launched explicitly"
      ];
    };

    docs = ./docs/rootbuddy;

    # Only read-only tools are pre-allowed. git, btrfs, systemctl, hyprctl,
    # curl, ps and the rest of the system PATH are still available, but a
    # command outside this list is a harness approval; the destructive ones
    # below are hard denies.
    tools.unwrapped = with pkgs; [
      bat
      fd
      jq
      nixos-rebuild-ng
      ripgrep
      tree
    ];

    denyRules = {
      git = [
        "push"
        "pull"
        "reset"
        "commit --amend"
        "clean"
        "rm"
        "restore"
        "checkout --"
        "stash drop"
      ];
      btrfs = [
        "subvolume delete"
        "balance"
        "device delete"
        "replace"
        "rescue"
        "check --repair"
      ];
    };
  };
}
