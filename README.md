# rootbuddy

The user-space break-glass recovery rig for the sunflake agent system.

It runs as the human `user` in the real desktop session, outside the buddybox
sandbox: the real `$HOME`, `~/.config`, user systemd manager, compositor and
browser/app data are visible. That is deliberate — it is the fallback for work
the sandboxed buddies cannot reach.

It is **not** an isolation boundary. The safety comes from the rig's policy,
the host's pre-session snapper snapshots, a read-only shell toolbelt, and
human-approved `sudo`; the network is unfiltered in this phase.

The rig pre-allows only read-only tools (`coreutils` read-only commands,
`bat`, `fd`, `rg`, `tree`, `jq`) plus `nixos-rebuild-ng`. `git`, `btrfs`,
`systemctl`, `hyprctl`, `curl`, `ps` and the rest of the system PATH are still
available, but an unlisted command is a harness approval. `git
push`/`pull`/`reset`/`commit --amend`/`clean`/`rm`/`restore`/`checkout --`/
`stash drop` and destructive `btrfs` subcommands are hard denies.

The read-only toolbelt reduces accidental destructive commands; it is not a
file boundary, because shell redirection can still write with a pre-allowed
command. The pre-session snapshot is the recovery control.

Consumed by sunflake as a flake input; exports
`rigs.<system>.rootbuddy-rig`. The host side — the `rootbuddy` command, the
zenity sudo askpass, the resource-limited systemd scope and the snapshots —
lives in sunflake.

## Host contract

sunflake runs the entrypoint as `user` with `--standalone`, a dedicated
`XDG_DATA_HOME`/`XDG_STATE_HOME`/`XDG_CACHE_HOME` under
`~/.local/{share,state,cache}/rootbuddy`, and the real `HOME` and config. A
`sudo` wrapper on the agent's PATH runs `/run/wrappers/bin/sudo -k` and then
`sudo -A` with a zenity password dialog; every privileged command is a human
input. The host snapshots `/home` and `/srv` before the session and runs the
agent in a `systemd-run --user --scope` with resource limits.

`git push`, `git pull`, `git reset`, `git commit --amend`, `git clean`,
`git rm`, `git restore` and `git stash drop` are denied. Commits are local; the
human pushes.
