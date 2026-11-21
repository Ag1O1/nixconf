let
  mkSystem = import ../../lib/mkSystem.nix;
  inputs = import ../../.tack;
in
  mkSystem {
    system = "x86_64-linux";

    extraModules =
      [
        ({fm, ...}: {
          imports = [fm.getty];
          services.getty.enable = true;
        })
      ]
      ++ builtins.attrValues inputs.finix.nixosModules;
  }
