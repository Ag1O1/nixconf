{
  tags = ["core"];
  module = {
    fm,
    pkgs,
    ...
  }: {
    imports = [fm.networkmanager fm.nftables fm.dhcpcd];

    services = {
      #iwd.enable = true;
      #dhcpcd.enable = true;
      networkmanager.enable = true;
    };
    environment.systemPackages = [
      pkgs.iproute2
      #pkgs.openresolv
    ];

    providers.firewall.backend = "nftables";
    services.nftables.enable = true;

    custom.persist.directories = [
      "/etc/iwd/"
      "/etc/dhcpcd.conf"
      "/var/lib/iwd/"
      "/var/lib/NetworkManager"
      "/etc/NetworkManager/system-connections"
    ];
  };
}
