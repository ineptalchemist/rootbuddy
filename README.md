# rootbuddy

The break-glass recovery rig for the sunflake agent system. It runs as root,
outside the sandbox, and only when the sandboxed buddies cannot reach what is
broken.

Consumed by sunflake as a flake input; exports
`rigs.<system>.rootbuddy-rig`.
