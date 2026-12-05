{
  tags = ["asus"];
  module = {
    pkgs,
    lib,
    ...
  }: let
    package = pkgs.asusctl;
  in {
    environment.systemPackages = [
      package
    ];
    services.dbus.packages = [package];
    providers.services.units.asusd = {
      description = "asusd";

      type.service = {
        command = "${lib.getExe' package "asusd"}";
      };
    };
    custom.persist = {
      files = [
        "/etc/supergfxd.conf"
      ];
      directories = [
        "/etc/asusd"
      ];
    };
  };
}
