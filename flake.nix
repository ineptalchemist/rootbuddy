{
  description = "rootbuddy -- the user-space break-glass recovery rig for the sunflake agent system";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.05";
    rigup.url = "github:YPares/rigup.nix";

    # The harness entrypoint (`opencode` riglet) lives with the buddy runtime;
    # rootbuddy is not sandboxed, so it takes only that riglet.
    buddybox = {
      url = "github:ineptalchemist/buddybox";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.rigup.follows = "rigup";
    };

    # The shared knowledge store's MCP server, wired by the bonsai-mcp riglet.
    bonsai = {
      url = "github:ineptalchemist/BONSAI";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs:
    let
      system = "x86_64-linux";
      rig = inputs.rigup {
        inherit inputs;
        projectUri = "ineptalchemist/rootbuddy";
      };
    in
    rig
    // {
      # Build the manifest and entrypoint as a check. This is what catches a
      # duplicate tool (the fd conflict this repo had) before a host consumes
      # the rig.
      checks.${system}.default = rig.rigs.${system}.rootbuddy-rig.entrypoint;
    };
}
