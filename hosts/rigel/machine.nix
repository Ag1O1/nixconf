{
  lib,
  config,
  pkgs,
  ...
}: {
  time.timeZone = "Africa/Cairo";
  i18n.defaultLocale = "en_US.UTF-8";

  custom = {
    machine = {
      type = "laptop";
      displays."BOE NE160WUM-NXA Unknown" = {
        mode = "1920x1200@165";
        vrr = "always";
        direct_scanout = true;
      };
      drm_ignored_pci_addresses = ["0000:01:00.0"];
    };
    /*
    nix-serve = {
      host = "192.168.100.20";
    };
    */
    limine.extraEntries = "
    /Gentoo
      protocol: efi
      path: boot():/EFI/gentoo/grubx64.efi

    /Windows
      protocol: efi
      path: boot():/EFI/Microsoft/Boot/bootmgfw.efi
      ";
  };

  users = {
    #mutableUsers = false;
    users.root.passwordFile = config.sops.secrets.rigel_pass.path;
  };

  networking.hostName = "rigel";
}
