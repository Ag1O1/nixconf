{
  inputs,
  config,
  pkgs,
  lib,
  ...
}: let
  user = "amr";
in {
  imports = [
    inputs.hjem.finixModules.default

    (
      lib.mkAliasOptionModule
      ["hj"]
      [
        "hjem"
        "users"
        "${user}"
      ]
    )
  ];
  users.users = {
    amr = {
      enable = true;
      passwordFile = config.sops.secrets.amr_pass.path;
      shell = pkgs.fish;
      isNormalUser = true;
      extraGroups = [
        "seat" # seatd
        "audio"
        "render"
        "ydotool"
        "networkmanager"
        "wheel"
        "libvirtd"
        "scanner" # printer scanner
        "lp"
        "video"
        "kvm"
        "libvirt" # some virtualization thing
        "docker"
        "wireshark" # for wireshark to work
        "dialout" # for arduino to work
      ];
    };
  };
  hjem.clobberByDefault = true;
  hj = {
    enable = true;
  };
  environment.variables = {
    EDITOR = "nvim";
    TERMINAL = config.modules.services.mime.terminal;
  };
}
