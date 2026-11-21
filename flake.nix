{
  outputs = inputs: {
    nixosConfigurations = import ./system.nix;
  };
}
