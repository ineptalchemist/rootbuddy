{
  description = "rootbuddy -- the break-glass recovery rig for the sunflake agent system";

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
  };

  outputs =
    inputs:
    let
      rig = inputs.rigup {
        inherit inputs;
        projectUri = "ineptalchemist/rootbuddy";
      };
    in
    rig;
}
