{
  tags = ["virt"];
  module = {pkgs, ...}: {
    environment.systemPackages = [pkgs.podman pkgs.podman-compose];
    environment.etc = {
      "containers/policy.json".text = builtins.toJSON {
        default = [
          {type = "insecureAcceptAnything";}
        ];
      };
      # TODO: Don't hardcode the user here.
      "subuid" = {
        mode = "0644";
        text = ''
          amr:100000:65536
        '';
      };
      "subgid" = {
        mode = "0644";
        text = ''
          amr:100000:65536
        '';
      };
    };
  };
}
