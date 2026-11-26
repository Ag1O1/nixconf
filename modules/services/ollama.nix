{
  tags = ["rigel"];
  module = {
    pkgs,
    fm,
    ...
  }: {
    imports = [fm.ollama];
    services.ollama = {
      enable = true;
      package = pkgs.ollama-vulkan;
    };
    custom.persist.directories = [
      "/var/lib/ollama"
    ];
    providers.firewall.allowedTCPPorts = [11434];
  };
}
