let
  mkSystem = import ../../lib/mkSystem.nix;
  inputs = import ../../.tack;
in
  mkSystem {
    tags = ["core"];
    system = "x86_64-linux";

    extraModules =
      [
        ../../users/amr.nix
      ]
      ++ builtins.attrValues (
        removeAttrs inputs.finix.nixosModules ["default"]
      );
  }
