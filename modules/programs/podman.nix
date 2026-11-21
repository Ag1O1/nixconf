{
  tags = ["virt"];
  module = {pkgs, ...}: {
    environment.systemPackages = [pkgs.podman];
    environment.etc."containers/policy.json".text = builtins.toJSON {
      default = [
        {type = "insecureAcceptAnything";}
      ];
    };
  };
}
