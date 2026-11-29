{
  tags = ["core"];
  module = {
    inputs,
    config,
    ...
  }: {
    imports = [
      inputs.sops-nix.finixModules.sops
    ];
    sops = {
      defaultSopsFile = ../../secrets/secrets.yaml;
      defaultSopsFormat = "yaml";

      gnupg.sshKeyPaths = [];
      age = {
        sshKeyPaths = [];
        keyFile = "/persistent/var/lib/sops-nix/key.txt";
      };
      secrets = {
        amr_pass.neededForUsers = true;
        rigel_pass.neededForUsers = true;
      };
    };
  };
}
